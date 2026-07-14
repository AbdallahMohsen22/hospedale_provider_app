import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/data/models/allergy_model.dart';

part 'allergies_state.freezed.dart';

@freezed
class AllergiesState with _$AllergiesState {
  const factory AllergiesState.initial() = _Initial;
  
  const factory AllergiesState.getAllAllergiesLoading() = _GetAllAllergiesLoading;
  const factory AllergiesState.getAllAllergiesSuccess(List<AllergyModel> allergies) = _GetAllAllergiesSuccess;
  const factory AllergiesState.getAllAllergiesError(String message) = _GetAllAllergiesError;

  const factory AllergiesState.getPatientAllergiesLoading() = _GetPatientAllergiesLoading;
  const factory AllergiesState.getPatientAllergiesSuccess(List<AllergyModel> allergies) = _GetPatientAllergiesSuccess;
  const factory AllergiesState.getPatientAllergiesError(String message) = _GetPatientAllergiesError;

  const factory AllergiesState.addAllergyLoading() = _AddAllergyLoading;
  const factory AllergiesState.addAllergySuccess(String message) = _AddAllergySuccess;
  const factory AllergiesState.addAllergyError(String message) = _AddAllergyError;

  const factory AllergiesState.deleteAllergyLoading() = _DeleteAllergyLoading;
  const factory AllergiesState.deleteAllergySuccess(String message) = _DeleteAllergySuccess;
  const factory AllergiesState.deleteAllergyError(String message) = _DeleteAllergyError;
}
