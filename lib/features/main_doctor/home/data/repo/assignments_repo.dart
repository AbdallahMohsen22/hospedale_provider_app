import 'dart:io';

import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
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

  Future<Map<String, dynamic>> verifyPatient(
    int id, {
    required bool consentConfirmed,
  }) async {
    final response = await _apiClient.verifyPatient(id, {
      'consent_confirmed': consentConfirmed ? 1 : 0,
    });
    return response is Map<String, dynamic> ? response : <String, dynamic>{};
  }

  Future<List<Map<String, dynamic>>> getCancellationReasons() async {
    final response = await _apiClient.getCancellationReasons();
    final raw = response is Map<String, dynamic>
        ? (response['data'] ?? response['reasons'])
        : response;
    if (raw is List) {
      return raw.whereType<Map<String, dynamic>>().toList();
    }
    return const [];
  }

  Future<BaseResponseModel> cannotProceedWithVisit(
    int id, {
    required int reasonId,
    String? notes,
  }) async {
    return _apiClient.cannotProceedWithVisit(id, {
      'reason_id': reasonId,
      if (notes != null && notes.isNotEmpty) 'notes': notes,
    });
  }

  Future<List<Map<String, dynamic>>> getIvFluidsCatalogue() async {
    final response = await _apiClient.getIvFluidsCatalogue();
    final raw = response is Map<String, dynamic> ? response['data'] : response;
    if (raw is List) {
      return raw.whereType<Map<String, dynamic>>().toList();
    }
    return const [];
  }

  Future<Map<String, dynamic>> submitIvReport(
    int id,
    Map<String, dynamic> body,
  ) async {
    final response = await _apiClient.submitIvReport(id, body);
    return response is Map<String, dynamic> ? response : <String, dynamic>{};
  }

  Future<List<Map<String, dynamic>>> getVisitOutcomeReasons() async {
    final response = await _apiClient.getVisitOutcomeReasons();
    final data = response is Map<String, dynamic> ? response['data'] : null;
    // Real shape is `{data: {outcomes: [...]}}` - a nested object, not a
    // bare list directly under `data`.
    final raw = data is Map<String, dynamic> ? data['outcomes'] : data;
    if (raw is List) {
      return raw.whereType<Map<String, dynamic>>().toList();
    }
    return const [];
  }

  Future<Map<String, dynamic>> submitCompletionReport(
    int id,
    Map<String, dynamic> body,
  ) async {
    final response = await _apiClient.submitCompletionReport(id, body);
    return response is Map<String, dynamic> ? response : <String, dynamic>{};
  }

  Future<Map<String, dynamic>> escalateVisit(
    int id,
    Map<String, dynamic> body,
  ) async {
    final response = await _apiClient.escalateVisit(id, body);
    return response is Map<String, dynamic> ? response : <String, dynamic>{};
  }

  /// Used for the patient ID-photo capture step during check-in - reuses
  /// the same visit-photos endpoint the Patient Documentation screen uses
  /// (there's no separate identity-verification upload endpoint).
  Future<void> uploadIdPhoto(int id, File photo) async {
    await _apiClient.addVisitPhoto(id, photo);
  }
}
