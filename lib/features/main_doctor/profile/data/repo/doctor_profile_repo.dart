import 'dart:io';

import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/data/models/doctor_profile_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DoctorProfileRepo {
  DoctorProfileRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<DoctorProfileResponseModel> getDoctorProfile() async {
    return _apiClient.getDoctorProfile();
  }

  Future<Map<String, dynamic>> updateDoctorProfile(
    Map<String, dynamic> body,
  ) async {
    final result = await _apiClient.updateDoctorProfile(body);
    return result as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateAvatar(File avatar) async {
    final result = await _apiClient.updateDoctorAvatar(avatar);
    return result as Map<String, dynamic>;
  }
}
