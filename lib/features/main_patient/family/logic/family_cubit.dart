import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/add_family_member_request_body.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/repo/family_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class FamilyCubit extends Cubit<FamilyState> {

  FamilyCubit(this._familyRepo) : super(const FamilyState.initial());
  final FamilyRepo _familyRepo;

  Future<void> getFamilyMembers() async {
    emit(const FamilyState.getMembersLoading());
    try {
      final response = await _familyRepo.getFamilyMembers();
      if (response.status ?? false) {
        emit(FamilyState.getMembersSuccess(response.data ?? []));
      } else {
        emit(FamilyState.getMembersError(response.message ?? "Error fetching members"));
      }
    } catch (e) {
      emit(FamilyState.getMembersError(e.toString()));
    }
  }

  Future<void> addFamilyMember(AddFamilyMemberRequestBody body) async {
    emit(const FamilyState.addMemberLoading());
    try {
      final response = await _familyRepo.addFamilyMember(body);
      if (response.status ?? false) {
        emit(FamilyState.addMemberSuccess(response));
      } else {
        emit(FamilyState.addMemberError(response.message ?? "Error adding member"));
      }
    } catch (e) {
      emit(FamilyState.addMemberError(e.toString()));
    }
  }

  Future<void> updateFamilyMember(int id, AddFamilyMemberRequestBody body) async {
    emit(const FamilyState.updateMemberLoading());
    try {
      final response = await _familyRepo.updateFamilyMember(id, body);
      if (response.status ?? false) {
        emit(FamilyState.updateMemberSuccess(response));
      } else {
        emit(FamilyState.updateMemberError(response.message ?? "Error updating member"));
      }
    } catch (e) {
      emit(FamilyState.updateMemberError(e.toString()));
    }
  }

  Future<void> deleteFamilyMember(int id) async {
    emit(const FamilyState.deleteMemberLoading());
    try {
      final response = await _familyRepo.deleteFamilyMember(id);
      if (response.status ?? false) {
        emit(const FamilyState.deleteMemberSuccess());
      } else {
        emit(FamilyState.deleteMemberError(response.message ?? "Error deleting member"));
      }
    } catch (e) {
      emit(FamilyState.deleteMemberError(e.toString()));
    }
  }
}
