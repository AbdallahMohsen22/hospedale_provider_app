import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
import 'package:hospedale_provider_app/features/auth/change_password/data/models/change_password_request_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ChangePasswordRepo {
  ChangePasswordRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<BaseResponseModel> resetPassword(
    ChangePasswordRequestModel body,
  ) async {
    return _apiClient.resetPassword(
      body.email,
      body.otp,
      body.password,
      body.passwordConfirmation,
    );
  }
}
