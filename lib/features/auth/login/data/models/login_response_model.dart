import 'package:hospedale_provider_app/core/shared/models/user_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'login_response_model.g.dart';

@JsonSerializable()
class LoginResponseModel {

  LoginResponseModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);
  final bool status;
  final String message;
  final LoginData? data;
}

@JsonSerializable()
class LoginData {

  LoginData({
    this.user,
    this.token,
    this.role,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) =>
      _$LoginDataFromJson(json);
  final UserModel? user;
  final String? token;
  final String? role;
}
