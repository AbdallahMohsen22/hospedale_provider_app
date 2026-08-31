import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/repo/nurse_visits_repo.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class NurseVisitsCubit extends Cubit<NurseVisitsState> {
  NurseVisitsCubit(this._repo) : super(const NurseVisitsState.initial());
  final NurseVisitsRepo _repo;

  Future<void> getWaitingPatients({String? department, String? status}) async {
    emit(const NurseVisitsState.waitingPatientsLoading());
    try {
      final response = await _repo.getWaitingPatients(
        department: department,
        status: status,
      );
      if (response.status ?? false) {
        emit(NurseVisitsState.waitingPatientsSuccess(response.data ?? []));
      } else {
        emit(
          NurseVisitsState.waitingPatientsError(
            response.message ?? "Failed to fetch waiting patients",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.waitingPatientsError(e.toString()));
    }
  }

  Future<void> searchPatients(String query) async {
    if (query.trim().isEmpty) {
      emit(const NurseVisitsState.patientSearchSuccess([]));
      return;
    }
    emit(const NurseVisitsState.patientSearchLoading());
    try {
      final response = await _repo.searchPatients(query);
      if (response.status ?? false) {
        emit(NurseVisitsState.patientSearchSuccess(response.data ?? []));
      } else {
        emit(
          NurseVisitsState.patientSearchError(
            response.message ?? "Failed to search patients",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.patientSearchError(e.toString()));
    }
  }

  Future<void> scheduleVisit(Map<String, dynamic> body) async {
    emit(const NurseVisitsState.scheduleVisitLoading());
    try {
      final response = await _repo.scheduleVisit(body);
      if (response.status ?? false) {
        emit(
          NurseVisitsState.scheduleVisitSuccess(
            response.message ?? "Visit scheduled successfully",
          ),
        );
      } else {
        emit(
          NurseVisitsState.scheduleVisitError(
            response.message ?? "Failed to schedule visit",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.scheduleVisitError(e.toString()));
    }
  }

  Future<void> getVisits({String? date, String? status}) async {
    emit(const NurseVisitsState.visitsLoading());
    try {
      final response = await _repo.getVisits(date: date, status: status);
      if (response.status ?? false) {
        emit(NurseVisitsState.visitsSuccess(response.data?.visits ?? []));
      } else {
        emit(
          NurseVisitsState.visitsError(
            response.message ?? "Failed to fetch visits",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.visitsError(e.toString()));
    }
  }

  Future<void> getVisitDetail(int id) async {
    emit(const NurseVisitsState.visitDetailLoading());
    try {
      final response = await _repo.getVisitDetail(id);
      if ((response.status ?? false) && response.data != null) {
        emit(NurseVisitsState.visitDetailSuccess(response.data!));
      } else {
        emit(
          NurseVisitsState.visitDetailError(
            response.message ?? "Failed to fetch visit details",
          ),
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        emit(const NurseVisitsState.visitDetailNotFound());
      } else {
        emit(
          NurseVisitsState.visitDetailError(
            ErrorHandler.handle(e).failure.message,
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.visitDetailError(e.toString()));
    }
  }

  Future<void> updateVisitStatus(
    int id, {
    required String status,
    double? latitude,
    double? longitude,
    String? notes,
  }) async {
    emit(const NurseVisitsState.updateStatusLoading());
    try {
      final response = await _repo.updateVisitStatus(id, {
        'status': status,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
        if (notes != null) 'notes': notes,
      });
      if (response.status ?? false) {
        emit(
          NurseVisitsState.updateStatusSuccess(
            response.message ?? "Status updated",
          ),
        );
        getVisitDetail(id);
      } else {
        emit(
          NurseVisitsState.updateStatusError(
            response.message ?? "Failed to update status",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.updateStatusError(e.toString()));
    }
  }

  Future<void> getVisitTasks(int id) async {
    emit(const NurseVisitsState.tasksLoading());
    try {
      final response = await _repo.getVisitTasks(id);
      if (response.status ?? false) {
        emit(NurseVisitsState.tasksSuccess(response.data ?? []));
      } else {
        emit(
          NurseVisitsState.tasksError(
            response.message ?? "Failed to fetch tasks",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.tasksError(e.toString()));
    }
  }

  Future<void> updateVisitTask(
    int id,
    String taskId, {
    required bool isCompleted,
    String? notes,
  }) async {
    try {
      final response = await _repo.updateVisitTask(id, taskId, {
        'is_completed': isCompleted,
        if (notes != null) 'notes': notes,
      });
      if (response.status ?? false) {
        emit(
          NurseVisitsState.updateTaskSuccess(
            response.message ?? "Task updated",
          ),
        );
        getVisitTasks(id);
      } else {
        emit(
          NurseVisitsState.updateTaskError(
            response.message ?? "Failed to update task",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.updateTaskError(e.toString()));
    }
  }

  Future<void> recordVitals(int id, Map<String, dynamic> body) async {
    emit(const NurseVisitsState.recordVitalsLoading());
    try {
      final response = await _repo.recordVitals(id, body);
      if (response.status ?? false) {
        emit(
          NurseVisitsState.recordVitalsSuccess(
            response.message ?? "Vitals recorded",
          ),
        );
      } else {
        emit(
          NurseVisitsState.recordVitalsError(
            response.message ?? "Failed to record vitals",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.recordVitalsError(e.toString()));
    }
  }

  Future<void> getCancellationReasons() async {
    try {
      final reasons = await _repo.getCancellationReasons();
      emit(NurseVisitsState.cancellationReasonsSuccess(reasons));
    } catch (e) {
      emit(NurseVisitsState.cancellationReasonsError(e.toString()));
    }
  }

  Future<void> cannotProceed(
    int id, {
    required String reasonCode,
    String? notes,
    double? latitude,
    double? longitude,
  }) async {
    emit(const NurseVisitsState.cannotProceedLoading());
    try {
      final response = await _repo.cannotProceed(id, {
        'reason_code': reasonCode,
        if (notes != null) 'notes': notes,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
      });
      if (response.status ?? false) {
        emit(
          NurseVisitsState.cannotProceedSuccess(
            response.message ?? "Visit marked as cannot proceed",
          ),
        );
      } else {
        emit(
          NurseVisitsState.cannotProceedError(
            response.message ?? "Failed to update visit",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.cannotProceedError(e.toString()));
    }
  }

  Future<void> completeVisit(int id, Map<String, dynamic> body) async {
    emit(const NurseVisitsState.completeVisitLoading());
    try {
      final response = await _repo.completeVisit(id, body);
      if (response.status ?? false) {
        emit(
          NurseVisitsState.completeVisitSuccess(
            response.message ?? "Visit completed successfully",
          ),
        );
      } else {
        emit(
          NurseVisitsState.completeVisitError(
            response.message ?? "Failed to complete visit",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.completeVisitError(e.toString()));
    }
  }

  Future<void> escalate(
    int id, {
    required String reason,
    required String urgency,
    String? notes,
  }) async {
    emit(const NurseVisitsState.escalateLoading());
    try {
      final response = await _repo.escalate(id, {
        'reason': reason,
        'urgency': urgency,
        if (notes != null) 'notes': notes,
      });
      if (response.status ?? false) {
        emit(
          NurseVisitsState.escalateSuccess(
            response.message ?? "Escalation submitted",
          ),
        );
      } else {
        emit(
          NurseVisitsState.escalateError(
            response.message ?? "Failed to escalate",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.escalateError(e.toString()));
    }
  }

  Future<void> triggerEmergency(int id, Map<String, dynamic> body) async {
    emit(const NurseVisitsState.emergencyLoading());
    try {
      final response = await _repo.triggerEmergency(id, body);
      if (response.status ?? false) {
        emit(
          NurseVisitsState.emergencySuccess(
            response.message ?? "Emergency dispatched",
          ),
        );
      } else {
        emit(
          NurseVisitsState.emergencyError(
            response.message ?? "Failed to trigger emergency",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.emergencyError(e.toString()));
    }
  }

  Future<void> scheduleFollowUp(
    int id, {
    required String scheduledDate,
    String? notes,
  }) async {
    emit(const NurseVisitsState.followUpLoading());
    try {
      final response = await _repo.scheduleFollowUp(id, {
        'scheduled_date': scheduledDate,
        if (notes != null) 'notes': notes,
      });
      if (response.status ?? false) {
        emit(
          NurseVisitsState.followUpSuccess(
            response.message ?? "Follow-up scheduled",
          ),
        );
      } else {
        emit(
          NurseVisitsState.followUpError(
            response.message ?? "Failed to schedule follow-up",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.followUpError(e.toString()));
    }
  }

  Future<void> optimizeRoute({
    required double latitude,
    required double longitude,
  }) async {
    emit(const NurseVisitsState.optimizeRouteLoading());
    try {
      final response = await _repo.optimizeRoute({
        'latitude': latitude,
        'longitude': longitude,
      });
      if (response.status ?? false) {
        emit(
          NurseVisitsState.optimizeRouteSuccess(
            response.message ?? "Route optimized",
          ),
        );
        await getVisits();
      } else {
        emit(
          NurseVisitsState.optimizeRouteError(
            response.message ?? "Failed to optimize route",
          ),
        );
      }
    } catch (e) {
      emit(NurseVisitsState.optimizeRouteError(e.toString()));
    }
  }
}
