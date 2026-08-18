import 'package:flutter_bloc/flutter_bloc.dart';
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
      emit(AssignmentsState.acceptAssignmentError(e.toString()));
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
}
