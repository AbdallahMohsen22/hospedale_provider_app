import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:hospedale_provider_app/features/notifications/data/repo/notifications_repo.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this._repo) : super(const NotificationsState.initial());
  final NotificationsRepo _repo;

  List<NotificationItem> allNotifications = [];
  int currentPage = 1;

  Future<void> getNotifications({int page = 1}) async {
    if (page == 1) {
      allNotifications = [];
      currentPage = 1;
      emit(const NotificationsState.getNotificationsLoading());
    }

    try {
      final response = await _repo.getNotifications(page);
      if (response.status ?? false) {
        allNotifications.addAll(response.data ?? []);
        emit(NotificationsState.getNotificationsSuccess(allNotifications));
      } else {
        emit(
          NotificationsState.getNotificationsError(
            response.message ?? "Error fetching notifications",
          ),
        );
      }
    } on Object catch (e) {
      emit(NotificationsState.getNotificationsError(e.toString()));
    }
  }

  Future<bool> loadMoreNotifications() async {
    try {
      final response = await _repo.getNotifications(currentPage + 1);
      if ((response.status ?? false) && (response.data?.isNotEmpty ?? false)) {
        currentPage++;
        allNotifications.addAll(response.data!);
        emit(NotificationsState.getNotificationsSuccess(allNotifications));
        return response.pagination?.currentPage ==
            response.pagination?.lastPage;
      }
      return true; // Stop fetching
    } on Object catch (_) {
      return true; // Stop fetching on error
    }
  }

  Future<void> deleteNotification(String id) async {
    emit(const NotificationsState.deleteNotificationLoading());
    try {
      final response = await _repo.deleteNotification(id);
      if (response.status ?? false) {
        emit(
          NotificationsState.deleteNotificationSuccess(
            response.message ?? "Notification deleted",
          ),
        );
        await getNotifications(); // Refresh list
      } else {
        emit(
          NotificationsState.deleteNotificationError(
            response.message ?? "Error deleting notification",
          ),
        );
      }
    } on Object catch (e) {
      emit(NotificationsState.deleteNotificationError(e.toString()));
    }
  }

  /// Best-effort, fire-and-forget mark-as-read for a single tapped
  /// notification - doesn't emit a new state since the screen is about to
  /// navigate away; the list picks up the fresh read status next time this
  /// screen is reopened (its route always re-fetches on entry).
  Future<void> markOneAsRead(String id) async {
    try {
      await _repo.markNotificationAsRead(id);
    } on Object catch (_) {
      // Silently ignore - not worth interrupting navigation for this.
    }
  }

  Future<void> markNotificationsAsRead() async {
    emit(const NotificationsState.markAsReadLoading());
    try {
      final response = await _repo.markNotificationsAsRead();
      if (response.status ?? false) {
        emit(
          NotificationsState.markAsReadSuccess(
            response.message ?? "Notifications marked as read",
          ),
        );
        await getNotifications(); // Refresh list
      } else {
        emit(
          NotificationsState.markAsReadError(
            response.message ?? "Error marking notifications as read",
          ),
        );
      }
    } on Object catch (e) {
      emit(NotificationsState.markAsReadError(e.toString()));
    }
  }
}
