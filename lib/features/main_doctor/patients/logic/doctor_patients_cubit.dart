import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/repo/doctor_patients_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class DoctorPatientsCubit extends Cubit<DoctorPatientsState> {

  DoctorPatientsCubit(this._doctorPatientsRepo) : super(const DoctorPatientsState.initial());
  final DoctorPatientsRepo _doctorPatientsRepo;

  Future<void> getDoctorPatients() async {
    emit(const DoctorPatientsState.loading());
    try {
      final response = await _doctorPatientsRepo.getDoctorPatients();
      if ((response.status ?? false) && response.data != null) {
        emit(DoctorPatientsState.success(response.data!));
      } else {
        emit(DoctorPatientsState.error(message: response.message ?? "Failed to fetch patients"));
      }
    } catch (e) {
      emit(DoctorPatientsState.error(message: e.toString()));
    }
  }

  Future<void> searchPatients(String query) async {
    if (query.isEmpty) {
      getDoctorPatients();
      return;
    }
    emit(const DoctorPatientsState.loading());
    try {
      final response = await _doctorPatientsRepo.searchPatients(query);
      if ((response.status ?? false) && response.data != null) {
        emit(DoctorPatientsState.success(response.data!));
      } else {
        emit(DoctorPatientsState.error(message: response.message ?? "Failed to search patients"));
      }
    } catch (e) {
      emit(DoctorPatientsState.error(message: e.toString()));
    }
  }
}
