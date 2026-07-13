/// Firebase / Google Cloud OAuth configuration for social sign-in.
///
/// 1. Firebase Console → Authentication → Sign-in method → enable Google & Apple.
/// 2. Add a **Web** OAuth 2.0 client and paste its client ID below (or pass
///    `--dart-define=GOOGLE_WEB_CLIENT_ID=...` when building).
/// 3. Android: add SHA-1/SHA-256 fingerprints in Firebase project settings.
/// 4. iOS: download updated `GoogleService-Info.plist` (with CLIENT_ID) and
///    enable Sign in with Apple in Xcode capabilities.
class SocialAuthConstants {
  SocialAuthConstants._();

  /// Web client ID from `google-services.json` (client_type 3) for backend id_token.
  /// Override at build time: `--dart-define=GOOGLE_WEB_CLIENT_ID=...`
  static const String googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue:
        '45322806373-7it9ole4ig5j6f6raiqvhsu6s36j8qnf.apps.googleusercontent.com',
  );
}
