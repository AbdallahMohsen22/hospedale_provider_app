import 'dart:convert';
import 'package:hospedale_provider_app/core/constants/cache_constants.dart';
import 'package:hospedale_provider_app/core/helpers/cache_helper.dart';
import 'package:hospedale_provider_app/core/shared/models/user_model.dart';

class UserCacheService {
  static Future<void> saveUser(UserModel user) async {
    await CacheHelper.setSecuredString(
      CacheConstants.userData,
      jsonEncode(user.toJson()),
    );
  }

  static Future<UserModel?> getUser() async {
    final userJson = await CacheHelper.getSecuredString(CacheConstants.userData);
    if (userJson != null && userJson.isNotEmpty) {
      try {
        return UserModel.fromJson(jsonDecode(userJson));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  static Future<void> deleteUser() async {
    await CacheHelper.removeSecuredData(CacheConstants.userData);
    await CacheHelper.removeSecuredData(CacheConstants.userAccessTokenKey);
    await CacheHelper.removeSecuredData(CacheConstants.userRole);
  }

  static Future<void> clearAll() async {
    await CacheHelper.clearAllSecuredData();
  }
}
