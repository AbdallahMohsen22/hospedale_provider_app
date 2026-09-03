import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/helpers/auth_session_helper.dart';
import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/core/service/fcm_service.dart';
import 'package:hospedale_provider_app/core/service/social_auth_service.dart';
import 'package:hospedale_provider_app/features/auth/login/data/models/login_request_body.dart';
import 'package:hospedale_provider_app/features/auth/login/data/models/login_response_model.dart';
import 'package:hospedale_provider_app/features/auth/login/data/repo/login_repo.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginRepo, this._socialAuthService)
    : super(const LoginState.initial());
  final LoginRepo _loginRepo;
  final SocialAuthService _socialAuthService;

  Future<void> login({
    required String password,
    String? email,
    String? phone,
  }) async {
    emit(const LoginState.loading());
    try {
      final fcmToken = await FcmService.getDeviceToken();
      final response = await _loginRepo.login(
        LoginRequestBody(
          email: email,
          phone: phone,
          password: password,
          fcmToken: fcmToken,
        ),
      );

      await _handleLoginResponse(response, fcmToken: fcmToken);
    } catch (e) {
      emit(LoginState.error(message: _errorMessage(e)));
    }
  }

  Future<void> loginWithGoogle({required String role}) async {
    emit(const LoginState.loading());
    try {
      final credentials = await _socialAuthService.signInWithGoogle(
        role: role,
      );
      final fcmToken = await FcmService.getDeviceToken();
      final response = await _loginRepo.loginWithGoogle(
        credentials: credentials,
        fcmToken: fcmToken,
      );
      await _handleLoginResponse(response, fcmToken: fcmToken);
    } on SocialAuthException catch (e) {
      if (e.isCancelled) {
        emit(const LoginState.initial());
        return;
      }
      emit(LoginState.error(message: e.message));
    } catch (e) {
      emit(LoginState.error(message: _errorMessage(e)));
    }
  }

  Future<void> loginWithApple({required String role}) async {
    emit(const LoginState.loading());
    try {
      final credentials = await _socialAuthService.signInWithApple(
        role: role,
      );
      final fcmToken = await FcmService.getDeviceToken();
      final response = await _loginRepo.loginWithApple(
        credentials: credentials,
        fcmToken: fcmToken,
      );
      await _handleLoginResponse(response, fcmToken: fcmToken);
    } on SocialAuthException catch (e) {
      if (e.isCancelled) {
        emit(const LoginState.initial());
        return;
      }
      emit(LoginState.error(message: e.message));
    } catch (e) {
      emit(LoginState.error(message: _errorMessage(e)));
    }
  }

  Future<void> _handleLoginResponse(
    LoginResponseModel response, {
    String? fcmToken,
  }) async {
    if (response.status && response.data != null) {
      await AuthSessionHelper.persistLoginSession(response);
      // Best-effort refresh - the login/register request already sent the
      // token once, this just re-syncs it now that the auth header is set.
      if (fcmToken != null) {
        try {
          await _loginRepo.updateFcmToken(fcmToken);
        } catch (_) {}
      }
      emit(LoginState.success(response));
    } else {
      emit(LoginState.error(message: response.message));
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
