import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/features/auth/change_password/data/models/change_password_request_model.dart';
import 'package:hospedale_provider_app/features/auth/change_password/data/repo/change_password_repo.dart';
import 'package:hospedale_provider_app/features/auth/change_password/logic/change_password_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit(this._repo) : super(const ChangePasswordState.initial());
  final ChangePasswordRepo _repo;

  Future<void> resetPassword(ChangePasswordRequestModel body) async {
    emit(const ChangePasswordState.loading());
    try {
      final response = await _repo.resetPassword(body);
      if (response.status ?? false) {
        emit(
          ChangePasswordState.success(
            message: response.message ?? 'Password reset successful.',
          ),
        );
      } else {
        emit(
          ChangePasswordState.error(
            message: response.message ?? 'Failed to reset password.',
          ),
        );
      }
    } catch (e) {
      emit(ChangePasswordState.error(message: _errorMessage(e)));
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
