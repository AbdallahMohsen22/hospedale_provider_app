import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_nurse/account/data/models/nurse_profile_model.dart';

part 'nurse_profile_state.freezed.dart';

@freezed
class NurseProfileState with _$NurseProfileState {
  const factory NurseProfileState.initial() = _Initial;

  const factory NurseProfileState.profileLoading() = _ProfileLoading;
  const factory NurseProfileState.profileSuccess(NurseProfileData profile) =
      _ProfileSuccess;
  const factory NurseProfileState.profileError(String message) = _ProfileError;

  const factory NurseProfileState.shiftLoading() = _ShiftLoading;
  const factory NurseProfileState.shiftSuccess(NurseShiftStatusData shift) =
      _ShiftSuccess;
  const factory NurseProfileState.shiftError(String message) = _ShiftError;

  const factory NurseProfileState.availabilityLoading() = _AvailabilityLoading;
  const factory NurseProfileState.availabilitySuccess(
    NurseAvailabilityData availability,
  ) = _AvailabilitySuccess;
  const factory NurseProfileState.availabilityError(String message) =
      _AvailabilityError;
}
