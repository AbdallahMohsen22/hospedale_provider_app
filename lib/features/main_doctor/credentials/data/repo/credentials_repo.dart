import 'dart:io';

import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/credentials/data/models/credential_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CredentialsRepo {
  CredentialsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<CredentialsData> getCredentials() async {
    final results = await Future.wait([
      _apiClient.getCredentials(),
      _apiClient.getCredentialsHistory(),
    ]);
    return CredentialsData.fromJson(results[0], results[1]);
  }

  Future<CredentialsData> uploadDocument(File file, String fileName) async {
    await _apiClient.addCredential('document', fileName, null, file);
    return getCredentials();
  }
}
