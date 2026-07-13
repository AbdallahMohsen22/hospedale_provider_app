class ChangePasswordRequestModel {
  ChangePasswordRequestModel({
    required this.email,
    required this.password,
    required this.passwordConfirmation,
  });
  final String email;
  final String password;
  final String passwordConfirmation;

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
  }
}
