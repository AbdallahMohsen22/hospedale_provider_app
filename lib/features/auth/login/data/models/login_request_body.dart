import 'package:json_annotation/json_annotation.dart';

part 'login_request_body.g.dart';

@JsonSerializable()
class LoginRequestBody {
  LoginRequestBody({
    required this.password,
    this.email,
    this.phone,
    this.fcmToken,
  });
  @JsonKey(includeIfNull: false)
  final String? email;
  @JsonKey(includeIfNull: false)
  final String? phone;
  final String password;
  @JsonKey(name: 'fcm_token', includeIfNull: false)
  final String? fcmToken;

  Map<String, dynamic> toJson() => _$LoginRequestBodyToJson(this);
}
