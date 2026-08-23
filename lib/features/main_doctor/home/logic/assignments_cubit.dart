import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/assignments_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AssignmentsCubit extends Cubit<AssignmentsState> {
  AssignmentsCubit(this._repo) : super(const AssignmentsState.initial());
  final AssignmentsRepo _repo;

  Future<void> getAvailableAssignments() async {
    emit(const AssignmentsState.getAvailableAssignmentsLoading());
    try {
      final response = await _repo.getAvailableAssignments();
      if (response.status ?? false) {
        emit(
          AssignmentsState.getAvailableAssignmentsSuccess(response.data ?? []),
        );
      } else {
        emit(
          AssignmentsState.getAvailableAssignmentsError(
            response.message ?? "Error fetching assignments",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.getAvailableAssignmentsError(e.toString()));
    }
  }

  Future<void> getActiveAssignment() async {
    emit(const AssignmentsState.getActiveAssignmentLoading());
    try {
      final response = await _repo.getActiveAssignment();
      if (response.status ?? false) {
        emit(AssignmentsState.getActiveAssignmentSuccess(response.data));
      } else {
        emit(
          AssignmentsState.getActiveAssignmentError(
            response.message ?? "Error fetching active assignment",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.getActiveAssignmentError(e.toString()));
    }
  }

  Future<void> acceptAssignment(int assignmentId) async {
    emit(const AssignmentsState.acceptAssignmentLoading());
    try {
      final response = await _repo.acceptAssignment(assignmentId);
      if (response.status ?? false) {
        emit(
          AssignmentsState.acceptAssignmentSuccess(
            response.message ?? "Assignment accepted successfully",
          ),
        );
        // Refresh both the available list and the active-assignment card
        // so the newly accepted assignment shows up immediately.
        await getAvailableAssignments();
        await getActiveAssignment();
      } else {
        emit(
          AssignmentsState.acceptAssignmentError(
            response.message ?? "Error accepting assignment",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.acceptAssignmentError(_errorMessage(e)));
    }
  }

  Future<void> declineAssignment(int assignmentId) async {
    emit(const AssignmentsState.declineAssignmentLoading());
    try {
      final response = await _repo.declineAssignment(assignmentId);
      if (response.status ?? false) {
        emit(
          AssignmentsState.declineAssignmentSuccess(
            response.message ?? "Assignment declined successfully",
          ),
        );
        getAvailableAssignments(); // Refresh the list
      } else {
        emit(
          AssignmentsState.declineAssignmentError(
            response.message ?? "Error declining assignment",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.declineAssignmentError(e.toString()));
    }
  }

  Future<void> getVisitDetails(int id) async {
    emit(const AssignmentsState.getVisitDetailsLoading());
    try {
      final response = await _repo.getVisitDetails(id);
      if ((response.status ?? false) && response.data != null) {
        emit(AssignmentsState.getVisitDetailsSuccess(response.data!));
      } else {
        emit(
          AssignmentsState.getVisitDetailsError(
            response.message ?? "Error fetching visit details",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.getVisitDetailsError(e.toString()));
    }
  }

  Future<void> markAsArrived(int id, double lat, double lng) async {
    emit(const AssignmentsState.markAsArrivedLoading());
    try {
      final response = await _repo.markAsArrived(id, lat, lng);
      if ((response.status ?? false) && response.data != null) {
        emit(AssignmentsState.markAsArrivedSuccess(response.data!));
      } else {
        emit(
          AssignmentsState.markAsArrivedError(
            response.message ?? "Error marking as arrived",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.markAsArrivedError(e.toString()));
    }
  }

  Future<void> startTreatment(int id) async {
    emit(const AssignmentsState.startTreatmentLoading());
    try {
      final response = await _repo.startTreatment(id);
      if ((response.status ?? false) && response.data != null) {
        emit(AssignmentsState.startTreatmentSuccess(response.data!));
      } else {
        emit(
          AssignmentsState.startTreatmentError(
            response.message ?? "Error starting treatment",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.startTreatmentError(e.toString()));
    }
  }

  Future<void> completeTreatment(int id) async {
    emit(const AssignmentsState.completeTreatmentLoading());
    try {
      final response = await _repo.completeTreatment(id);
      if ((response.status ?? false) && response.data != null) {
        emit(AssignmentsState.completeTreatmentSuccess(response.data!));
      } else {
        emit(
          AssignmentsState.completeTreatmentError(
            response.message ?? "Error completing treatment",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.completeTreatmentError(e.toString()));
    }
  }

  Future<void> getVisitTracking(int id) async {
    emit(const AssignmentsState.getVisitTrackingLoading());
    try {
      final response = await _repo.getVisitTracking(id);
      if ((response.status ?? false) && response.data != null) {
        emit(AssignmentsState.getVisitTrackingSuccess(response.data!));
      } else {
        emit(
          AssignmentsState.getVisitTrackingError(
            response.message ?? "Error fetching tracking data",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.getVisitTrackingError(e.toString()));
    }
  }

  Future<void> recordVitals(int id, Map<String, dynamic> body) async {
    emit(const AssignmentsState.recordVitalsLoading());
    try {
      final response = await _repo.recordVitals(id, body);
      if ((response.status ?? false) && response.data != null) {
        emit(AssignmentsState.recordVitalsSuccess(response.data!));
      } else {
        emit(
          AssignmentsState.recordVitalsError(
            response.message ?? "Error recording vitals",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.recordVitalsError(e.toString()));
    }
  }

  Future<void> submitReport(int id, Map<String, dynamic> body) async {
    emit(const AssignmentsState.submitReportLoading());
    try {
      final response = await _repo.submitReport(id, body);
      if ((response.status ?? false) && response.data != null) {
        emit(AssignmentsState.submitReportSuccess(response.data!));
      } else {
        emit(
          AssignmentsState.submitReportError(
            response.message ?? "Error submitting report",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.submitReportError(e.toString()));
    }
  }

  Future<void> verifyPatient(int id, {required bool consentConfirmed}) async {
    emit(const AssignmentsState.verifyPatientLoading());
    try {
      await _repo.verifyPatient(id, consentConfirmed: consentConfirmed);
      emit(const AssignmentsState.verifyPatientSuccess());
    } catch (e) {
      emit(AssignmentsState.verifyPatientError(e.toString()));
    }
  }

  Future<void> getCancellationReasons() async {
    emit(const AssignmentsState.getCancellationReasonsLoading());
    try {
      final reasons = await _repo.getCancellationReasons();
      emit(AssignmentsState.getCancellationReasonsSuccess(reasons));
    } catch (e) {
      emit(AssignmentsState.getCancellationReasonsError(e.toString()));
    }
  }

  Future<void> cannotProceedWithVisit(
    int id, {
    required int reasonId,
    String? notes,
  }) async {
    emit(const AssignmentsState.cannotProceedLoading());
    try {
      final response = await _repo.cannotProceedWithVisit(
        id,
        reasonId: reasonId,
        notes: notes,
      );
      if (response.status ?? true) {
        emit(
          AssignmentsState.cannotProceedSuccess(
            response.message ?? "Visit cancelled",
          ),
        );
      } else {
        emit(
          AssignmentsState.cannotProceedError(
            response.message ?? "Error cancelling visit",
          ),
        );
      }
    } catch (e) {
      emit(AssignmentsState.cannotProceedError(e.toString()));
    }
  }

  Future<void> getIvFluidsCatalogue() async {
    emit(const AssignmentsState.getIvFluidsLoading());
    try {
      final fluids = await _repo.getIvFluidsCatalogue();
      emit(AssignmentsState.getIvFluidsSuccess(fluids));
    } catch (e) {
      emit(AssignmentsState.getIvFluidsError(e.toString()));
    }
  }

  Future<void> submitIvReport(int id, Map<String, dynamic> body) async {
    emit(const AssignmentsState.submitIvReportLoading());
    try {
      await _repo.submitIvReport(id, body);
      emit(const AssignmentsState.submitIvReportSuccess());
    } catch (e) {
      emit(AssignmentsState.submitIvReportError(e.toString()));
    }
  }

  Future<void> getVisitOutcomeReasons() async {
    emit(const AssignmentsState.getOutcomeReasonsLoading());
    try {
      final reasons = await _repo.getVisitOutcomeReasons();
      emit(AssignmentsState.getOutcomeReasonsSuccess(reasons));
    } catch (e) {
      emit(AssignmentsState.getOutcomeReasonsError(e.toString()));
    }
  }

  Future<void> submitCompletionReport(
    int id,
    Map<String, dynamic> body,
  ) async {
    emit(const AssignmentsState.submitCompletionLoading());
    try {
      final data = await _repo.submitCompletionReport(id, body);
      emit(AssignmentsState.submitCompletionSuccess(data));
    } catch (e) {
      emit(AssignmentsState.submitCompletionError(e.toString()));
    }
  }

  Future<void> escalateVisit(int id, Map<String, dynamic> body) async {
    emit(const AssignmentsState.escalateVisitLoading());
    try {
      await _repo.escalateVisit(id, body);
      emit(const AssignmentsState.escalateVisitSuccess());
    } catch (e) {
      emit(AssignmentsState.escalateVisitError(e.toString()));
    }
  }

  Future<void> uploadIdPhoto(int id, File photo) async {
    emit(const AssignmentsState.uploadIdPhotoLoading());
    try {
      await _repo.uploadIdPhoto(id, photo);
      emit(const AssignmentsState.uploadIdPhotoSuccess());
    } catch (e) {
      emit(AssignmentsState.uploadIdPhotoError(_errorMessage(e)));
    }
  }

  String _errorMessage(Object error) {
    try {
      return ErrorHandler.handle(error).failure.message;
    } catch (_) {
      return error.toString();
    }
  }
}
