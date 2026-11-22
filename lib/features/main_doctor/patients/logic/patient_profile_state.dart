import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';

part 'patient_profile_state.freezed.dart';

/// Extended EMR data (chronic conditions, current medications, emergency
/// contact, consents) loaded alongside the base profile. Kept as a plain
/// bag rather than separate cubit states since these all render together
/// on one screen and load in parallel.
class PatientProfileExtras {
  const PatientProfileExtras({
    this.conditions = const [],
    this.medications = const [],
    this.emergencyContact,
    this.consents = const [],
    this.packages = const [],
    this.reports = const [],
    this.vitals = const [],
  });

  final List<Map<String, dynamic>> conditions;
  final List<Map<String, dynamic>> medications;
  final Map<String, dynamic>? emergencyContact;
  final List<Map<String, dynamic>> consents;
  final List<Map<String, dynamic>> packages;
  final List<Map<String, dynamic>> reports;
  final List<Map<String, dynamic>> vitals;
}

@freezed
class PatientProfileState with _$PatientProfileState {
  const factory PatientProfileState.initial() = _Initial;
  const factory PatientProfileState.loading() = _Loading;
  const factory PatientProfileState.success(
    DoctorPatientProfileData profile,
    PatientProfileExtras extras,
  ) = _Success;
  const factory PatientProfileState.error({required String message}) = _Error;
}
