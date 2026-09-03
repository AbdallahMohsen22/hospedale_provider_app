import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
import 'package:hospedale_provider_app/features/auth/login/data/models/google_auth_credentials.dart';
import 'package:hospedale_provider_app/features/auth/login/data/models/login_request_body.dart';
import 'package:hospedale_provider_app/features/auth/login/data/models/login_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LoginRepo {
  LoginRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<LoginResponseModel> login(LoginRequestBody loginRequestBody) async {
    return _apiClient.login(loginRequestBody.toJson());
  }

  Future<LoginResponseModel> loginWithGoogle({
    required GoogleAuthCredentials credentials,
    String? fcmToken,
  }) async {
    return _apiClient.loginWithGoogle(
      credentials.googleId,
      credentials.name,
      credentials.email,
      credentials.idToken,
      credentials.dateOfBirth,
      credentials.gender,
      credentials.role,
      fcmToken,
    );
  }

  Future<LoginResponseModel> loginWithApple({
    required AppleAuthCredentials credentials,
    String? fcmToken,
  }) async {
    return _apiClient.loginWithApple(
      credentials.appleId,
      credentials.name,
      credentials.email,
      credentials.idToken,
      credentials.dateOfBirth,
      credentials.gender,
      credentials.role,
      fcmToken,
    );
  }

  Future<BaseResponseModel> updateFcmToken(String fcmToken) async {
    return _apiClient.updateFcmToken(fcmToken);
  }
}
