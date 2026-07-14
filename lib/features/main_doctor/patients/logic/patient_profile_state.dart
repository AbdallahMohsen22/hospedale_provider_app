import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';

part 'patient_profile_state.freezed.dart';

@freezed
class PatientProfileState with _$PatientProfileState {
  const factory PatientProfileState.initial() = _Initial;
  const factory PatientProfileState.loading() = _Loading;
  const factory PatientProfileState.success(DoctorPatientProfileData profile) = _Success;
  const factory PatientProfileState.error({required String message}) = _Error;
}
