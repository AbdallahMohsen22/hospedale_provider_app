import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_nurse/dashboard/data/models/nurse_dashboard_stats_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NurseDashboardRepo {
  NurseDashboardRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<NurseDashboardStatsResponseModel> getDashboardStats() {
    return _apiClient.getNurseDashboardStats();
  }
}
