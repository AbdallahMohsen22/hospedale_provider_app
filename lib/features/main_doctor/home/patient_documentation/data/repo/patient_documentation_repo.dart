import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/data/models/patient_documentation_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class PatientDocumentationRepo {
  PatientDocumentationRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<PatientDocumentationContext> getContext(int visitId) async {
    final visitDetails = await _apiClient.getVisitDetails(visitId);
    final patient = visitDetails.data?.patient;
    final documentationJson = patient?.id != null
        ? await _apiClient.getPatientDocumentation(patient!.id!)
        : <String, dynamic>{};
    return PatientDocumentationContext.fromJson(
      patientName: patient?.fullName ?? '',
      documentationJson: documentationJson,
    );
  }

  Future<void> submitDocumentation({
    required int visitId,
    required Map<String, String> vitals,
    required String clinicalAssessment,
    required bool isDraft,
  }) async {
    final visitDetails = await _apiClient.getVisitDetails(visitId);
    final patientId = visitDetails.data?.patient?.id;
    if (patientId == null) return;
    await _apiClient.addPatientDocumentation(patientId, {
      'vitals': vitals,
      'clinical_assessment': clinicalAssessment,
      'is_draft': isDraft,
    });
  }
}
