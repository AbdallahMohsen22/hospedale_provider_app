import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/utils/json_extract.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/data/models/health_feed_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class HealthFeedRepo {
  HealthFeedRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<List<HealthFeedEvent>> getHealthFeed(int patientId) async {
    final json = await _apiClient.getPatientTimeline(patientId);
    final list = extractJsonList(json, keys: const ['timeline']);
    return list?.map(HealthFeedEvent.fromJson).toList() ?? const [];
  }
}
