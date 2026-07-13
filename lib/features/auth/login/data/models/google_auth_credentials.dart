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
    this.dateOfBirth = SocialLoginDefaults.dateOfBirth,
    this.gender = SocialLoginDefaults.gender,
  });

  final String googleId;
  final String name;
  final String email;
  final String idToken;
  final String dateOfBirth;
  final String gender;
}

class AppleAuthCredentials {
  const AppleAuthCredentials({
    required this.appleId,
    required this.name,
    required this.email,
    required this.idToken,
    this.dateOfBirth = SocialLoginDefaults.dateOfBirth,
    this.gender = SocialLoginDefaults.gender,
  });

  final String appleId;
  final String name;
  final String email;
  final String idToken;
  final String dateOfBirth;
  final String gender;
}
