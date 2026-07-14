import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/doctor_home_response_model.dart';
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
}
