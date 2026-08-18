import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/doctor_home_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/recent_activity_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DoctorHomeRepo {
  DoctorHomeRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<DoctorStatusResponseModel> getDoctorStatus() async {
    return _apiClient.getDoctorStatus();
  }

  Future<DoctorStatusResponseModel> updateDoctorStatus(String status) async {
    return _apiClient.updateDoctorStatus(status);
  }

  Future<DoctorStatisticsResponseModel> getDoctorStatistics() async {
    return _apiClient.getDoctorStatistics();
  }

  /// `GET doctor/recent-activity` is in the Postman collection but 404s on
  /// the live backend - not implemented server-side yet. Returning an
  /// empty list instead of calling it (rather than reintroducing mock
  /// data) until the route ships.
  Future<List<RecentActivityItem>> getRecentActivity() async {
    return const [];
  }

  Future<Map<String, dynamic>> getActiveCase() async {
    return _apiClient.getActiveCase();
  }

  Future<Map<String, dynamic>> getAiInsights() async {
    return _apiClient.getAiInsights();
  }

  Future<Map<String, dynamic>> getLiveArea() async {
    return _apiClient.getLiveArea();
  }

  /*Future<Map<String, dynamic>> getWellness() async {
    return _apiClient.getWellness();
  }*/

  Future<Map<String, dynamic>> getRewards() async {
    return _apiClient.getRewards();
  }

  Future<Map<String, dynamic>> getDaySummary() async {
    return _apiClient.getDaySummary();
  }
}
