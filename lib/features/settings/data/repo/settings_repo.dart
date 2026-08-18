import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SettingsRepo {
  SettingsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<BaseResponseModel> deleteAccount() async {
    return _apiClient.deleteAccount();
  }

  Future<BaseResponseModel> logout() async {
    return _apiClient.logout();
  }
}
