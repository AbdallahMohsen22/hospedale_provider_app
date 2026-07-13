import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/constants/cache_constants.dart';
import 'package:hospedale_provider_app/core/database/user_cache_service.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/extensions/date_extensions.dart';
import 'package:hospedale_provider_app/core/helpers/cache_helper.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/ui/views/login_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/doctor_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/logic/schedule_cubit.dart';
import 'package:hospedale_provider_app/features/nav_bar/nav_bar.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';


class AppHelper {
  static void showToast(
    String message, {
    bool isError = false,
  }) {
    toastification.show(
      title: Text(message),
      autoCloseDuration: const Duration(seconds: 4),
      type: isError ? ToastificationType.error : ToastificationType.success,
      style: ToastificationStyle.minimal,
      alignment: Alignment.topCenter,
      animationDuration: const Duration(milliseconds: 300),
      borderRadius: BorderRadius.circular(12),
      showProgressBar: true,
    );
  }
}

class AppRegExp {
  AppRegExp._();

  static RegExp emailRegExp = RegExp(
      r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
      r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
      r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
      r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
      r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
      r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
      r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])');
  
  static RegExp passRegExp =
      RegExp(r"(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\\$&*~]).{8,}");
  
  static RegExp phoneRegExp = RegExp(
      r"^(\+?\d{1,3}[-.\s]?)?(\(?\d{2,4}\)?)?[-.\s]?\d{3,5}[-.\s]?\d{3,5}$");
  
  static RegExp urlRegExp =
      RegExp(r"^(https?:\/\/)?([\da-z\.-]+)\.([a-z\.]{2,6})([\/\w \.-]*)*\/?$");
}


bool isEnglish() {
  if (Intl.getCurrentLocale() == 'en') {
    return true;
  } else {
    return false;
  }
}

String shortCurrencyFormat(
  String currencyCode,
  String symbol,
  String? locale,
  num amount,
) {
  final shortFormat = NumberFormat.currency(
    locale: locale,
    name: currencyCode,
  ).format(amount);
  return shortFormat;
}

String explicitCurrencyFormat(
  String currencyCode,
  String symbol,
  String? locale,
  num amount,
) {
  final shortFormat = NumberFormat.currency(
    locale: locale,
    name: currencyCode,
    symbol: symbol,
  ).format(amount);

  return "$shortFormat $currencyCode";
}

String defaultCurrencyFormat(
  String currencyCode,
  String symbol,
  String locale,
  double amount,
) {
  final format = NumberFormat.currency(
    name: currencyCode,
    symbol: symbol,
    locale: locale,
  );
  return format.format(amount);
}

class SafeList<T> extends ListBase<T> {
  SafeList({
    required this.defaultValue,
    required this.fallbackValue,
    List<T>? values,
  }) : _list = values ?? [];
  final List<T> _list;
  final T defaultValue;
  final T fallbackValue;

  @override
  T operator [](int index) =>
      index >= 0 && index < _list.length ? _list[index] : fallbackValue;

  @override
  void operator []=(int index, T value) => _list[index] = value;

  @override
  int get length => _list.length;

  @override
  T get first => _list.isNotEmpty ? _list.first! : fallbackValue;

  @override
  T get last => _list.isNotEmpty ? _list.last! : fallbackValue;

  @override
  set length(int value) {
    if (value < _list.length) {
      _list.length = value;
    } else {
      _list.addAll(List.filled(value - _list.length, defaultValue));
    }
  }

  @override
  void add(T element) => _list.add(element);

  @override
  void insert(int index, T element) => index >= 0 && index <= _list.length
      ? _list.insert(index, element)
      : fallbackValue;

  @override
  T removeAt(int index) => index >= 0 && index < _list.length
      ? _list.removeAt(index)
      : fallbackValue;

  @override
  void clear() => _list.clear();

  @override
  String toString() => _list.toString();

  /// Returns the element at the specified index or null if the index is out of range.
  T? safeGet(int index) =>
      index >= 0 && index < _list.length ? _list[index] : null;

  /// Replaces the element at the specified index with the new element.
  void safeSet(int index, T element) => index >= 0 && index < _list.length
      ? _list[index] = element
      : fallbackValue;

  bool listContains(T value) => _list.contains(value);
}

String getCurrentMethodName() {
  final frames = StackTrace.current.toString().split('\n');
  final frame = frames.elementAtOrNull(1);

  // Example frame:
  // #1  LoggerAnalyticsClient.trackAppOpen (package:logger/logger.dart:4)
  if (frame != null) {
    final tokens = frame.split(' ');
    final methodName = tokens.elementAtOrNull(tokens.length - 2);
    if (methodName != null) {
      final methodTokens = methodName.split('.');
      return methodTokens.lastOrNull ?? "";
    }
  }
  return '';
}

String getOrderStatusText(BuildContext context, String status) {
  switch (status) {
    case 'pending':
      return isEnglish() ? 'Pending' : 'قيد الانتظار';
    case 'representative_on_the_way':
      return isEnglish() ? 'Representative on the way' : 'المندوب في الطريق';
    case 'order_in_way':
      return isEnglish() ? 'Order in way' : 'الطلب في الطريق';
    case 'washing_started':
      return isEnglish() ? 'Washing started' : 'بدأ الغسيل';
    case 'deliveried':
      return isEnglish() ? 'Delivered' : 'تم التوصيل';
    case 'cancelled':
      return isEnglish() ? 'Cancelled' : 'ملغي';
    default:
      return isEnglish() ? 'Unknown' : 'غير معروف';
  }
}

Future<DateTime?> pickDate({
  required DateTime selectedDate,
  required BuildContext context,
  required TextEditingController dateController,
}) async {
  final now = DateTime.now();
  final picked = await showDatePicker(
    context: context,
    initialDate: selectedDate,
    firstDate: now,
    lastDate: DateTime(now.year + 2),
  );
  if (picked != null) {
    dateController.text = picked.stringFormat(DateFormatType.shortDate);
    return picked;
  }
  return null;
}

Future<TimeOfDay?> pickTime({
  required TimeOfDay selectedTime,
  required BuildContext context,
  required TextEditingController timeController,
}) async {
  final picked = await showTimePicker(
    context: context,
    initialTime: selectedTime,
    builder: (context, child) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(
          alwaysUse24HourFormat: false,
        ),
        child: child!,
      );
    },
  );
  if (picked != null) {
    selectedTime = picked;
    timeController.text = formatTimeOfDay(picked);
    return picked;
  }
  return null;
}

Future<Widget> getMainView() async {
  // Check if user has seen onboarding
  // final haveSeenOnBoarding =
  //     (await CacheHelper.getData(CacheConstants.haveSeenOnBoarding)) as bool? ??
  //     false;

  // If user hasn't seen onboarding, show onboarding screen
  // if (!haveSeenOnBoarding) {
  //   return const OnboardingView();
  // }

  // Check for access token from secure storage
  final accessToken = await CacheHelper.getSecuredString(
    CacheConstants.userAccessTokenKey,
  );

  // Check if access token exists and is not empty
  final hasValidToken = accessToken != null && accessToken.isNotEmpty;

  // Check if user data exists in Hive
  final userData = await UserCacheService.getUser();
  final hasUserData = userData != null;

  // Check if user is patient - this app is for doctor only
  if (hasUserData && userData.role?.toLowerCase() != 'doctor') {
    await UserCacheService.deleteUser();
    return BlocProvider(
      create: (context) => di<LoginCubit>(),
      child: const LoginView(),
    );
  }

  // Check rememberMe flag
  final hasLoggedIn =
      (await CacheHelper.getData(CacheConstants.rememberMe)) as bool? ?? false;

  // Navigate to NavBar if:
  // - Access token exists and is not empty (primary check), AND
  // - User has seen onboarding (already checked above), AND
  // - rememberMe is true OR user data exists (secondary validation)
  if (hasValidToken && (hasLoggedIn || hasUserData)) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di<DoctorHomeCubit>()),
        BlocProvider(
          create: (context) => di<AssignmentsCubit>()
            ..getAvailableAssignments()
            ..getActiveAssignment(),
        ),
        BlocProvider(create: (context) => di<ScheduleCubit>()),
        BlocProvider(create: (context) => di<DoctorPatientsCubit>()),
        BlocProvider(create: (context) => di<DoctorProfileCubit>()),
      ],
      child: const NavBar(),
    );
  } else {
    // If access token is missing or invalid, show login screen
    return BlocProvider(
      create: (context) => di<LoginCubit>(),
      child: const LoginView(),
    );
  }
}
