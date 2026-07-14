import 'package:hospedale_provider_app/core/shared/models/user_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'register_response_model.g.dart';

@JsonSerializable()
class RegisterResponseModel {

  RegisterResponseModel({
    required this.status,
    required this.message,
    this.data,
    this.errors,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseModelFromJson(json);
  final bool status;
  final String message;
  final RegisterData? data;
  final Map<String, List<String>>? errors;
}

@JsonSerializable()
class RegisterData {

  RegisterData({
    this.user,
    this.token,
    this.role,
  });

  factory RegisterData.fromJson(Map<String, dynamic> json) =>
      _$RegisterDataFromJson(json);
  final UserModel? user;
  final String? token;
  final String? role;
}
