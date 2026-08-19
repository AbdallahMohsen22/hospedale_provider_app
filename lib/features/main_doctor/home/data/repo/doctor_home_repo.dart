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
    final result = await _apiClient.getActiveCase();
    return result as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getAiInsights() async {
    final result = await _apiClient.getAiInsights();
    return result as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getLiveArea() async {
    final result = await _apiClient.getLiveArea();
    return result as Map<String, dynamic>;
  }

  /*Future<Map<String, dynamic>> getWellness() async {
    return _apiClient.getWellness();
  }*/

  Future<Map<String, dynamic>> getRewards() async {
    final result = await _apiClient.getRewards();
    return result as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getDaySummary() async {
    final result = await _apiClient.getDaySummary();
    return result as Map<String, dynamic>;
  }
}
