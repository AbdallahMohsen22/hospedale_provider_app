import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/account/data/models/nurse_profile_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NurseProfileRepo {
  NurseProfileRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<NurseProfileResponseModel> getNurseProfile() {
    return _apiClient.getNurseProfile();
  }

  Future<NurseProfileResponseModel> updateNurseProfile(
    Map<String, dynamic> body,
  ) {
    return _apiClient.updateNurseProfile(body);
  }

  Future<NurseShiftStatusResponseModel> getShiftStatus() {
    return _apiClient.getNurseShiftStatus();
  }

  Future<NurseShiftStatusResponseModel> clockIn(Map<String, dynamic> body) {
    return _apiClient.nurseShiftClockIn(body);
  }

  Future<NurseShiftStatusResponseModel> clockOut(Map<String, dynamic> body) {
    return _apiClient.nurseShiftClockOut(body);
  }

  Future<NurseAvailabilityResponseModel> getAvailability() {
    return _apiClient.getNurseAvailability();
  }

  Future<NurseAvailabilityResponseModel> updateAvailability(
    Map<String, dynamic> body,
  ) {
    return _apiClient.updateNurseAvailability(body);
  }

  Future<BaseResponseModel> updateEmergencyStandby({required bool enabled}) {
    return _apiClient.updateNurseEmergencyStandby({'enabled': enabled});
  }

  Future<NurseCredentialsResponseModel> getCredentials() {
    return _apiClient.getNurseCredentials();
  }

  Future<NurseCredentialsResponseModel> addCredential(
    Map<String, dynamic> body,
  ) {
    return _apiClient.addNurseCredential(body);
  }

  Future<BaseResponseModel> deleteCredential(int id) {
    return _apiClient.deleteNurseCredential(id);
  }
}
