import 'dart:io';

import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/utils/json_extract.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/data/models/patient_documentation_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class PatientDocumentationRepo {
  PatientDocumentationRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<PatientDocumentationContext> getContext(int visitId) async {
    final visitDetails = await _apiClient.getVisitDetails(visitId);
    final patient = visitDetails.data?.patient;
    final results = await Future.wait([
      patient?.id != null
          ? _apiClient.getPatientDocumentation(patient!.id!)
          : Future.value(<String, dynamic>{}),
      getPhotos(visitId),
    ]);
    return PatientDocumentationContext.fromJson(
      patientName: patient?.fullName ?? '',
      documentationJson: results[0] as Map<String, dynamic>,
      photos: results[1] as List<VisitPhoto>,
    );
  }

  Future<List<VisitPhoto>> getPhotos(int visitId) async {
    final json = await _apiClient.getVisitPhotos(visitId);
    return extractJsonList(
          json,
          keys: const ['photos'],
        )?.map(VisitPhoto.fromJson).toList() ??
        const [];
  }

  Future<void> uploadPhoto(int visitId, File photo) async {
    await _apiClient.addVisitPhoto(visitId, photo);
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
