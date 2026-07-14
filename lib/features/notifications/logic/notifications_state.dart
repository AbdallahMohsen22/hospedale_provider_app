import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/get_notifications_response_model.dart';

part 'notifications_state.freezed.dart';

@freezed
class NotificationsState with _$NotificationsState {
  const factory NotificationsState.initial() = _Initial;
  
  // Get Notifications
  const factory NotificationsState.getNotificationsLoading() = _GetNotificationsLoading;
  const factory NotificationsState.getNotificationsSuccess(List<NotificationItem> notifications) = _GetNotificationsSuccess;
  const factory NotificationsState.getNotificationsError(String message) = _GetNotificationsError;

  // Delete Notification
  const factory NotificationsState.deleteNotificationLoading() = _DeleteNotificationLoading;
  const factory NotificationsState.deleteNotificationSuccess(String message) = _DeleteNotificationSuccess;
  const factory NotificationsState.deleteNotificationError(String message) = _DeleteNotificationError;

  // Mark as Read
  const factory NotificationsState.markAsReadLoading() = _MarkAsReadLoading;
  const factory NotificationsState.markAsReadSuccess(String message) = _MarkAsReadSuccess;
  const factory NotificationsState.markAsReadError(String message) = _MarkAsReadError;
}
