import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/availability/data/models/availability_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AvailabilityRepo {
  AvailabilityRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<AvailabilityData> getAvailability() async {
    final results = await Future.wait([
      _apiClient.getAvailability(),
      _apiClient.getBreaks(),
      _apiClient.getTimeOff(),
      _apiClient.getCoverage(),
    ]);
    return AvailabilityData.fromJson(
      availabilityJson: results[0],
      breaksJson: results[1],
      timeOffJson: results[2],
      coverageJson: results[3],
    );
  }

  Future<void> updateAvailability(AvailabilityData data) async {
    await _apiClient.updateAvailability(data.toJson());
    await _apiClient.updateCoverage({'enabled': data.coverageEnabled});
  }
}
