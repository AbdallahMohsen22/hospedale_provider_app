/// Defaults used when the backend auto-creates a patient on first social login.
class SocialLoginDefaults {
  SocialLoginDefaults._();

  static const String dateOfBirth = '1990-01-01';
  static const String gender = 'male';
}

class GoogleAuthCredentials {
  const GoogleAuthCredentials({
    required this.googleId,
    required this.name,
    required this.email,
    required this.idToken,
    required this.role,
    this.dateOfBirth = SocialLoginDefaults.dateOfBirth,
    this.gender = SocialLoginDefaults.gender,
  });

  final String googleId;
  final String name;
  final String email;
  final String idToken;
  // 'doctor' or 'nurse' - this app is provider-only, and the backend's
  // login/google endpoint auto-creates an account (defaulting to a
  // non-provider role) the first time an Google ID is seen, so the intended
  // role has to be supplied up front rather than assigned after the fact.
  final String role;
  final String dateOfBirth;
  final String gender;
}

class AppleAuthCredentials {
  const AppleAuthCredentials({
    required this.appleId,
    required this.name,
    required this.email,
    required this.idToken,
    required this.role,
    this.dateOfBirth = SocialLoginDefaults.dateOfBirth,
    this.gender = SocialLoginDefaults.gender,
  });

  final String appleId;
  final String name;
  final String email;
  final String idToken;
  // 'doctor' or 'nurse' - same reasoning as GoogleAuthCredentials.role.
  final String role;
  final String dateOfBirth;
  final String gender;
}
