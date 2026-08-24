import 'package:country_code_picker/country_code_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/cubits/language_cubit/language_cubit.dart';
import 'package:hospedale_provider_app/cubits/language_cubit/language_state.dart';
import 'package:hospedale_provider_app/cubits/location_cubit/location_cubit.dart';
import 'package:hospedale_provider_app/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class MyApp extends StatefulWidget {
  const MyApp({required this.mainView, super.key});
  final Widget mainView;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // `context` here is MyApp's own BuildContext, which sits ABOVE the
      // MaterialApp/Directionality this widget builds below - a
      // context-based toast (context.defaultSnackBar) crashes with "No
      // Directionality widget found" because it's called before any
      // descendant with Directionality exists. AppHelper.showToast is the
      // context-free toastification call used everywhere else in this app
      // for exactly this reason.
      final title = message.notification?.title;
      final body = message.notification?.body ?? '';
      AppHelper.showToast(
        title != null && title.isNotEmpty ? '$title\n$body' : body,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final isTablet =
        MediaQueryData.fromView(
          WidgetsBinding.instance.platformDispatcher.views.first,
        ).size.shortestSide >=
        600;

      return ScreenUtilInit(
        designSize: isTablet
            ? const Size(768, 1024)
            : Size(
                Dimensions.designDeviceWidth,
                Dimensions.designDeviceHeight,
              ),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (ctx, child) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => di<LocationCubit>()..getLocation()),
              BlocProvider(create: (_) => di<LanguageCubit>()),
              BlocProvider(create: (_) => di<UserCubit>()),
              BlocProvider(create: (_) => di<ThemeCubit>()),
            ],
            child: BlocBuilder<LanguageCubit, LanguageState>(
              builder: (context, langState) {
                return BlocBuilder<ThemeCubit, ThemeMode>(
                  builder: (context, themeMode) {
                    return ToastificationWrapper(
                      child: MaterialApp(
                        navigatorKey: navigatorKey,
                        debugShowCheckedModeBanner: false,
                        theme: AppTheme.lightTheme,
                        darkTheme: AppTheme.darkTheme,
                        themeMode: themeMode,
                        locale: langState.locale,
                        localizationsDelegates: const [
                          S.delegate,
                          CountryLocalizations.delegate,
                          GlobalMaterialLocalizations.delegate,
                          GlobalWidgetsLocalizations.delegate,
                          GlobalCupertinoLocalizations.delegate,
                        ],
                        supportedLocales: S.delegate.supportedLocales,
                        title: UiConstants.appName,
                        onGenerateRoute: AppRouters.routeGenerator,
                        navigatorObservers: [RouteLogger()],
                        home: child,
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
        child: widget.mainView,
    );
  }
}
