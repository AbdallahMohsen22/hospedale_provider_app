import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/models/nurse_visit_model.dart';

part 'nurse_visits_state.freezed.dart';

@freezed
class NurseVisitsState with _$NurseVisitsState {
  const factory NurseVisitsState.initial() = _Initial;

  // Waiting patients (patient-level queue)
  const factory NurseVisitsState.waitingPatientsLoading() =
      _WaitingPatientsLoading;
  const factory NurseVisitsState.waitingPatientsSuccess(
    List<NurseWaitingPatientItem> patients,
  ) = _WaitingPatientsSuccess;
  const factory NurseVisitsState.waitingPatientsError(String message) =
      _WaitingPatientsError;

  // Patient search
  const factory NurseVisitsState.patientSearchLoading() = _PatientSearchLoading;
  const factory NurseVisitsState.patientSearchSuccess(
    List<NursePatientSearchItem> patients,
  ) = _PatientSearchSuccess;
  const factory NurseVisitsState.patientSearchError(String message) =
      _PatientSearchError;

  // Schedule a new visit
  const factory NurseVisitsState.scheduleVisitLoading() = _ScheduleVisitLoading;
  const factory NurseVisitsState.scheduleVisitSuccess(String message) =
      _ScheduleVisitSuccess;
  const factory NurseVisitsState.scheduleVisitError(String message) =
      _ScheduleVisitError;

  // Visits list (scheduled visit instances)
  const factory NurseVisitsState.visitsLoading() = _VisitsLoading;
  const factory NurseVisitsState.visitsSuccess(
    List<NurseVisitListItem> visits,
  ) = _VisitsSuccess;
  const factory NurseVisitsState.visitsError(String message) = _VisitsError;

  // Visit detail
  const factory NurseVisitsState.visitDetailLoading() = _VisitDetailLoading;
  const factory NurseVisitsState.visitDetailSuccess(
    NurseVisitDetailData visit,
  ) = _VisitDetailSuccess;
  const factory NurseVisitsState.visitDetailNotFound() = _VisitDetailNotFound;
  const factory NurseVisitsState.visitDetailError(String message) =
      _VisitDetailError;

  // Status transition
  const factory NurseVisitsState.updateStatusLoading() = _UpdateStatusLoading;
  const factory NurseVisitsState.updateStatusSuccess(String message) =
      _UpdateStatusSuccess;
  const factory NurseVisitsState.updateStatusError(String message) =
      _UpdateStatusError;

  // Tasks
  const factory NurseVisitsState.tasksLoading() = _TasksLoading;
  const factory NurseVisitsState.tasksSuccess(
    List<NurseVisitTaskItem> tasks,
  ) = _TasksSuccess;
  const factory NurseVisitsState.tasksError(String message) = _TasksError;
  const factory NurseVisitsState.updateTaskSuccess(String message) =
      _UpdateTaskSuccess;
  const factory NurseVisitsState.updateTaskError(String message) =
      _UpdateTaskError;

  // Vitals
  const factory NurseVisitsState.recordVitalsLoading() = _RecordVitalsLoading;
  const factory NurseVisitsState.recordVitalsSuccess(String message) =
      _RecordVitalsSuccess;
  const factory NurseVisitsState.recordVitalsError(String message) =
      _RecordVitalsError;

  // Cannot proceed / cancellation
  const factory NurseVisitsState.cancellationReasonsSuccess(dynamic reasons) =
      _CancellationReasonsSuccess;
  const factory NurseVisitsState.cancellationReasonsError(String message) =
      _CancellationReasonsError;
  const factory NurseVisitsState.cannotProceedLoading() = _CannotProceedLoading;
  const factory NurseVisitsState.cannotProceedSuccess(String message) =
      _CannotProceedSuccess;
  const factory NurseVisitsState.cannotProceedError(String message) =
      _CannotProceedError;

  // Completion
  const factory NurseVisitsState.completeVisitLoading() = _CompleteVisitLoading;
  const factory NurseVisitsState.completeVisitSuccess(String message) =
      _CompleteVisitSuccess;
  const factory NurseVisitsState.completeVisitError(String message) =
      _CompleteVisitError;

  // Escalation & Emergency
  const factory NurseVisitsState.escalateLoading() = _EscalateLoading;
  const factory NurseVisitsState.escalateSuccess(String message) =
      _EscalateSuccess;
  const factory NurseVisitsState.escalateError(String message) = _EscalateError;
  const factory NurseVisitsState.emergencyLoading() = _EmergencyLoading;
  const factory NurseVisitsState.emergencySuccess(String message) =
      _EmergencySuccess;
  const factory NurseVisitsState.emergencyError(String message) =
      _EmergencyError;

  // Follow-up
  const factory NurseVisitsState.followUpLoading() = _FollowUpLoading;
  const factory NurseVisitsState.followUpSuccess(String message) =
      _FollowUpSuccess;
  const factory NurseVisitsState.followUpError(String message) = _FollowUpError;

  // Route optimize
  const factory NurseVisitsState.optimizeRouteLoading() =
      _OptimizeRouteLoading;
  const factory NurseVisitsState.optimizeRouteSuccess(String message) =
      _OptimizeRouteSuccess;
  const factory NurseVisitsState.optimizeRouteError(String message) =
      _OptimizeRouteError;
}
