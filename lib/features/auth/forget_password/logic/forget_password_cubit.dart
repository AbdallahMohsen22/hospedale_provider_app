import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/features/auth/forget_password/data/repo/forget_password_repo.dart';
import 'package:hospedale_provider_app/features/auth/forget_password/logic/forget_password_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit(this._repo) : super(const ForgetPasswordState.initial());
  final ForgetPasswordRepo _repo;

  Future<void> sendResetOtp(String email) async {
    emit(const ForgetPasswordState.loading());
    try {
      final response = await _repo.forgotPassword(email);
      if (response.status && response.otp != null) {
        emit(
          ForgetPasswordState.success(
            email: email,
            otp: response.otp!,
            message: response.message,
          ),
        );
      } else {
        emit(ForgetPasswordState.error(message: response.message));
      }
    } catch (e) {
      emit(ForgetPasswordState.error(message: _errorMessage(e)));
    }
  }

  String _errorMessage(Object error) {
    try {
      return ErrorHandler.handle(error).failure.message;
    } catch (_) {
      return error.toString();
    }
  }
}
