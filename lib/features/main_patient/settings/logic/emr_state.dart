import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/emr_response_model.dart';

part 'emr_state.freezed.dart';

@freezed
class EmrState with _$EmrState {
  const factory EmrState.initial() = _Initial;
  const factory EmrState.loading() = Loading;
  const factory EmrState.success(EmrResponseModel emrResponse) = Success;
  const factory EmrState.error({required String message}) = Error;
}
