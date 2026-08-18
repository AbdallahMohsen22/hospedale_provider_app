import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/data/models/clinical_forms_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ClinicalFormsRepo {
  ClinicalFormsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<ClinicalFormsResponseModel> getClinicalForms() async {
    return _apiClient.getClinicalForms();
  }

  Future<ClinicalFormResponseModel> getOneClinicalForm(int formId) async {
    return _apiClient.getOneClinicalForm(formId);
  }

  Future<ClinicalSubmissionsResponseModel> getMyClinicalFormSubmissions() async {
    return _apiClient.getMyClinicalFormSubmissions();
  }

  Future<ClinicalSubmissionResponseModel> getOneClinicalFormSubmission(
    int submissionId,
  ) async {
    return _apiClient.getOneClinicalFormSubmission(submissionId);
  }

  Future<ClinicalSubmissionResponseModel> submitClinicalForm({
    required int formId,
    required List<String> answers,
    String status = 'submitted',
  }) async {
    return _apiClient.submitClinicalForm(formId, answers, status);
  }

  Future<ClinicalSubmissionResponseModel> updateClinicalFormSubmission({
    required int submissionId,
    required List<String> answers,
    String status = 'submitted',
  }) async {
    return _apiClient.updateClinicalFormSubmission(
      submissionId,
      answers,
      status,
    );
  }

  Future<BaseResponseModel> deleteClinicalFormSubmission(
    int submissionId,
  ) async {
    return _apiClient.deleteClinicalFormSubmission(submissionId);
  }
}
