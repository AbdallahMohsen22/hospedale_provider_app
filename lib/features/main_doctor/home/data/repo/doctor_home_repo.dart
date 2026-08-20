import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/utils/json_extract.dart';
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

  Future<List<RecentActivityItem>> getRecentActivity() async {
    final result = await _apiClient.getRecentActivity();
    final list = extractJsonList(result, keys: const ['activities']);
    return list?.map(RecentActivityItem.fromJson).toList() ?? const [];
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

  Future<Map<String, dynamic>> getWellness() async {
    final result = await _apiClient.getWellness();
    return result as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getRewards() async {
    final result = await _apiClient.getRewards();
    return result as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getDaySummary() async {
    final result = await _apiClient.getDaySummary();
    return result as Map<String, dynamic>;
  }
}
