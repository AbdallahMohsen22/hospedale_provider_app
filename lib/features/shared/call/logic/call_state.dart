import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/shared/call/data/models/call_token_model.dart';

part 'call_state.freezed.dart';

@freezed
class CallState with _$CallState {
  const factory CallState.initial() = _Initial;

  const factory CallState.callTokenLoading() = _CallTokenLoading;
  const factory CallState.callTokenSuccess(CallTokenModel token) =
      _CallTokenSuccess;
  // [joinWindowOpensAt] is set only for the "consultation isn't joinable
  // yet" 403 (see CallCubit.getCallToken) - lets the UI show exactly when
  // the doctor/nurse can come back and try again.
  const factory CallState.callTokenError(
    String message, {
    DateTime? joinWindowOpensAt,
  }) = _CallTokenError;

  /// A raw Pusher event received on `private-call.{bookingId}` - the view
  /// decides what it means (see `_isCallEndedEvent` in VideoCallView).
  const factory CallState.callChannelEvent(
    int bookingId,
    String eventName,
    dynamic data,
  ) = _CallChannelEvent;
}
