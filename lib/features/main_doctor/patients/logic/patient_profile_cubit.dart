import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/repo/doctor_patients_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/patient_profile_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class PatientProfileCubit extends Cubit<PatientProfileState> {
  PatientProfileCubit(this._doctorPatientsRepo)
    : super(const PatientProfileState.initial());
  final DoctorPatientsRepo _doctorPatientsRepo;

  Future<void> getPatientProfile(int id) async {
    emit(const PatientProfileState.loading());
    try {
      final response = await _doctorPatientsRepo.getDoctorPatientProfile(id);
      if ((response.status ?? false) && response.data != null) {
        // Extended EMR sections are best-effort - a single endpoint being
        // unavailable for this patient shouldn't block the whole profile.
        final results = await Future.wait([
          _doctorPatientsRepo
              .getPatientConditions(id)
              .catchError(
                (_) => <Map<String, dynamic>>[],
              ),
          _doctorPatientsRepo
              .getPatientMedications(id)
              .catchError(
                (_) => <Map<String, dynamic>>[],
              ),
          _doctorPatientsRepo
              .getPatientEmergencyContact(id)
              .catchError(
                (_) => null,
              ),
          _doctorPatientsRepo
              .getPatientConsents(id)
              .catchError(
                (_) => <Map<String, dynamic>>[],
              ),
        ]);
        emit(
          PatientProfileState.success(
            response.data!,
            PatientProfileExtras(
              conditions: results[0]! as List<Map<String, dynamic>>,
              medications: results[1]! as List<Map<String, dynamic>>,
              emergencyContact: results[2] as Map<String, dynamic>?,
              consents: results[3]! as List<Map<String, dynamic>>,
            ),
          ),
        );
      } else {
        emit(
          PatientProfileState.error(
            message: response.message ?? "Failed to fetch patient profile",
          ),
        );
      }
    } catch (e) {
      emit(PatientProfileState.error(message: e.toString()));
    }
  }
}
