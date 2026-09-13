import 'package:hospedale_provider_app/core/constants/realtime_constants.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/shared/call/data/repo/call_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

typedef PusherEventHandler = void Function(String eventName, dynamic data);

/// Shared wrapper around the single native Pusher/Laravel Echo connection
/// (`PusherChannelsFlutter.getInstance()` is a process-wide singleton, so
/// only one owner may call `.init()`/`.connect()` - this class is that
/// owner). Currently only used for `private-call.{bookingId}` call-lifecycle
/// signaling, but built to fan a channel's events out to every listener
/// registered on it (mirroring the sibling patient app's PusherService) in
/// case more real-time features land on the same connection later.
///
/// Private-channel subscriptions must be signed - [_authorize] proxies that
/// through `POST /broadcasting/auth`, the same Laravel Broadcasting contract
/// the app's own token/session auth already goes through, so no Pusher
/// secret ever needs to live on the client.
@lazySingleton
class PusherService {
  PusherService(this._repo);
  final CallRepo _repo;

  final PusherChannelsFlutter _pusher = PusherChannelsFlutter.getInstance();
  bool _initialized = false;
  Future<void>? _initializing;
  final Map<String, PusherChannel> _channels = {};
  final Map<String, List<PusherEventHandler>> _listeners = {};

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    if (_initializing != null) return _initializing;
    if (!RealtimeConstants.isPusherConfigured) {
      logE(
        'PusherService: pusherAppKey/pusherCluster are still placeholders '
        'in RealtimeConstants - real-time call signaling is disabled until '
        'real values are set.',
      );
      throw StateError('Pusher is not configured');
    }
    logI(
      'PusherService: initializing (cluster=${RealtimeConstants.pusherCluster})',
    );
    final future = () async {
      await _pusher.init(
        apiKey: RealtimeConstants.pusherAppKey,
        cluster: RealtimeConstants.pusherCluster,
        onAuthorizer: _authorize,
        onConnectionStateChange: (current, previous) =>
            logI('Pusher connection: $previous -> $current'),
        onError: (message, code, error) =>
            logE('Pusher error [$code]: $message', error: error),
      );
      await _pusher.connect();
      _initialized = true;
      logI('PusherService: init + connect completed');
    }();
    _initializing = future;
    try {
      await future;
    } catch (e, st) {
      logE('PusherService: init/connect failed', error: e, stackTrace: st);
      rethrow;
    } finally {
      _initializing = null;
    }
  }

  Future<Map<String, dynamic>> _authorize(
    String channelName,
    String socketId,
    dynamic options,
  ) async {
    logI('PusherService: authorizing $channelName (socket=$socketId)');
    try {
      final data = await _repo.broadcastingAuth(
        socketId: socketId,
        channelName: channelName,
      );
      final authValue = data['auth'];
      if (authValue is String) {
        final keyPrefix = authValue.split(':').first;
        if (keyPrefix != RealtimeConstants.pusherAppKey) {
          logE(
            'PusherService: broadcasting/auth signed with key '
            '"$keyPrefix" but this client is configured with '
            '"${RealtimeConstants.pusherAppKey}" - the native SDK will '
            'reject this subscription. This is a backend signing bug, not '
            'fixable client-side.',
          );
        }
      }
      logI('PusherService: authorized $channelName');
      return data;
    } catch (e, st) {
      logE(
        'PusherService: authorize failed for $channelName',
        error: e,
        stackTrace: st,
      );
      rethrow;
    }
  }

  /// Registers [onEvent] on [channelName], subscribing the underlying
  /// native channel the first time any listener asks for it.
  Future<void> subscribe(
    String channelName, {
    required PusherEventHandler onEvent,
  }) async {
    await _ensureInitialized();
    _listeners.putIfAbsent(channelName, () => []).add(onEvent);
    if (_channels.containsKey(channelName)) {
      logI('PusherService: reusing existing subscription to $channelName');
      return;
    }
    logI('PusherService: subscribing to $channelName');
    try {
      // The plugin's own `subscribe()` declares `onEvent` as untyped (`var`),
      // then assigns it into `PusherChannel.onEvent`, which is declared
      // `Function(dynamic event)?` - an explicitly `PusherEvent`-typed
      // closure here fails that assignment's runtime downcast check, so the
      // parameter is kept untyped to avoid
      // "type '(PusherEvent) => Null' is not a subtype of type
      // '((dynamic) => dynamic)?'".
      final channel = await _pusher.subscribe(
        channelName: channelName,
        onEvent: (dynamic event) {
          if (event is! PusherEvent) return;
          logI(
            'PusherService: event on $channelName: ${event.eventName} '
            'data=${event.data}',
          );
          for (final listener in List<PusherEventHandler>.of(
            _listeners[channelName] ?? const [],
          )) {
            listener(event.eventName, event.data);
          }
        },
      );
      _channels[channelName] = channel;
      logI('PusherService: subscribed to $channelName');
    } catch (e, st) {
      logE(
        'PusherService: failed to subscribe to $channelName',
        error: e,
        stackTrace: st,
      );
      rethrow;
    }
  }

  /// Removes [onEvent] from [channelName]. When [onEvent] is omitted, every
  /// listener on that channel is removed. The native channel is only
  /// unsubscribed once no listeners remain.
  Future<void> unsubscribe(
    String channelName, {
    PusherEventHandler? onEvent,
  }) async {
    if (!_channels.containsKey(channelName)) return;
    if (onEvent != null) {
      _listeners[channelName]?.remove(onEvent);
    } else {
      _listeners.remove(channelName);
    }
    if (_listeners[channelName]?.isNotEmpty ?? false) return;
    _listeners.remove(channelName);
    _channels.remove(channelName);
    try {
      await _pusher.unsubscribe(channelName: channelName);
      logI('PusherService: unsubscribed from $channelName');
    } catch (e, st) {
      logE(
        'PusherService: failed to unsubscribe from $channelName',
        error: e,
        stackTrace: st,
      );
    }
  }

  /// Convenience wrapper for `private-call.{bookingId}` - per the sibling
  /// patient app's confirmed event catalogue this channel only ever carries
  /// `call.status_updated` (fired on call start, either party joining, and
  /// call end), but the payload shape isn't documented here, so callers
  /// should still parse it defensively.
  Future<void> subscribeToCall(
    int bookingId, {
    required PusherEventHandler onEvent,
  }) {
    return subscribe('private-call.$bookingId', onEvent: onEvent);
  }

  Future<void> unsubscribeFromCall(int bookingId) {
    return unsubscribe('private-call.$bookingId');
  }
}
