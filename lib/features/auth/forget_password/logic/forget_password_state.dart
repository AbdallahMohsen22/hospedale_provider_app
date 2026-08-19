import 'package:freezed_annotation/freezed_annotation.dart';

part 'forget_password_state.freezed.dart';

@freezed
class ForgetPasswordState with _$ForgetPasswordState {
  const factory ForgetPasswordState.initial() = _Initial;
  const factory ForgetPasswordState.loading() = _Loading;
  const factory ForgetPasswordState.success({
    required String email,
    required String otp,
    required String message,
  }) = _Success;
  const factory ForgetPasswordState.error({required String message}) = _Error;
}
