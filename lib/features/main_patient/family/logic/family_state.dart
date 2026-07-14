import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/family_member_response_model.dart';

part 'family_state.freezed.dart';

@freezed
class FamilyState with _$FamilyState {
  const factory FamilyState.initial() = _Initial;
  
  const factory FamilyState.getMembersLoading() = _GetMembersLoading;
  const factory FamilyState.getMembersSuccess(List<FamilyMemberData> members) = _GetMembersSuccess;
  const factory FamilyState.getMembersError(String error) = _GetMembersError;

  const factory FamilyState.addMemberLoading() = _AddMemberLoading;
  const factory FamilyState.addMemberSuccess(AddFamilyMemberResponseModel response) = _AddMemberSuccess;
  const factory FamilyState.addMemberError(String error) = _AddMemberError;

  const factory FamilyState.updateMemberLoading() = _UpdateMemberLoading;
  const factory FamilyState.updateMemberSuccess(AddFamilyMemberResponseModel response) = _UpdateMemberSuccess;
  const factory FamilyState.updateMemberError(String error) = _UpdateMemberError;

  const factory FamilyState.deleteMemberLoading() = _DeleteMemberLoading;
  const factory FamilyState.deleteMemberSuccess() = _DeleteMemberSuccess;
  const factory FamilyState.deleteMemberError(String error) = _DeleteMemberError;
}
