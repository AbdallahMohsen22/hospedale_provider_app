import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/booking_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/vitals_response_model.dart';

part 'vitals_state.freezed.dart';

@freezed
class VitalsState with _$VitalsState {
  const factory VitalsState.initial() = _Initial;
  
  // Get Vitals List
  const factory VitalsState.getVitalsLoading() = _GetVitalsLoading;
  const factory VitalsState.getVitalsSuccess(List<VitalSignModel> vitals, PaginationModel? pagination) = _GetVitalsSuccess;
  const factory VitalsState.getVitalsError(String message) = _GetVitalsError;

  // Get Latest Vitals
  const factory VitalsState.getLatestVitalsLoading() = _GetLatestVitalsLoading;
  const factory VitalsState.getLatestVitalsSuccess(VitalSignModel vital) = _GetLatestVitalsSuccess;
  const factory VitalsState.getLatestVitalsError(String message) = _GetLatestVitalsError;

  // Get Vital Details
  const factory VitalsState.getVitalDetailsLoading() = _GetVitalDetailsLoading;
  const factory VitalsState.getVitalDetailsSuccess(VitalSignModel vital) = _GetVitalDetailsSuccess;
  const factory VitalsState.getVitalDetailsError(String message) = _GetVitalDetailsError;

  // Add Vital
  const factory VitalsState.addVitalLoading() = _AddVitalLoading;
  const factory VitalsState.addVitalSuccess(VitalSignModel vital) = _AddVitalSuccess;
  const factory VitalsState.addVitalError(String message) = _AddVitalError;

  // Delete Vital
  const factory VitalsState.deleteVitalLoading() = _DeleteVitalLoading;
  const factory VitalsState.deleteVitalSuccess(String message) = _DeleteVitalSuccess;
  const factory VitalsState.deleteVitalError(String message) = _DeleteVitalError;
}
