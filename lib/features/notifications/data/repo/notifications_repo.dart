import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/family_member_response_model.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/notifications_marked_as_read_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NotificationsRepo {

  NotificationsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<GetNotificationsResponseModel> getNotifications(int page) async {
    return _apiClient.getNotifications(page);
  }

  Future<BaseResponseModel> deleteNotification(String id) async {
    return _apiClient.deleteNotification(id);
  }

  Future<NotificationsMarkedAsReadResponseModel> markNotificationsAsRead() async {
    return _apiClient.markNotificationsAsRead();
  }
}
