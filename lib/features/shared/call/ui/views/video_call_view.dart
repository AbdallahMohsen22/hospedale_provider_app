import 'dart:async';
import 'dart:convert';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/constants/realtime_constants.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/shared/call/data/models/call_token_model.dart';
import 'package:hospedale_provider_app/features/shared/call/logic/call_cubit.dart';
import 'package:hospedale_provider_app/features/shared/call/logic/call_state.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';

/// Route arguments for [videoCallPageRoute].
class VideoCallRouteArgs {
  const VideoCallRouteArgs({required this.bookingId, this.otherPartyName});

  final int bookingId;
  final String? otherPartyName;
}

/// Live Agora RTC video/voice consultation room, shared by the doctor and
/// nurse apps. Reached from a visit/booking's details screen once it's an
/// online-consultation appointment - [bookingId] is used to mint a fresh,
/// single-use Agora token server-side (see `CallCubit.getCallToken`); this
/// screen never talks to Agora with a token it generated itself.
class VideoCallView extends StatefulWidget {
  const VideoCallView({
    super.key,
    required this.bookingId,
    this.otherPartyName,
  });

  final int bookingId;
  final String? otherPartyName;

  @override
  State<VideoCallView> createState() => _VideoCallViewState();
}

enum _CallStage { fetchingToken, connecting, inCall, ended, failed }

class _VideoCallViewState extends State<VideoCallView> {
  RtcEngine? _engine;
  RtcEngineEventHandler? _handler;
  // The actual Agora channel this call joined (from the call-token
  // response) - needed to bind the remote AgoraVideoView's RtcConnection
  // below. Do not substitute anything else here (e.g. engine.hashCode,
  // which is just this Dart object's in-memory hash and never matches a
  // real Agora channel) - a wrong channelId makes the SDK unable to locate
  // the remote stream's video texture, so the remote view renders as a
  // permanently black surface while audio and the local preview (which
  // doesn't need this lookup) work fine.
  String? _channelId;

  _CallStage _stage = _CallStage.fetchingToken;
  String? _errorMessage;
  // Set only when the failure is "this consultation isn't joinable yet" -
  // distinguishes a scheduling constraint (not a bug) from a real failure,
  // and lets _buildFailedState show it with calmer, informative styling.
  DateTime? _joinWindowOpensAt;
  bool _isVideo = true;

  bool _micMuted = false;
  bool _cameraOff = false;
  bool _frontCamera = true;
  int? _remoteUid;

  Timer? _durationTimer;
  Duration _callDuration = Duration.zero;

  // `context.read` in `dispose()` isn't safe - by then the element may
  // already be deactivated, so the cubit is captured up front instead.
  late final CallCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<CallCubit>();
    _cubit.getCallToken(widget.bookingId);
    // Independent of the Agora media session - carries call-lifecycle
    // intent (the other party ending the call) that the RTC engine only
    // learns about once their connection actually tears down. A failure
    // here (e.g. Pusher not configured yet) degrades to "no real-time
    // updates", not a broken call - see PusherService.
    unawaited(_cubit.subscribeToCallChannel(widget.bookingId));
  }

  @override
  void dispose() {
    _durationTimer?.cancel();
    unawaited(_cubit.unsubscribeFromCallChannel(widget.bookingId));
    _teardownEngine();
    super.dispose();
  }

  Future<void> _teardownEngine() async {
    final engine = _engine;
    if (engine == null) return;
    if (_handler != null) engine.unregisterEventHandler(_handler!);
    await engine.leaveChannel();
    await engine.release();
  }

  /// Requests [permission] and returns true if granted.
  ///
  /// On iOS a permission can be [PermissionStatus.permanentlyDenied] when the
  /// user previously denied the prompt and iOS will never show it again.  In
  /// that case we open the app's Settings page so the user can grant it
  /// manually — just showing a "failed" screen with a Retry button is
  /// useless because Retry will always get the same denial.
  Future<bool> _requestPermission(Permission permission) async {
    PermissionStatus status = await permission.request();

    // iOS reports `restricted` when parental controls block the permission —
    // treat it like a permanent denial (the user cannot fix it themselves).
    if (status.isPermanentlyDenied || status.isRestricted) {
      await openAppSettings();
      // After returning from Settings, re-check the status — the user may
      // have just toggled it on.
      status = await permission.status;
    }

    return status.isGranted;
  }

  Future<void> _joinCall(CallTokenModel token) async {
    if (token.rtcToken == null ||
        token.channelName == null ||
        token.uid == null) {
      setState(() {
        _stage = _CallStage.failed;
        _errorMessage = context.tr.call_setup_failed;
      });
      return;
    }

    _isVideo = token.mode != 'voice';
    _channelId = token.channelName;

    // The mic/camera permissions are declared in the manifest (via the
    // Agora plugin's own merged AndroidManifest / this app's Info.plist),
    // but that alone doesn't grant them at runtime on Android 6+/iOS —
    // without an explicit request+grant here, Agora's native audio device
    // module fails to open the microphone and the call fails with no
    // usable audio, so this must run before the engine ever touches the
    // hardware.
    //
    // On iOS, `permission_handler` requires each permission's compile-time
    // macro to be defined in the Podfile (PERMISSION_MICROPHONE=1, etc.) —
    // if the macro is absent the handler is stripped and every request()
    // silently returns `denied` regardless of Info.plist entries.
    final micGranted = await _requestPermission(Permission.microphone);
    if (!micGranted) {
      if (!mounted) return;
      setState(() {
        _stage = _CallStage.failed;
        _errorMessage = context.tr.microphone_permission_required;
      });
      return;
    }
    if (_isVideo) {
      final cameraGranted = await _requestPermission(Permission.camera);
      if (!cameraGranted) {
        if (!mounted) return;
        setState(() {
          _stage = _CallStage.failed;
          _errorMessage = context.tr.camera_permission_required;
        });
        return;
      }
    }
    if (!mounted) return;

    // Prefer the server's own App ID (keeps working if the Agora project
    // ever changes without a client release); fall back to the client
    // constant only when the response omits it.
    final appId = token.agoraAppId ?? RealtimeConstants.agoraAppId;
    if (appId.isEmpty) {
      setState(() {
        _stage = _CallStage.failed;
        _errorMessage = context.tr.call_setup_failed;
      });
      logE(
        'Agora: no agora_app_id in the call-token response and '
        'RealtimeConstants.agoraAppId is still unconfigured - cannot join.',
      );
      return;
    }
    logI(
      'Agora: joining channel=${token.channelName} uid=${token.uid} '
      'appId=$appId mode=${token.mode}',
    );

    try {
      final engine = createAgoraRtcEngine();
      _engine = engine;
      await engine.initialize(RtcEngineContext(appId: appId));
      logI('Agora: engine initialized');

      _handler = RtcEngineEventHandler(
        onJoinChannelSuccess: (connection, elapsed) {
          logI('Agora: onJoinChannelSuccess (elapsed=${elapsed}ms)');
          if (!mounted) return;
          setState(() => _stage = _CallStage.inCall);
          _startDurationTimer();
          _cubit.notifyJoinedCall(widget.bookingId);
        },
        onUserJoined: (connection, remoteUid, elapsed) {
          logI('Agora: onUserJoined uid=$remoteUid');
          if (!mounted) return;
          setState(() => _remoteUid = remoteUid);
        },
        onUserOffline: (connection, remoteUid, reason) {
          logI('Agora: onUserOffline uid=$remoteUid reason=${reason.name}');
          if (!mounted) return;
          setState(() => _remoteUid = null);
        },
        onLeaveChannel: (connection, stats) {
          logI('Agora: onLeaveChannel');
          if (!mounted) return;
          setState(() => _stage = _CallStage.ended);
        },
        onError: (err, msg) {
          // `errInvalidToken`/`errTokenExpired` here mean Agora's servers
          // rejected the token itself - almost always a backend-side
          // signing issue, not fixable client-side.
          logE(
            'Agora onError: ${err.name} (channel=${token.channelName}, '
            'uid=${token.uid}, appId=$appId)',
            error: msg.isNotEmpty ? msg : null,
          );
          if (!mounted) return;
          setState(() {
            _stage = _CallStage.failed;
            _errorMessage = msg.isNotEmpty
                ? msg
                : '${context.tr.call_setup_failed} (${err.name})';
          });
        },
      );
      engine.registerEventHandler(_handler!);

      if (_isVideo) {
        await engine.enableVideo();
        await engine.startPreview();
      } else {
        await engine.enableAudio();
        await engine.disableVideo();
      }
      logI('Agora: media enabled (video=$_isVideo), joining channel...');

      setState(() => _stage = _CallStage.connecting);

      await engine.joinChannel(
        token: token.rtcToken!,
        channelId: token.channelName!,
        uid: token.uid!,
        options: const ChannelMediaOptions(
          channelProfile: ChannelProfileType.channelProfileCommunication,
          clientRoleType: ClientRoleType.clientRoleBroadcaster,
        ),
      );
      logI(
        'Agora: joinChannel call completed (result comes via '
        'onJoinChannelSuccess/onError)',
      );
    } catch (e, st) {
      // This function is invoked from a BlocListener callback, so nothing
      // awaits it - an uncaught error here would otherwise only reach the
      // error zone instead of updating this screen.
      logE(
        'Agora: setup threw before joining completed',
        error: e,
        stackTrace: st,
      );
      if (!mounted) return;
      setState(() {
        _stage = _CallStage.failed;
        _errorMessage = '${context.tr.call_setup_failed} ($e)';
      });
    }
  }

  void _startDurationTimer() {
    _durationTimer?.cancel();
    _durationTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _callDuration += const Duration(seconds: 1));
    });
  }

  Future<void> _toggleMic() async {
    final next = !_micMuted;
    await _engine?.muteLocalAudioStream(next);
    setState(() => _micMuted = next);
  }

  Future<void> _toggleCamera() async {
    final next = !_cameraOff;
    await _engine?.muteLocalVideoStream(next);
    setState(() => _cameraOff = next);
  }

  Future<void> _switchCamera() async {
    await _engine?.switchCamera();
    setState(() => _frontCamera = !_frontCamera);
  }

  Future<void> _endCall() async {
    _durationTimer?.cancel();
    unawaited(_cubit.notifyEndedCall(widget.bookingId));
    await _teardownEngine();
    _engine = null;
    if (mounted) Navigator.of(context).pop();
  }

  /// The event name alone doesn't mean "ended" - the status inside its
  /// payload does (see PusherService.subscribeToCall).
  static const _callStatusUpdatedEvent = 'call.status_updated';

  static const _terminalCallStatuses = {
    'ended',
    'end',
    'completed',
    'declined',
    'cancelled',
    'canceled',
    'missed',
    'rejected',
    'timeout',
    'timed_out',
  };

  bool _isCallEndedEvent(String eventName, dynamic data) {
    if (eventName != _callStatusUpdatedEvent) return false;

    Map<String, dynamic>? payload;
    if (data is Map<String, dynamic>) {
      payload = data;
    } else if (data is String) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map<String, dynamic>) payload = decoded;
      } catch (_) {
        // Not JSON - fall through with no parsed status.
      }
    }
    if (payload == null) return false;

    final status =
        (payload['status'] ?? payload['call_status'] ?? payload['state'])
            ?.toString()
            .toLowerCase();
    return status != null && _terminalCallStatuses.contains(status);
  }

  String _formatDuration(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    final minutes = two(d.inMinutes.remainder(60));
    final seconds = two(d.inSeconds.remainder(60));
    return d.inHours > 0
        ? '${two(d.inHours)}:$minutes:$seconds'
        : '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CallCubit, CallState>(
      listener: (context, state) {
        state.whenOrNull(
          callTokenSuccess: _joinCall,
          callTokenError: (message, joinWindowOpensAt) {
            setState(() {
              _stage = _CallStage.failed;
              _errorMessage = message;
              _joinWindowOpensAt = joinWindowOpensAt;
            });
          },
          callChannelEvent: (bookingId, eventName, data) {
            if (bookingId != widget.bookingId) return;
            if (_stage == _CallStage.inCall &&
                _isCallEndedEvent(eventName, data)) {
              unawaited(_teardownEngine());
              _engine = null;
              _durationTimer?.cancel();
              setState(() => _stage = _CallStage.ended);
            }
          },
        );
      },
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) return;
          await _endCall();
        },
        child: Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: switch (_stage) {
              _CallStage.fetchingToken ||
              _CallStage.connecting => _buildConnectingState(),
              _CallStage.failed => _buildFailedState(),
              _CallStage.ended => _buildEndedState(),
              _CallStage.inCall =>
                _isVideo ? _buildVideoCall() : _buildVoiceCall(),
            },
          ),
        ),
      ),
    );
  }

  Widget _buildConnectingState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(color: Colors.white),
          hGap20,
          Text(
            _stage == _CallStage.fetchingToken
                ? context.tr.preparing_your_call
                : context.tr.connecting_call,
            style: TextStyle(color: Colors.white70, fontSize: 14.sp),
          ),
          hGap32,
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              context.tr.cancel,
              style: const TextStyle(color: Colors.white54),
            ),
          ),
        ],
      ),
    );
  }

  /// Re-fetches a fresh call token and retries the join from scratch.
  Future<void> _retry() async {
    await _teardownEngine();
    _engine = null;
    _remoteUid = null;
    if (!mounted) return;
    setState(() {
      _stage = _CallStage.fetchingToken;
      _errorMessage = null;
      _joinWindowOpensAt = null;
    });
    unawaited(_cubit.getCallToken(widget.bookingId));
  }

  Widget _buildFailedState() {
    // A join-window constraint is a scheduling rule, not a bug - shown
    // calmer (clock icon, no red) so it reads as "come back later", not
    // "something broke".
    final joinWindow = _joinWindowOpensAt;
    final isJoinWindowConstraint = joinWindow != null;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isJoinWindowConstraint
                  ? Icons.schedule_rounded
                  : Icons.error_outline,
              color: isJoinWindowConstraint ? Colors.white70 : Colors.redAccent,
              size: 48.sp,
            ),
            hGap16,
            Text(
              _errorMessage ?? context.tr.call_setup_failed,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 14.sp),
            ),
            if (isJoinWindowConstraint) ...[
              hGap8,
              Text(
                context.tr.join_window_opens_label(
                  DateFormat('h:mm a').format(joinWindow.toLocal()),
                ),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            hGap24,
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(context.tr.back_label),
                ),
                wGap12,
                OutlinedButton(
                  onPressed: _retry,
                  child: Text(context.tr.retry),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEndedState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.call_end, color: Colors.white70, size: 40.sp),
          hGap12,
          Text(
            context.tr.call_ended,
            style: const TextStyle(color: Colors.white),
          ),
          hGap4,
          Text(
            _formatDuration(_callDuration),
            style: const TextStyle(color: Colors.white54),
          ),
        ],
      ),
    );
  }

  Widget _buildVoiceCall() {
    return Stack(
      children: [
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 56.r,
                backgroundColor: Colors.white12,
                child: Icon(Icons.person, color: Colors.white54, size: 56.sp),
              ),
              hGap20,
              Text(
                widget.otherPartyName ?? context.tr.patient,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              hGap8,
              Text(
                _remoteUid == null
                    ? context.tr.waiting_for_patient
                    : _formatDuration(_callDuration),
                style: TextStyle(color: Colors.white70, fontSize: 13.sp),
              ),
            ],
          ),
        ),
        _buildControlsBar(showVideoControls: false),
      ],
    );
  }

  Widget _buildVideoCall() {
    final engine = _engine;
    return Stack(
      children: [
        Positioned.fill(
          child: _remoteUid != null && engine != null && _channelId != null
              ? AgoraVideoView(
                  controller: VideoViewController.remote(
                    rtcEngine: engine,
                    canvas: VideoCanvas(uid: _remoteUid),
                    connection: RtcConnection(channelId: _channelId),
                  ),
                )
              : ColoredBox(
                  color: const Color(0xFF101820),
                  child: Center(
                    child: Text(
                      context.tr.waiting_for_patient,
                      style: TextStyle(color: Colors.white54, fontSize: 14.sp),
                    ),
                  ),
                ),
        ),
        if (engine != null && !_cameraOff)
          Positioned(
            top: 16.h,
            right: 16.w,
            width: 100.w,
            height: 140.h,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: AgoraVideoView(
                controller: VideoViewController(
                  rtcEngine: engine,
                  canvas: const VideoCanvas(uid: 0),
                ),
              ),
            ),
          ),
        Positioned(
          top: 16.h,
          left: 16.w,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: Colors.black45,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              _formatDuration(_callDuration),
              style: TextStyle(color: Colors.white, fontSize: 12.sp),
            ),
          ),
        ),
        _buildControlsBar(showVideoControls: true),
      ],
    );
  }

  Widget _buildControlsBar({required bool showVideoControls}) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 24.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _controlButton(
            icon: _micMuted ? Icons.mic_off : Icons.mic,
            onTap: _toggleMic,
            active: _micMuted,
          ),
          wGap20,
          if (showVideoControls) ...[
            _controlButton(
              icon: _cameraOff ? Icons.videocam_off : Icons.videocam,
              onTap: _toggleCamera,
              active: _cameraOff,
            ),
            wGap20,
            _controlButton(icon: Icons.cameraswitch, onTap: _switchCamera),
            wGap20,
          ],
          _controlButton(
            icon: Icons.call_end,
            onTap: _endCall,
            background: Colors.redAccent,
          ),
        ],
      ),
    );
  }

  Widget _controlButton({
    required IconData icon,
    required VoidCallback onTap,
    bool active = false,
    Color? background,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30.r),
      child: Container(
        width: 56.w,
        height: 56.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: background ?? (active ? Colors.white : Colors.white24),
        ),
        child: Icon(
          icon,
          color: background != null
              ? Colors.white
              : (active ? Colors.black : Colors.white),
          size: 24.sp,
        ),
      ),
    );
  }
}
