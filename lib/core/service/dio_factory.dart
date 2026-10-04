import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/constants/cache_constants.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/database/user_cache_service.dart';
import 'package:hospedale_provider_app/core/helpers/cache_helper.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

// Define a singleton class for DioFactory to manage Dio instances
class DioFactory {
  DioFactory._();

  static Dio? dio;
  static SecurityContext? securityContext;
  static bool _isRedirectingToLogin = false;
  // Separate guard so only ONE "Session expired" toast fires even when many
  // concurrent requests all return 401 at the same time.
  static bool _hasShownSessionToast = false;

  static Future<Dio> initializeDio() async {
    if (dio != null) return dio!;

    dio = Dio();

    if (!kIsWeb) {
      await loadSSLCertificate();
    }

    final token = await CacheHelper.getSecuredString(
      CacheConstants.userAccessTokenKey,
    );

    dio!.options = BaseOptions(
      baseUrl: ApiConstants.apiBaseUrl,
      headers: {
        "Content-Type": ApiConstants.applicationJson,
        "Accept": ApiConstants.applicationJson,
        "Accept-Language": await CacheHelper.getAppLang(),
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      },
      receiveTimeout: const Duration(milliseconds: ApiConstants.apiTimeOut),
      sendTimeout: const Duration(milliseconds: ApiConstants.apiTimeOut),
      connectTimeout: const Duration(milliseconds: ApiConstants.apiTimeOut),
    );

    // ..httpClientAdapter = Http2Adapter(
    //   ConnectionManager(
    //     idleTimeout: const Duration(seconds: 10),
    //     onClientCreate: (_, config) {
    //       config.onBadCertificate = (_) => false;
    //     },
    //   ),
    // );

    _addInterceptors();
    return dio!;
  }

  static void _addInterceptors() {
    dio!.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (_usesFormUrlEncodedAuth(options.path)) {
            options.contentType = 'application/x-www-form-urlencoded';
            options.headers['Content-Type'] =
                'application/x-www-form-urlencoded';
            options.headers.remove('Accept-Language');
          }

          final token = await CacheHelper.getSecuredString(
            CacheConstants.userAccessTokenKey,
          );
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
      ),
    );

    errorInterceptor();
    loggerInterceptor();
    cookieManagerInterceptor();
    dioSmartRetryInterceptor();
  }

  static void errorInterceptor() {
    dio!.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) async {
          debugPrint("Response status: ${error.response?.statusCode}");
          debugPrint("Response data: ${error.response?.data}");
          String? errorMessage;
          if (error.response?.data is Map<String, dynamic>) {
            final responseData = error.response!.data as Map<String, dynamic>;
            errorMessage = responseData['message'] as String?;
          }

          // Check if error is 401 or has Unauthenticated message. A 401
          // from an auth endpoint itself (wrong password, bad OTP, etc.)
          // means the submitted credentials were rejected - there was
          // never a session to expire, so it must not trigger the
          // "session expired" cleanup/redirect/toast below.
          final path = error.requestOptions.path;
          final isAuthEndpoint =
              path.contains(ApiConstants.loginApi) ||
              path.contains(ApiConstants.loginGoogleApi) ||
              path.contains(ApiConstants.loginAppleApi) ||
              path.contains(ApiConstants.registerApi);
          final isUnauthenticated =
              !isAuthEndpoint &&
              (error.response?.statusCode == 401 ||
                  errorMessage == "Unauthenticated" ||
                  errorMessage == "Unauthenticated.");

          if (isUnauthenticated && !_isRedirectingToLogin) {
            _isRedirectingToLogin = true;

            // Delete user cache and clear token headers
            await UserCacheService.deleteUser();
            clearTokenFromHeader();

            // Show the toast exactly once — guard with a separate flag so
            // parallel 401 responses (home screen firing many APIs at once)
            // don't stack multiple "Session expired" toasts.
            if (!_hasShownSessionToast) {
              //_hasShownSessionToast = true;
              AppHelper.showToast(
                "Session expired. Please login again.",
                isError: true,
              );
            }

            // Run context operations on next frame to be fully safe
            WidgetsBinding.instance.addPostFrameCallback((_) async {
              final context = navigatorKey.currentContext;
              if (context != null) {
                try {
                  context.read<UserCubit>().clearUser();
                } catch (e) {
                  debugPrint("Error clearing UserCubit state: $e");
                }
              }

              // Force navigation to Login View and wipe history stack
              navigatorKey.currentState?.pushNamedAndRemoveUntil(
                loginPageRoute,
                (route) => false,
              );

              // Reset both locks after 2 s so a fresh login can trigger them again
              Future.delayed(const Duration(seconds: 2), () {
                _isRedirectingToLogin = false;
                _hasShownSessionToast = false;
              });
            });
          }

          // Pass the original DioException through unchanged. Callers
          // (cubits) already run `ErrorHandler.handle(e)` themselves in
          // their catch blocks - wrapping it into a second, newly built
          // DioException here made `ErrorHandler.handle` (which logs on
          // construction) fire twice for the same failure, and lost the
          // original exception's `type` in the process.
          handler.next(error);
        },
      ),
    );
  }

  static void loggerInterceptor() {
    if (!kReleaseMode) {
      dio!.interceptors.add(
        TalkerDioLogger(
          settings: const TalkerDioLoggerSettings(
            printResponseHeaders: true,
            printRequestHeaders: true,
          ),
        ),
      );
    }
  }

  static void cookieManagerInterceptor() {
    dio!.interceptors.add(CookieManager(CookieJar()));
  }

  static void dioSmartRetryInterceptor() {
    dio!.interceptors.add(
      RetryInterceptor(
        dio: dio!,
        logPrint: print,
        retryDelays: const [
          Duration(seconds: 15),
          Duration(seconds: 30),
          Duration(seconds: 45),
        ],
        // Never retry:
        //  • 401 Unauthorized — the token is invalid/expired; retrying will
        //    only produce more 401s and flood the user with toasts.
        //  • Auth-related endpoints — Apple/Google/login failures are not
        //    transient network errors; they should surface immediately.
        retryEvaluator: (error, attempt) {
          final statusCode = error.response?.statusCode;
          if (statusCode == 401) return false;

          // 413 Payload Too Large is never transient - the same oversized
          // body will be rejected identically on every retry, so retrying
          // only delays the error toast by up to 90s for nothing.
          if (statusCode == 413) return false;

          // 404 Not Found is never transient either - the resource either
          // exists or it doesn't, so retrying just delays surfacing
          // "not found" to the user by up to 90s.
          if (statusCode == 404) return false;

          // 403 Forbidden is a deterministic permission/business-rule
          // denial (e.g. "this consultation isn't joinable until its
          // waiting room opens") - the same request will be rejected
          // identically on every retry until the underlying condition
          // changes, which won't happen within a 90s retry window, so
          // retrying only delays surfacing the real explanation.
          if (statusCode == 403) return false;

          final path = error.requestOptions.path;
          final isAuthPath =
              path.contains(ApiConstants.loginAppleApi) ||
              path.contains(ApiConstants.loginGoogleApi) ||
              path.contains(ApiConstants.loginApi) ||
              path.contains(ApiConstants.registerApi);
          if (isAuthPath) return false;

          // For all other errors (network timeouts, 5xx, etc.) allow retry.
          return true;
        },
      ),
    );
  }

  static Future<void> loadSSLCertificate() async {
    try {
      final certificateData = await rootBundle.load(
        "assets/certificates/crt.pem",
      );
      final context = SecurityContext()
        ..setTrustedCertificatesBytes(certificateData.buffer.asUint8List());
      securityContext = context;
    } catch (error) {
      debugPrint("Failed to load SSL certificate: $error");
    }
  }

  static Future<void> setTokenIntoHeaderAfterLogin(String token) async {
    // Save token to secure storage
    await CacheHelper.setSecuredString(
      CacheConstants.userAccessTokenKey,
      token,
    );

    // Update Dio headers
    if (dio != null) {
      dio!.options.headers = {
        ...dio!.options.headers,
        'Authorization': 'Bearer $token',
      };
    }
  }

  /// Only the Google/Apple social-login calls actually need
  /// `x-www-form-urlencoded` (they're declared with `@FormUrlEncoded()` in
  /// `ApiClient`). The plain phone/password login sends a JSON `@Body()`,
  /// so it's deliberately excluded here - forcing it to form-urlencoded
  /// doesn't match what the endpoint expects.
  static bool _usesFormUrlEncodedAuth(String path) {
    return path.contains(ApiConstants.loginGoogleApi) ||
        path.contains(ApiConstants.loginAppleApi);
  }

  static void clearTokenFromHeader() {
    // Remove Authorization header from Dio
    if (dio != null) {
      dio!.options.headers.remove('Authorization');
    }
  }
}
