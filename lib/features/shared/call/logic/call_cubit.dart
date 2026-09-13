import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/core/service/pusher_service.dart';
import 'package:hospedale_provider_app/features/shared/call/data/repo/call_repo.dart';
import 'package:hospedale_provider_app/features/shared/call/logic/call_state.dart';
import 'package:injectable/injectable.dart';

/// Backs [VideoCallView] for both the doctor and nurse apps - mints a fresh
/// Agora token for a booking and relays call-lifecycle events (the other
/// party joining, the call ending remotely) over Pusher.
@injectable
class CallCubit extends Cubit<CallState> {
  CallCubit(this._repo, this._pusherService) : super(const CallState.initial());
  final CallRepo _repo;
  final PusherService _pusherService;

  Future<void> getCallToken(int bookingId) async {
    emit(const CallState.callTokenLoading());
    try {
      final token = await _repo.getCallToken(bookingId);
      if (token == null) {
        emit(const CallState.callTokenError('Could not fetch a call token.'));
        return;
      }
      emit(CallState.callTokenSuccess(token));
    } on DioException catch (e) {
      emit(_callTokenErrorState(e));
    } catch (e) {
      emit(CallState.callTokenError(_errorMessage(e)));
    }
  }

  /// `GET /bookings/{id}/call-token` returns 403 with a body like
  /// `{"message": "Consultation is not joinable yet. The virtual waiting
  /// room opens 15 minutes before the scheduled time at 06:40 PM.",
  /// "errors": {"join_window_opens_at": "...", "scheduled_at": "...",
  /// "call_status": "scheduled"}}` before the join window opens.
  ///
  /// The shared `extractErrorMessage()` (used by `_errorMessage` below)
  /// prioritizes `errors` over `message` - a reasonable default for Laravel
  /// validation errors, where each `errors` value IS a human sentence, but
  /// wrong here: this endpoint's `errors` map is structured metadata (raw
  /// ISO timestamps, a status code), not sentences, while the actually
  /// human-readable explanation is in `message`. Prefer `message` for this
  /// specific shape instead of joining `errors` into unreadable timestamp
  /// soup.
  CallState _callTokenErrorState(DioException e) {
    final data = e.response?.data;
    if (e.response?.statusCode == 403 && data is Map<String, dynamic>) {
      final backendMessage = data['message']?.toString();
      if (backendMessage != null && backendMessage.isNotEmpty) {
        final errors = data['errors'];
        final joinWindowRaw = errors is Map
            ? errors['join_window_opens_at']?.toString()
            : null;
        return CallState.callTokenError(
          backendMessage,
          joinWindowOpensAt: joinWindowRaw != null
              ? DateTime.tryParse(joinWindowRaw)
              : null,
        );
      }
    }
    return CallState.callTokenError(_errorMessage(e));
  }

  /// Independent of the Agora media session - carries call-lifecycle intent
  /// (the other party ending the call) that the RTC engine only learns about
  /// once their connection actually tears down. A failure here (e.g. Pusher
  /// not configured yet) degrades to "no real-time updates", not a broken
  /// call - see PusherService.
  Future<void> subscribeToCallChannel(int bookingId) async {
    try {
      await _pusherService.subscribeToCall(
        bookingId,
        onEvent: (eventName, data) {
          emit(CallState.callChannelEvent(bookingId, eventName, data));
        },
      );
    } catch (_) {
      // Real-time updates simply won't arrive; the call itself still works.
    }
  }

  Future<void> unsubscribeFromCallChannel(int bookingId) async {
    await _pusherService.unsubscribeFromCall(bookingId);
  }

  void notifyJoinedCall(int bookingId) {
    unawaited(_repo.notifyJoinedCall(bookingId));
  }

  Future<void> notifyEndedCall(int bookingId) async {
    try {
      await _repo.notifyEndedCall(bookingId);
    } catch (_) {
      // Best-effort - the local Agora session has already been torn down.
    }
  }

  String _errorMessage(Object error) {
    try {
      return ErrorHandler.handle(error).failure.message;
    } catch (_) {
      return error.toString();
    }
  }
}
