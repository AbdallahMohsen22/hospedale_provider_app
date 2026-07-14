import 'dart:io';
import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/clinical_forms_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/family_member_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/contact_us_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/emr_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/feedback_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/invite_friend_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/medical_data_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/medical_files_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/profile_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/vitals_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/saved_location_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SettingsRepo {
  SettingsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<MedicalDataResponseModel> getMedicalData() async {
    return _apiClient.getMedicalData();
  }

  Future<BaseResponseModel> addMedicalData({
    required double tempC,
    required int bpSystolic,
    required int bpDiastolic,
    required int heartRate,
    required int spo2,
    required double weightKg,
    required int height,
    required int glucoseMgdl,
    required String clinicalNotes,
  }) async {
    return _apiClient.addMedicalData({
      'temp_c': tempC,
      'bp_systolic': bpSystolic,
      'bp_diastolic': bpDiastolic,
      'heart_rate': heartRate,
      'spo2': spo2,
      'weight_kg': weightKg,
      'height': height,
      'glucose_mgdl': glucoseMgdl,
      'clinical_notes': clinicalNotes,
    });
  }

  Future<EmrResponseModel> getEmr() async {
    return _apiClient.getEmr();
  }

  Future<ContactUsResponseModel> getContactUs() async {
    return _apiClient.getContactUs();
  }

  Future<ProfileResponseModel> getProfile() async {
    return _apiClient.getProfile();
  }

  Future<ProfileResponseModel> updateProfile(Map<String, dynamic> body) async {
    return _apiClient.updateProfile(body);
  }

  Future<ProfileResponseModel> verifyIdentity({
    required String idNumber,
    required File attachment,
  }) async {
    return _apiClient.verifyIdentity(idNumber, attachment);
  }

  Future<SavedLocationsResponseModel> getSavedLocations() async {
    return _apiClient.getSavedLocations();
  }

  Future<AddSavedLocationResponseModel> addSavedLocation({
    required String label,
    required String address,
    String? latitude,
    String? longitude,
    required int isDefault,
  }) async {
    return _apiClient.addSavedLocation(
      label,
      address,
      latitude,
      longitude,
      isDefault,
    );
  }

  Future<FeedbackResponseModel> getFeedbackList() async {
    return _apiClient.getFeedbackList();
  }

  Future<SubmitFeedbackResponseModel> submitFeedback(
    Map<String, dynamic> body,
  ) async {
    return _apiClient.submitFeedback(body);
  }

  Future<InviteFriendResponseModel> inviteFriend(
    Map<String, dynamic> body,
  ) async {
    return _apiClient.inviteFriend(body);
  }

  Future<BaseResponseModel> deleteAccount() async {
    return _apiClient.deleteAccount();
  }

  Future<PatientVitalsResponseModel> getPatientVitals(int page) async {
    return _apiClient.getPatientVitals(page);
  }

  Future<SingleVitalResponseModel> addPatientVitals({
    required double tempC,
    int? bpSystolic,
    int? bpDiastolic,
    int? heartRate,
    int? spo2,
    double? weightKg,
    int? glucoseMgdl,
    int? painScore,
    String? clinicalNotes,
  }) async {
    return _apiClient.addPatientVitals(
      tempC,
      bpSystolic,
      bpDiastolic,
      heartRate,
      spo2,
      weightKg,
      glucoseMgdl,
      painScore,
      clinicalNotes,
    );
  }

  Future<SingleVitalResponseModel> getLatestVitals() async {
    return _apiClient.getLatestVitals();
  }

  Future<SingleVitalResponseModel> getPatientVitalDetails(int id) async {
    return _apiClient.getPatientVitalDetails(id);
  }

  Future<BaseResponseModel> deletePatientVital(int id) async {
    return _apiClient.deletePatientVital(id);
  }

  Future<ClinicalFormsResponseModel> getClinicalForms() async {
    return _apiClient.getClinicalForms();
  }

  Future<ClinicalFormResponseModel> getOneClinicalForm(int formId) async {
    return _apiClient.getOneClinicalForm(formId);
  }

  Future<ClinicalSubmissionsResponseModel>
  getMyClinicalFormSubmissions() async {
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

  Future<MedicalFilesResponseModel> getMedicalFiles() async {
    return _apiClient.getMedicalFiles();
  }

  Future<SingleMedicalFileResponseModel> addMedicalFile({
    required File file,
    required String title,
    required String category,
    required String description,
  }) async {
    return _apiClient.addMedicalFile(file, title, category, description);
  }
}
