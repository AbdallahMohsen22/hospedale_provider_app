import 'dart:convert';

import 'package:hospedale_provider_app/core/constants/cache_constants.dart';
import 'package:hospedale_provider_app/core/helpers/cache_helper.dart';
import 'package:hospedale_provider_app/core/service/dio_factory.dart';
import 'package:hospedale_provider_app/features/auth/login/data/models/login_response_model.dart';

class AuthSessionHelper {
  AuthSessionHelper._();

  static Future<void> persistLoginSession(LoginResponseModel response) async {
    final data = response.data;
    if (data == null) return;

    final token = data.token ?? '';
    await CacheHelper.setSecuredString(
      CacheConstants.userAccessTokenKey,
      token,
    );
    await CacheHelper.setSecuredString(
      CacheConstants.userRole,
      data.role ?? '',
    );

    if (data.user != null) {
      await CacheHelper.setSecuredString(
        CacheConstants.userData,
        jsonEncode(data.user!.toJson()),
      );
    }

    if (token.isNotEmpty) {
      await DioFactory.setTokenIntoHeaderAfterLogin(token);
    }
  }
}
