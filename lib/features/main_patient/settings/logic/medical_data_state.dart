import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/medical_data_response_model.dart';

part 'medical_data_state.freezed.dart';

@freezed
class MedicalDataState with _$MedicalDataState {
  const factory MedicalDataState.initial() = _Initial;
  const factory MedicalDataState.loading() = Loading;
  const factory MedicalDataState.success(MedicalDataResponseModel medicalDataResponse) = Success;
  const factory MedicalDataState.error({required String message}) = Error;
}
