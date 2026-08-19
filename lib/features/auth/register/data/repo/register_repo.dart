import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
import 'package:hospedale_provider_app/features/auth/register/data/models/register_request_body.dart';
import 'package:hospedale_provider_app/features/auth/register/data/models/register_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class RegisterRepo {
  RegisterRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<RegisterResponseModel> register(
    RegisterRequestBody registerRequestBody,
  ) async {
    return _apiClient.register(registerRequestBody.toJson());
  }

  Future<BaseResponseModel> updateFcmToken(String fcmToken) async {
    return _apiClient.updateFcmToken(fcmToken);
  }
}
