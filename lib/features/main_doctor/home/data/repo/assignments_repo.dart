import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/available_assignments_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_details_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_report_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_tracking_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_vitals_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AssignmentsRepo {
  AssignmentsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<AvailableAssignmentsResponseModel> getAvailableAssignments() async {
    return _apiClient.getAvailableAssignments();
  }

  Future<ActiveAssignmentResponseModel> getActiveAssignment() async {
    return _apiClient.getActiveAssignment();
  }

  Future<AcceptAssignmentResponseModel> acceptAssignment(
    int assignmentId,
  ) async {
    return _apiClient.acceptAssignment({
      'assignment_id': assignmentId,
    });
  }

  Future<AcceptAssignmentResponseModel> declineAssignment(
    int assignmentId,
  ) async {
    return _apiClient.declineAssignment({
      'assignment_id': assignmentId,
    });
  }

  Future<VisitDetailsResponseModel> getVisitDetails(int id) async {
    return _apiClient.getVisitDetails(id);
  }

  Future<VisitArriveResponseModel> markAsArrived(
    int id,
    double lat,
    double lng,
  ) async {
    return _apiClient.markAsArrived(id, {
      'latitude': lat,
      'longitude': lng,
    });
  }

  Future<VisitStartResponseModel> startTreatment(int id) async {
    return _apiClient.startTreatment(id);
  }

  Future<VisitCompleteResponseModel> completeTreatment(int id) async {
    return _apiClient.completeTreatment(id);
  }

  Future<VisitTrackingResponseModel> getVisitTracking(int id) async {
    return _apiClient.getVisitTracking(id);
  }

  Future<VisitVitalsResponseModel> recordVitals(
    int id,
    Map<String, dynamic> body,
  ) async {
    return _apiClient.recordVitals(id, body);
  }

  Future<VisitReportResponseModel> submitReport(
    int id,
    Map<String, dynamic> body,
  ) async {
    return _apiClient.submitReport(id, body);
  }
}
