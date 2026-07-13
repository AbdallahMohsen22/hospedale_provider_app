import 'dart:io';

/// Request model for updating the user's profile.
///
/// This is sent as `multipart/form-data` according to the backend contract:
/// - `user_id`
/// - `name`
/// - `email`
/// - `phone`
/// - `address` (optional)
/// - `password` (optional)
/// - `password_confirmation` (optional)
/// - `avatar` (file, handled separately in the repository)
class UpdateProfileRequestModel {
  UpdateProfileRequestModel({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    this.address,
    this.password,
    this.passwordConfirmation,
    this.avatar,
  });

  final int userId;
  final String name;
  final String email;
  final String phone;
  final String? address;
  final String? password;
  final String? passwordConfirmation;
  final File? avatar;

  /// Converts the request to a `Map<String, dynamic>` that can be used to
  /// construct `FormData` for a multipart request.
  ///
  /// The `avatar` file is handled explicitly in `ProfileRepository` and is not
  /// included in this map.
  Map<String, dynamic> toFormData() {
    final data = <String, dynamic>{
      'user_id': userId.toString(),
      'name': name,
      'email': email,
      'phone': phone,
    };

    if (address != null && address!.isNotEmpty) {
      data['address'] = address;
    }
    if (password != null && password!.isNotEmpty) {
      data['password'] = password;
    }
    if (passwordConfirmation != null && passwordConfirmation!.isNotEmpty) {
      data['password_confirmation'] = passwordConfirmation;
    }

    return data;
  }
}


