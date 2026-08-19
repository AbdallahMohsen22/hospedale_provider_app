import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/auth/register/data/models/register_response_model.dart';

part 'register_state.freezed.dart';

@freezed
class RegisterState with _$RegisterState {
  const factory RegisterState.initial() = _Initial;
  const factory RegisterState.loading() = Loading;
  const factory RegisterState.success(
    RegisterResponseModel registerResponseModel,
  ) = Success;
  const factory RegisterState.error({required String message}) = Error;
}
