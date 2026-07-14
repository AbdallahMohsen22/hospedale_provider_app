import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/data/models/doctor_profile_response_model.dart';

part 'doctor_profile_state.freezed.dart';

@freezed
class DoctorProfileState with _$DoctorProfileState {
  const factory DoctorProfileState.initial() = _Initial;
  const factory DoctorProfileState.loading() = _Loading;
  const factory DoctorProfileState.success(DoctorProfileData profile) = _Success;
  const factory DoctorProfileState.error({required String message}) = _Error;
}
