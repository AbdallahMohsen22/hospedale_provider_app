import 'dart:ui';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/generated/l10n.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:universal_platform/universal_platform.dart';

class AppConfig extends ApplicationConfig {
  factory AppConfig.getInstance() {
    return _instance;
  }

  AppConfig._();

  static final AppConfig _instance = AppConfig._();

  @override
  Future<void> config() async {
    try {
      Bloc.observer = appCubitObserver;

      // Setup HydratedStorage
      HydratedBloc.storage = await HydratedStorage.build(
        storageDirectory: UniversalPlatform.isWeb
            ? HydratedStorageDirectory.web
            : HydratedStorageDirectory((await getTemporaryDirectory()).path),
      );

      // Initialize Hive
      await HiveFactory.create();

      // Initialize screen size utility
      await ScreenUtil.ensureScreenSize();

      // Configure dependencies
      await configureDependencies();

      // Set error widget builder
      ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
        FirebaseCrashlytics.instance.recordError(
          errorDetails.exception,
          errorDetails.stack,
          reason: 'UI build error',
        );

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            body: Center(
              child: Text(
                S.current.common_somethingWentWrong,
                textAlign: TextAlign.center,
                style: CustomTextStyle.kTextStyleF18,
              ),
            ),
          ),
        );
      };

      // Set Flutter error handling
      FlutterError.onError = (FlutterErrorDetails details) {
        logFlutterError(details);

        FirebaseCrashlytics.instance.recordError(
          details.exception,
          details.stack,
          fatal: true,
          reason: details.summary,
          information: ["Flutter Error"],
        );
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };

      // Firebase Messaging is initialized in FcmService at startup
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    } catch (e) {
      logE("Error during app configuration: $e");
      rethrow;
    }
  }
}
