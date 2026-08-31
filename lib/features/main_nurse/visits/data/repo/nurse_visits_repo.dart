import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/models/nurse_visit_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NurseVisitsRepo {
  NurseVisitsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<NurseWaitingPatientsResponseModel> getWaitingPatients({
    String? department,
    String? status,
  }) {
    return _apiClient.getNurseWaitingPatients(department, status);
  }

  Future<NursePatientSearchResponseModel> searchPatients(String query) {
    return _apiClient.searchNursePatients(query);
  }

  Future<BaseResponseModel> scheduleVisit(Map<String, dynamic> body) {
    return _apiClient.scheduleNurseVisit(body);
  }

  Future<NurseVisitsResponseModel> getVisits({String? date, String? status}) {
    return _apiClient.getNurseVisits(date, status);
  }

  Future<NurseVisitDetailResponseModel> getVisitDetail(int id) {
    return _apiClient.getNurseVisitDetail(id);
  }

  Future<BaseResponseModel> updateVisitStatus(
    int id,
    Map<String, dynamic> body,
  ) {
    return _apiClient.updateNurseVisitStatus(id, body);
  }

  Future<NurseVisitTasksResponseModel> getVisitTasks(int id) {
    return _apiClient.getNurseVisitTasks(id);
  }

  Future<BaseResponseModel> updateVisitTask(
    int id,
    String taskId,
    Map<String, dynamic> body,
  ) {
    return _apiClient.updateNurseVisitTask(id, taskId, body);
  }

  Future<BaseResponseModel> recordVitals(int id, Map<String, dynamic> body) {
    return _apiClient.recordNurseVisitVitals(id, body);
  }

  Future<dynamic> getCancellationReasons() {
    return _apiClient.getNurseVisitCancellationReasons();
  }

  Future<BaseResponseModel> cannotProceed(
    int id,
    Map<String, dynamic> body,
  ) {
    return _apiClient.nurseVisitCannotProceed(id, body);
  }

  Future<BaseResponseModel> completeVisit(
    int id,
    Map<String, dynamic> body,
  ) {
    return _apiClient.completeNurseVisit(id, body);
  }

  Future<BaseResponseModel> submitReport(int id, Map<String, dynamic> body) {
    return _apiClient.submitNurseVisitReport(id, body);
  }

  Future<BaseResponseModel> scheduleFollowUp(
    int id,
    Map<String, dynamic> body,
  ) {
    return _apiClient.scheduleNurseVisitFollowUp(id, body);
  }

  Future<BaseResponseModel> escalate(int id, Map<String, dynamic> body) {
    return _apiClient.escalateNurseVisit(id, body);
  }

  Future<BaseResponseModel> triggerEmergency(
    int id,
    Map<String, dynamic> body,
  ) {
    return _apiClient.triggerNurseVisitEmergency(id, body);
  }

  Future<BaseResponseModel> recordCannulation(
    int id,
    Map<String, dynamic> body,
  ) {
    return _apiClient.recordNurseVisitCannulation(id, body);
  }

  Future<BaseResponseModel> administerMedication(
    int id,
    Map<String, dynamic> body,
  ) {
    return _apiClient.administerNurseVisitMedication(id, body);
  }

  Future<BaseResponseModel> recordWoundCare(
    int id,
    Map<String, dynamic> body,
  ) {
    return _apiClient.recordNurseVisitWoundCare(id, body);
  }
}
