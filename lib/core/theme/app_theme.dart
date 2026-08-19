import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

sealed class AppTheme {
  static ThemeData lightTheme = ThemeData(
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: AppColors.primaryWhite,
      titleTextStyle: CustomTextStyle.kTextStyleF14.copyWith(
        color: AppColors.black,
      ),
    ),
    brightness: Brightness.light,
    fontFamily: UiConstants.mainFontFamily,
    scaffoldBackgroundColor: AppColors.primaryWhite,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 2,
        shadowColor: AppColors.primaryColor.withValues(alpha: 0.3),
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.p12.w,
          vertical: Dimensions.p12.h,
        ),
        minimumSize: Size(0, 56.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.r12),
        ),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.primaryWhite,
        disabledBackgroundColor: AppColors.grey.shade300,
        textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
          color: AppColors.primaryWhite,
          fontWeight: Dimensions.w600SemiBold,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      contentPadding: EdgeInsets.symmetric(
        horizontal: Dimensions.p16.w,
        vertical: Dimensions.p16.h,
      ),
      labelStyle: CustomTextStyle.kFormFieldTextStyle.copyWith(
        color: AppColors.primaryColor,
      ),
      hintStyle: CustomTextStyle.kFormFieldTextStyle.copyWith(
        color: AppColors.grey.shade400,
      ),
      errorStyle: CustomTextStyle.kTextStyleF12.copyWith(
        color: AppColors.errorColor,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimensions.r12),
        borderSide: BorderSide(color: AppColors.grey.shade100),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimensions.r12),
        borderSide: BorderSide(color: AppColors.grey.shade100),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimensions.r12),
        borderSide: const BorderSide(color: AppColors.primaryColor),
      ),
      fillColor: const Color(0xFFF8F9FA),
      filled: true,
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.primaryWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r10),
          borderSide: BorderSide(color: AppColors.black.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r10),
          borderSide: BorderSide(color: AppColors.black.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r10),
          borderSide: const BorderSide(color: AppColors.primaryColor),
        ),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      overlayColor: WidgetStateColor.resolveWith(
        (states) => Colors.transparent,
      ),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      side: BorderSide(color: AppColors.black.shade300),
      checkColor: WidgetStateProperty.all(AppColors.primaryWhite),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStatePropertyAll(
          CustomTextStyle.kTextStyleF16.copyWith(
            color: AppColors.grey.shade300,
            fontWeight: FontWeight.w400,
          ),
        ),
        elevation: const WidgetStatePropertyAll(0),
        foregroundColor: WidgetStatePropertyAll(AppColors.grey.shade300),
      ),
    ),
    datePickerTheme: DatePickerThemeData(
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: CustomTextStyle.kFormFieldTextStyle,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.black.shade300),
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
      backgroundColor: AppColors.primaryWhite,
      elevation: 0,
    ),
    timePickerTheme: TimePickerThemeData(
      backgroundColor: AppColors.primaryWhite,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      hourMinuteTextStyle: CustomTextStyle.kTextStyleF24.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.black,
      ),
      dialTextStyle: CustomTextStyle.kTextStyleF16.copyWith(
        color: AppColors.black,
      ),
      dayPeriodTextStyle: CustomTextStyle.kTextStyleF14.copyWith(
        fontWeight: FontWeight.w500,
        color: AppColors.black,
      ),
      helpTextStyle: CustomTextStyle.kTextStyleF16.copyWith(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w500,
      ),
      hourMinuteShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      dayPeriodShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
        side: BorderSide(
          color: AppColors.black.shade300,
          width: 1.w,
        ),
      ),
      dialHandColor: AppColors.primaryColor,
      dialBackgroundColor: AppColors.black.shade50,
      hourMinuteColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryColor;
        }
        return AppColors.black.shade100;
      }),
      hourMinuteTextColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryWhite;
        }
        return AppColors.black;
      }),
      dayPeriodColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryColor;
        }
        return AppColors.primaryWhite;
      }),
      dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryWhite;
        }
        return AppColors.black;
      }),
      entryModeIconColor: AppColors.primaryColor,
      dayPeriodBorderSide: BorderSide(
        color: AppColors.black.shade300,
        width: 1.w,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryColor,
      foregroundColor: AppColors.primaryWhite,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      elevation: 0,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.transparent,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.greyColor,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: const Color(0xFF141E2B),
      titleTextStyle: CustomTextStyle.kTextStyleF14.copyWith(
        color: const Color(0xFFEAF2FA),
      ),
    ),
    brightness: Brightness.dark,
    fontFamily: UiConstants.mainFontFamily,
    scaffoldBackgroundColor: const Color(0xFF0B1420),
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: AppColors.primaryColor,
      surface: const Color(0xFF141E2B),
    ),
    cardColor: const Color(0xFF141E2B),
    dividerColor: const Color(0xFF1C2836),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.p12.w,
          vertical: Dimensions.p12.h,
        ),
        minimumSize: Size(0, 56.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.r12),
        ),
        backgroundColor: const Color(0xFF3B7CA6),
        foregroundColor: Colors.white,
        disabledBackgroundColor: const Color(0xFF2B3B4E),
        textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
          color: Colors.white,
          fontWeight: Dimensions.w600SemiBold,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      contentPadding: EdgeInsets.symmetric(
        horizontal: Dimensions.p16.w,
        vertical: Dimensions.p16.h,
      ),
      labelStyle: CustomTextStyle.kFormFieldTextStyle.copyWith(
        color: const Color(0xFF9FB0C3),
      ),
      hintStyle: CustomTextStyle.kFormFieldTextStyle.copyWith(
        color: const Color(0xFF6E7F92),
      ),
      errorStyle: CustomTextStyle.kTextStyleF12.copyWith(
        color: const Color(0xFFF87171),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimensions.r12),
        borderSide: const BorderSide(color: Color(0xFF2B3B4E)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimensions.r12),
        borderSide: const BorderSide(color: Color(0xFF2B3B4E)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimensions.r12),
        borderSide: const BorderSide(color: Color(0xFF3B7CA6)),
      ),
      fillColor: const Color(0xFF1C2836),
      filled: true,
    ),
    checkboxTheme: CheckboxThemeData(
      overlayColor: WidgetStateColor.resolveWith(
        (states) => Colors.transparent,
      ),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      side: const BorderSide(color: Color(0xFF2B3B4E)),
      checkColor: WidgetStateProperty.all(Colors.white),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStatePropertyAll(
          CustomTextStyle.kTextStyleF16.copyWith(
            color: const Color(0xFF9FB0C3),
            fontWeight: FontWeight.w400,
          ),
        ),
        elevation: const WidgetStatePropertyAll(0),
        foregroundColor: const WidgetStatePropertyAll(Color(0xFF9FB0C3)),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF3B7CA6),
      foregroundColor: Colors.white,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      elevation: 0,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.transparent,
      selectedItemColor: Color(0xFF3B7CA6),
      unselectedItemColor: Color(0xFF6E7F92),
    ),
  );
}
