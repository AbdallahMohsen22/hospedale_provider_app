import 'package:json_annotation/json_annotation.dart';

part 'register_request_body.g.dart';

@JsonSerializable(createToJson: false)
class RegisterRequestBody {
  RegisterRequestBody({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.passwordConfirmation,
    required this.role,
    required this.idNumber,
    this.fcmToken,
  });

  final String name;
  final String email;
  final String phone;
  final String password;
  @JsonKey(name: 'password_confirmation')
  final String passwordConfirmation;
  final String role;
  @JsonKey(name: 'id_number')
  final String idNumber;
  @JsonKey(name: 'fcm_token')
  final String? fcmToken;

  factory RegisterRequestBody.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestBodyFromJson(json);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'role': role,
      'id_number': idNumber,
    };
    if (fcmToken != null && fcmToken!.isNotEmpty) {
      map['fcm_token'] = fcmToken;
    }
    return map;
  }
}
