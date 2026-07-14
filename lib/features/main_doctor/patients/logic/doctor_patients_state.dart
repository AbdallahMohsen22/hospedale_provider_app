import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';

part 'doctor_patients_state.freezed.dart';

@freezed
class DoctorPatientsState with _$DoctorPatientsState {
  const factory DoctorPatientsState.initial() = _Initial;
  const factory DoctorPatientsState.loading() = _Loading;
  const factory DoctorPatientsState.success(List<DoctorPatientListItem> patients) = _Success;
  const factory DoctorPatientsState.error({required String message}) = _Error;
}
