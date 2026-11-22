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

  Future<DoctorPatientProfileResponseModel> getDoctorPatientProfile(
    int id,
  ) async {
    return _apiClient.getDoctorPatientProfile(id);
  }

  Future<List<Map<String, dynamic>>> getPatientConditions(int id) async {
    final response = await _apiClient.getPatientConditions(id);
    final raw = response is Map<String, dynamic> ? response['data'] : response;
    if (raw is List) return raw.whereType<Map<String, dynamic>>().toList();
    return const [];
  }

  Future<List<Map<String, dynamic>>> getPatientMedications(int id) async {
    final response = await _apiClient.getPatientMedications(id);
    final raw = response is Map<String, dynamic> ? response['data'] : response;
    if (raw is List) return raw.whereType<Map<String, dynamic>>().toList();
    return const [];
  }

  Future<Map<String, dynamic>?> getPatientEmergencyContact(int id) async {
    final response = await _apiClient.getPatientEmergencyContact(id);
    final raw = response is Map<String, dynamic> ? response['data'] : response;
    return raw is Map<String, dynamic> ? raw : null;
  }

  Future<List<Map<String, dynamic>>> getPatientConsents(int id) async {
    final response = await _apiClient.getPatientConsents(id);
    final raw = response is Map<String, dynamic> ? response['data'] : response;
    if (raw is List) return raw.whereType<Map<String, dynamic>>().toList();
    return const [];
  }

  Future<List<Map<String, dynamic>>> getPatientPackages(int id) async {
    final response = await _apiClient.getNursePatientPackages(id);
    final raw = response is Map<String, dynamic>
        ? (response['data'] ?? response['packages'])
        : response;
    if (raw is List) return raw.whereType<Map<String, dynamic>>().toList();
    if (raw is Map<String, dynamic>) return [raw];
    return const [];
  }

  Future<List<Map<String, dynamic>>> getPatientReports(int id) async {
    try {
      final response = await _apiClient.getDoctorPatientReports(id);
      final raw = response is Map<String, dynamic>
          ? (response['data'] ?? response['reports'])
          : response;
      if (raw is List) return raw.whereType<Map<String, dynamic>>().toList();
      if (raw is Map<String, dynamic>) return [raw];
    } on Object catch (_) {}

    try {
      final docResponse = await _apiClient.getPatientDocumentation(id);
      final docRaw = docResponse is Map<String, dynamic>
          ? docResponse['data']
          : docResponse;
      if (docRaw is List) return docRaw.whereType<Map<String, dynamic>>().toList();
      if (docRaw is Map<String, dynamic>) return [docRaw];
    } on Object catch (_) {}

    return const [];
  }

  Future<List<Map<String, dynamic>>> getPatientVitals(int id) async {
    final response = await _apiClient.getPatientVitalsHistory(id);
    final raw = response is Map<String, dynamic>
        ? (response['data'] ?? response['vitals'])
        : response;
    if (raw is List) return raw.whereType<Map<String, dynamic>>().toList();
    if (raw is Map<String, dynamic>) return [raw];
    return const [];
  }

  Future<dynamic> addPatientPrescription(
    int patientId,
    Map<String, dynamic> data,
  ) async {
    return _apiClient.addPatientDocumentation(patientId, {
      'type': 'prescription',
      'title': data['medication_name'] ?? 'Prescription',
      'notes': 'Dose: ${data['dose']}, Freq: ${data['frequency']}, Days: ${data['duration_days']}',
      ...data,
    });
  }
}
