import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/repo/doctor_patients_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/patient_profile_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class PatientProfileCubit extends Cubit<PatientProfileState> {

  PatientProfileCubit(this._doctorPatientsRepo) : super(const PatientProfileState.initial());
  final DoctorPatientsRepo _doctorPatientsRepo;

  Future<void> getPatientProfile(int id) async {
    emit(const PatientProfileState.loading());
    try {
      final response = await _doctorPatientsRepo.getDoctorPatientProfile(id);
      if ((response.status ?? false) && response.data != null) {
        emit(PatientProfileState.success(response.data!));
      } else {
        emit(PatientProfileState.error(message: response.message ?? "Failed to fetch patient profile"));
      }
    } catch (e) {
      emit(PatientProfileState.error(message: e.toString()));
    }
  }
}
