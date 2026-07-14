import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DoctorPatientsRepo {

  DoctorPatientsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<DoctorPatientsResponseModel> getDoctorPatients() async {
    return _apiClient.getDoctorPatients();
  }

  Future<DoctorPatientsResponseModel> searchPatients(String query) async {
    return _apiClient.searchPatients(query);
  }

  Future<DoctorPatientProfileResponseModel> getDoctorPatientProfile(int id) async {
    return _apiClient.getDoctorPatientProfile(id);
  }
}
