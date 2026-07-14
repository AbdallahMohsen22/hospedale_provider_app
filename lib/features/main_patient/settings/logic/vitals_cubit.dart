import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/booking_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/vitals_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/vitals_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class VitalsCubit extends Cubit<VitalsState> {
  VitalsCubit(this._repo) : super(const VitalsState.initial());
  final SettingsRepo _repo;

  List<VitalSignModel> allVitals = [];
  int currentPage = 1;
  PaginationModel? pagination;

  Future<void> getVitals({int page = 1}) async {
    if (page == 1) {
      allVitals = [];
      currentPage = 1;
      emit(const VitalsState.getVitalsLoading());
    }

    try {
      final response = await _repo.getPatientVitals(page);
      if (response.status ?? false) {
        allVitals.addAll(response.data ?? []);
        pagination = response.pagination;
        emit(VitalsState.getVitalsSuccess(allVitals, pagination));
      } else {
        emit(
          VitalsState.getVitalsError(
            response.message ?? "Failed to load vitals",
          ),
        );
      }
    } catch (e) {
      emit(VitalsState.getVitalsError(e.toString()));
    }
  }

  Future<bool> loadMoreVitals() async {
    if (pagination == null || currentPage >= (pagination!.lastPage ?? 1)) {
      return true; // Stop fetching
    }

    try {
      final nextPage = currentPage + 1;
      final response = await _repo.getPatientVitals(nextPage);
      if (response.status ?? false) {
        currentPage = nextPage;
        allVitals.addAll(response.data ?? []);
        pagination = response.pagination;
        emit(VitalsState.getVitalsSuccess(allVitals, pagination));
        return currentPage >= (pagination!.lastPage ?? 1);
      }
      return true; // Stop fetching on failure
    } catch (_) {
      return true; // Stop fetching on error
    }
  }

  Future<void> getLatestVitals() async {
    emit(const VitalsState.getLatestVitalsLoading());
    try {
      final response = await _repo.getLatestVitals();
      if ((response.status ?? false) && response.data != null) {
        emit(VitalsState.getLatestVitalsSuccess(response.data!));
      } else {
        emit(
          VitalsState.getLatestVitalsError(
            response.message ?? "Failed to fetch latest vitals",
          ),
        );
      }
    } catch (e) {
      emit(VitalsState.getLatestVitalsError(e.toString()));
    }
  }

  Future<void> getVitalDetails(int id) async {
    emit(const VitalsState.getVitalDetailsLoading());
    try {
      final response = await _repo.getPatientVitalDetails(id);
      if ((response.status ?? false) && response.data != null) {
        emit(VitalsState.getVitalDetailsSuccess(response.data!));
      } else {
        emit(
          VitalsState.getVitalDetailsError(
            response.message ?? "Failed to fetch vital details",
          ),
        );
      }
    } catch (e) {
      emit(VitalsState.getVitalDetailsError(e.toString()));
    }
  }

  Future<void> addVital({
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
    emit(const VitalsState.addVitalLoading());
    try {
      final response = await _repo.addPatientVitals(
        tempC: tempC,
        bpSystolic: bpSystolic,
        bpDiastolic: bpDiastolic,
        heartRate: heartRate,
        spo2: spo2,
        weightKg: weightKg,
        glucoseMgdl: glucoseMgdl,
        painScore: painScore,
        clinicalNotes: clinicalNotes,
      );
      if ((response.status ?? false) && response.data != null) {
        emit(VitalsState.addVitalSuccess(response.data!));
        await getVitals(); // Refresh the list
      } else {
        emit(
          VitalsState.addVitalError(
            response.message ?? "Failed to record vital signs",
          ),
        );
      }
    } catch (e) {
      emit(VitalsState.addVitalError(FailureFactory.fromException(e).message));
    }
  }

  Future<void> deleteVital(int id) async {
    emit(const VitalsState.deleteVitalLoading());
    try {
      final response = await _repo.deletePatientVital(id);
      if (response.status ?? false) {
        emit(
          VitalsState.deleteVitalSuccess(
            response.message ?? "Vital signs deleted successfully.",
          ),
        );
        await getVitals(); // Refresh the list
      } else {
        emit(
          VitalsState.deleteVitalError(
            response.message ?? "Failed to delete vital signs",
          ),
        );
      }
    } catch (e) {
      emit(VitalsState.deleteVitalError(e.toString()));
    }
  }
}
