import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/available_assignments_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_details_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_report_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_tracking_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_vitals_response_model.dart';

part 'assignments_state.freezed.dart';

@freezed
class AssignmentsState with _$AssignmentsState {
  const factory AssignmentsState.initial() = _Initial;

  const factory AssignmentsState.getAvailableAssignmentsLoading() =
      _GetAvailableAssignmentsLoading;
  const factory AssignmentsState.getAvailableAssignmentsSuccess(
    List<AssignmentModel> assignments,
  ) = _GetAvailableAssignmentsSuccess;
  const factory AssignmentsState.getAvailableAssignmentsError(String message) =
      _GetAvailableAssignmentsError;

  const factory AssignmentsState.getActiveAssignmentLoading() =
      _GetActiveAssignmentLoading;
  const factory AssignmentsState.getActiveAssignmentSuccess(
    ActiveAssignmentModel? activeAssignment,
  ) = _GetActiveAssignmentSuccess;
  const factory AssignmentsState.getActiveAssignmentError(String message) =
      _GetActiveAssignmentError;

  const factory AssignmentsState.acceptAssignmentLoading() =
      _AcceptAssignmentLoading;
  const factory AssignmentsState.acceptAssignmentSuccess(String message) =
      _AcceptAssignmentSuccess;
  const factory AssignmentsState.acceptAssignmentError(String message) =
      _AcceptAssignmentError;

  const factory AssignmentsState.declineAssignmentLoading() =
      _DeclineAssignmentLoading;
  const factory AssignmentsState.declineAssignmentSuccess(String message) =
      _DeclineAssignmentSuccess;
  const factory AssignmentsState.declineAssignmentError(String message) =
      _DeclineAssignmentError;

  // Visit Details
  const factory AssignmentsState.getVisitDetailsLoading() =
      _GetVisitDetailsLoading;
  const factory AssignmentsState.getVisitDetailsSuccess(
    VisitDetailsData visit,
  ) = _GetVisitDetailsSuccess;
  const factory AssignmentsState.getVisitDetailsError(String message) =
      _GetVisitDetailsError;

  // Arrive
  const factory AssignmentsState.markAsArrivedLoading() = _MarkAsArrivedLoading;
  const factory AssignmentsState.markAsArrivedSuccess(VisitArriveData data) =
      _MarkAsArrivedSuccess;
  const factory AssignmentsState.markAsArrivedError(String message) =
      _MarkAsArrivedError;

  // Start Treatment
  const factory AssignmentsState.startTreatmentLoading() =
      _StartTreatmentLoading;
  const factory AssignmentsState.startTreatmentSuccess(VisitStartData data) =
      _StartTreatmentSuccess;
  const factory AssignmentsState.startTreatmentError(String message) =
      _StartTreatmentError;

  // Complete Treatment
  const factory AssignmentsState.completeTreatmentLoading() =
      _CompleteTreatmentLoading;
  const factory AssignmentsState.completeTreatmentSuccess(
    VisitCompleteData data,
  ) = _CompleteTreatmentSuccess;
  const factory AssignmentsState.completeTreatmentError(String message) =
      _CompleteTreatmentError;

  // Tracking
  const factory AssignmentsState.getVisitTrackingLoading() =
      _GetVisitTrackingLoading;
  const factory AssignmentsState.getVisitTrackingSuccess(
    VisitTrackingData data,
  ) = _GetVisitTrackingSuccess;
  const factory AssignmentsState.getVisitTrackingError(String message) =
      _GetVisitTrackingError;

  // Vitals
  const factory AssignmentsState.recordVitalsLoading() = _RecordVitalsLoading;
  const factory AssignmentsState.recordVitalsSuccess(VisitVitalsData data) =
      _RecordVitalsSuccess;
  const factory AssignmentsState.recordVitalsError(String message) =
      _RecordVitalsError;

  // Report
  const factory AssignmentsState.submitReportLoading() = _SubmitReportLoading;
  const factory AssignmentsState.submitReportSuccess(VisitReportData data) =
      _SubmitReportSuccess;
  const factory AssignmentsState.submitReportError(String message) =
      _SubmitReportError;

  // Patient verification (check-in step before treatment)
  const factory AssignmentsState.verifyPatientLoading() = _VerifyPatientLoading;
  const factory AssignmentsState.verifyPatientSuccess() = _VerifyPatientSuccess;
  const factory AssignmentsState.verifyPatientError(String message) =
      _VerifyPatientError;

  // Cancellation reasons (for "Cannot Proceed")
  const factory AssignmentsState.getCancellationReasonsLoading() =
      _GetCancellationReasonsLoading;
  const factory AssignmentsState.getCancellationReasonsSuccess(
    List<Map<String, dynamic>> reasons,
  ) = _GetCancellationReasonsSuccess;
  const factory AssignmentsState.getCancellationReasonsError(String message) =
      _GetCancellationReasonsError;

  // Cannot proceed
  const factory AssignmentsState.cannotProceedLoading() = _CannotProceedLoading;
  const factory AssignmentsState.cannotProceedSuccess(String message) =
      _CannotProceedSuccess;
  const factory AssignmentsState.cannotProceedError(String message) =
      _CannotProceedError;

  // IV fluids catalogue
  const factory AssignmentsState.getIvFluidsLoading() = _GetIvFluidsLoading;
  const factory AssignmentsState.getIvFluidsSuccess(
    List<Map<String, dynamic>> fluids,
  ) = _GetIvFluidsSuccess;
  const factory AssignmentsState.getIvFluidsError(String message) =
      _GetIvFluidsError;

  // IV report submit
  const factory AssignmentsState.submitIvReportLoading() =
      _SubmitIvReportLoading;
  const factory AssignmentsState.submitIvReportSuccess() =
      _SubmitIvReportSuccess;
  const factory AssignmentsState.submitIvReportError(String message) =
      _SubmitIvReportError;

  // Visit outcome reasons
  const factory AssignmentsState.getOutcomeReasonsLoading() =
      _GetOutcomeReasonsLoading;
  const factory AssignmentsState.getOutcomeReasonsSuccess(
    List<Map<String, dynamic>> reasons,
  ) = _GetOutcomeReasonsSuccess;
  const factory AssignmentsState.getOutcomeReasonsError(String message) =
      _GetOutcomeReasonsError;

  // Completion report submit
  const factory AssignmentsState.submitCompletionLoading() =
      _SubmitCompletionLoading;
  const factory AssignmentsState.submitCompletionSuccess(
    Map<String, dynamic> data,
  ) = _SubmitCompletionSuccess;
  const factory AssignmentsState.submitCompletionError(String message) =
      _SubmitCompletionError;

  // Escalation
  const factory AssignmentsState.escalateVisitLoading() = _EscalateVisitLoading;
  const factory AssignmentsState.escalateVisitSuccess() = _EscalateVisitSuccess;
  const factory AssignmentsState.escalateVisitError(String message) =
      _EscalateVisitError;

  // Patient ID photo capture (check-in verification)
  const factory AssignmentsState.uploadIdPhotoLoading() = _UploadIdPhotoLoading;
  const factory AssignmentsState.uploadIdPhotoSuccess() = _UploadIdPhotoSuccess;
  const factory AssignmentsState.uploadIdPhotoError(String message) =
      _UploadIdPhotoError;
}
