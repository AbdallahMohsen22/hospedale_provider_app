import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/auth/forget_password/data/models/forget_password_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ForgetPasswordRepo {
  ForgetPasswordRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<ForgetPasswordResponseModel> forgotPassword(String email) async {
    final json = await _apiClient.forgotPassword(email);
    return ForgetPasswordResponseModel.fromJson(json);
  }
}
