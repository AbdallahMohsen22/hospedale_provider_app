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
    required this.dateOfBirth,
    required this.gender,
    this.fcmToken,
    this.address,
    this.latitude,
    this.longitude,
    this.paymentMethod,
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
  @JsonKey(name: 'date_of_birth')
  final String dateOfBirth;
  final String gender;
  @JsonKey(name: 'fcm_token')
  final String? fcmToken;
  final String? address;
  final double? latitude;
  final double? longitude;
  @JsonKey(name: 'payment_method')
  final String? paymentMethod;

  factory RegisterRequestBody.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestBodyFromJson(json);

  /// Flat map for `application/x-www-form-urlencoded` (nested `location[...]` keys).
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'role': role,
      'id_number': idNumber,
      'date_of_birth': dateOfBirth,
      'gender': gender,
    };
    if (fcmToken != null && fcmToken!.isNotEmpty) {
      map['fcm_token'] = fcmToken;
    }
    if (address != null && address!.trim().isNotEmpty) {
      map['address'] = address!.trim();
    }
    if (latitude != null) {
      map['location[latitude]'] = latitude;
    }
    if (longitude != null) {
      map['location[longitude]'] = longitude;
    }
    if (paymentMethod != null && paymentMethod!.isNotEmpty) {
      map['payment_method'] = paymentMethod;
    }
    return map;
  }
}
