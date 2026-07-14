import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/core/utils/result.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/data/repos/allergies_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/logic/allergies_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AllergiesCubit extends Cubit<AllergiesState> {

  AllergiesCubit(this._allergiesRepo) : super(const AllergiesState.initial());
  final AllergiesRepo _allergiesRepo;

  Future<void> getAllAllergies() async {
    emit(const AllergiesState.getAllAllergiesLoading());
    final result = await _allergiesRepo.getAllAllergies();
    switch (result) {
      case Ok():
        emit(AllergiesState.getAllAllergiesSuccess(result.value.data ?? []));
      case Error():
        emit(AllergiesState.getAllAllergiesError(
            (result.error as ErrorHandler).failure.message));
    }
  }

  Future<void> getPatientAllergies() async {
    emit(const AllergiesState.getPatientAllergiesLoading());
    final result = await _allergiesRepo.getPatientAllergies();
    switch (result) {
      case Ok():
        emit(AllergiesState.getPatientAllergiesSuccess(result.value.data ?? []));
      case Error():
        emit(AllergiesState.getPatientAllergiesError(
            (result.error as ErrorHandler).failure.message));
    }
  }

  Future<void> addPatientAllergy({
    required int allergyId,
    required String severity,
    required String reaction,
  }) async {
    emit(const AllergiesState.addAllergyLoading());
    final result = await _allergiesRepo.addPatientAllergy(
      allergyId: allergyId,
      severity: severity,
      reaction: reaction,
    );
    switch (result) {
      case Ok():
        emit(AllergiesState.addAllergySuccess(
            result.value.message ?? "Allergy added successfully"));
      case Error():
        emit(AllergiesState.addAllergyError(
            (result.error as ErrorHandler).failure.message));
    }
  }

  Future<void> deletePatientAllergy(int id) async {
    emit(const AllergiesState.deleteAllergyLoading());
    final result = await _allergiesRepo.deletePatientAllergy(id);
    switch (result) {
      case Ok():
        emit(AllergiesState.deleteAllergySuccess(
            result.value.message ?? "Allergy deleted successfully"));
      case Error():
        emit(AllergiesState.deleteAllergyError(
            (result.error as ErrorHandler).failure.message));
    }
  }
}
