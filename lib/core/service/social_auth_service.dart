import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hospedale_provider_app/core/constants/social_auth_constants.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/auth/login/data/models/google_auth_credentials.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class SocialAuthException implements Exception {
  SocialAuthException(this.message, {this.isCancelled = false});
  final String message;
  final bool isCancelled;

  @override
  String toString() => message;
}

@lazySingleton
class SocialAuthService {
  GoogleSignIn _googleSignIn() {
    final webClientId = SocialAuthConstants.googleWebClientId.trim();
    return GoogleSignIn(
      scopes: const ['email', 'profile'],
      serverClientId: webClientId.isEmpty ? null : webClientId,
    );
  }

  Future<GoogleAuthCredentials> signInWithGoogle({required String role}) async {
    try {
      final googleSignIn = _googleSignIn();
      await googleSignIn.signOut();

      final account = await googleSignIn.signIn();
      if (account == null) {
        throw SocialAuthException(
          'Google sign-in was cancelled.',
          isCancelled: true,
        );
      }

      final auth = await account.authentication;
      final idToken = auth.idToken;
      if (idToken == null || idToken.isEmpty) {
        throw SocialAuthException(
          'Could not obtain a Google ID token. Configure GOOGLE_WEB_CLIENT_ID '
          'in Firebase (Web OAuth client).',
        );
      }

      if (kDebugMode) {
        logI('Google id_token (full):\n$idToken');
        final claims = _decodeJwtPayload(idToken);
        if (claims != null) {
          logI('Google id_token claims: ${jsonEncode(claims)}');
        }
      }

      final jwtClaims = _decodeJwtPayload(idToken);
      final googleId = account.id.trim().isNotEmpty
          ? account.id
          : (jwtClaims?['sub'] as String? ?? '');
      final email =
          (account.email.isNotEmpty
                  ? account.email
                  : (jwtClaims?['email'] as String? ?? ''))
              .trim();
      final name = (account.displayName ?? jwtClaims?['name'] as String? ?? '')
          .trim();

      if (googleId.isEmpty || email.isEmpty || name.isEmpty) {
        throw SocialAuthException(
          'Google account is missing required profile information.',
        );
      }

      return GoogleAuthCredentials(
        googleId: googleId,
        name: name,
        email: email,
        idToken: idToken,
        role: role,
      );
    } on SocialAuthException {
      rethrow;
    } on Object catch (e, st) {
      debugPrint('Google sign-in error: $e\n$st');
      throw SocialAuthException('Google sign-in failed. Please try again.');
    }
  }

  // ── Apple Sign-In ─────────────────────────────────────────────────────────

  // SharedPreferences keys used to persist Apple user info across sign-ins.
  // Apple only returns givenName / familyName / email on the very FIRST
  // authorization. All subsequent sign-ins return null for those fields.
  static const _kAppleNameKey = 'apple_cached_name';
  static const _kAppleEmailKey = 'apple_cached_email';

  /// Persist [name] and [email] so they can be reused on future sign-ins.
  Future<void> _cacheAppleUserInfo(String name, String email) async {
    final prefs = await SharedPreferences.getInstance();
    if (name.isNotEmpty) await prefs.setString(_kAppleNameKey, name);
    if (email.isNotEmpty) await prefs.setString(_kAppleEmailKey, email);
  }

  /// Return the previously-cached [name, email] pair, or empty strings.
  Future<(String, String)> _loadCachedAppleUserInfo() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      prefs.getString(_kAppleNameKey) ?? '',
      prefs.getString(_kAppleEmailKey) ?? '',
    );
  }

  Future<AppleAuthCredentials> signInWithApple({required String role}) async {
    if (!Platform.isIOS && !Platform.isMacOS) {
      final isAvailable = await SignInWithApple.isAvailable();
      if (!isAvailable) {
        throw SocialAuthException(
          'Sign in with Apple is not available on this device.',
        );
      }
    }

    try {
      final rawNonce = _generateNonce();
      final nonce = _sha256ofString(rawNonce);

      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: nonce,
      );

      final identityToken = credential.identityToken;
      if (identityToken == null || identityToken.isEmpty) {
        throw SocialAuthException(
          'Could not obtain Apple identity token.',
        );
      }

      final jwtClaims = _decodeJwtPayload(identityToken);
      final appleId =
          (credential.userIdentifier ?? jwtClaims?['sub'] as String?)?.trim() ??
          '';

      if (appleId.isEmpty) {
        throw SocialAuthException(
          'Apple account is missing required identifier.',
        );
      }

      // ── Resolve name ───────────────────────────────────────────────────────
      // Apple only returns givenName/familyName on the first sign-in.
      // Load any previously cached values and fall back to them when the
      // fresh credential fields are null.
      final (cachedName, cachedEmail) = await _loadCachedAppleUserInfo();

      final givenName = credential.givenName ?? '';
      final familyName = credential.familyName ?? '';
      final freshName = '$givenName $familyName'.trim();

      // Prefer: fresh name → cached name → email-prefix fallback
      var name = freshName.isNotEmpty
          ? freshName
          : cachedName.isNotEmpty
          ? cachedName
          : '';

      // ── Resolve email ──────────────────────────────────────────────────────
      var email =
          (credential.email?.trim().isNotEmpty ?? false
              ? credential.email!
              : null) ??
          (jwtClaims?['email'] as String?)?.trim() ??
          cachedEmail;

      // Last-resort email fallback (Apple private relay pattern)
      if (email.isEmpty) {
        email = '$appleId@privaterelay.appleid.com';
      }

      // Last-resort name fallback: derive from email local-part
      if (name.isEmpty) {
        name = email.split('@').first;
      }

      // Persist resolved values for future sign-ins
      await _cacheAppleUserInfo(name, email);

      return AppleAuthCredentials(
        appleId: appleId,
        name: name,
        email: email,
        idToken: identityToken,
        role: role,
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) {
        throw SocialAuthException(
          'Apple sign-in was cancelled.',
          isCancelled: true,
        );
      }
      throw SocialAuthException(
        e.message.isNotEmpty
            ? e.message
            : 'Apple sign-in failed. Please try again.',
      );
    } on SocialAuthException {
      rethrow;
    } on Object catch (e, st) {
      debugPrint('Apple sign-in error: $e\n$st');
      throw SocialAuthException('Apple sign-in failed. Please try again.');
    }
  }

  Map<String, dynamic>? _decodeJwtPayload(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;
      final normalized = base64Url.normalize(parts[1]);
      final decoded = utf8.decode(base64Url.decode(normalized));
      return jsonDecode(decoded) as Map<String, dynamic>;
    } on Object catch (_) {
      return null;
    }
  }

  String _generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }

  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }
}
