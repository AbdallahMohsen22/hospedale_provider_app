import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hospedale_provider_app/core/core.dart';

class CustomBtn extends StatelessWidget {

  const CustomBtn({
    required this.label,
    required this.onPressed,
    super.key,
    this.isUpperCase = false,
    this.borderRadius,
    this.isLoading,
    this.fgColor,
    this.bgColor,
    this.borderColor,
    this.textStyle,
    this.btnStyle, this.isColor, this.colorBackground,
  });
  final String label;
  final VoidCallback onPressed;
  final bool isUpperCase;
  final bool? isLoading;
  final double? borderRadius;
  final Color? bgColor;
  final Color? fgColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final ButtonStyle? btnStyle;
  final bool? isColor;
  final Color? colorBackground;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: btnStyle ?? ElevatedButton.styleFrom(
        backgroundColor: bgColor ?? AppColors.primaryColor,
        foregroundColor: fgColor ?? AppColors.primaryWhite,
        minimumSize: Size(double.infinity, 56.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
          side: BorderSide(
            color: borderColor ?? Colors.transparent,
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 16.h,
        ),
        elevation: 2,
      ),
      child: Text(
        isUpperCase ? label.toUpperCase() : label,
        style: textStyle ?? CustomTextStyle.regular.copyWith(color: AppColors.primaryWhite),
        // textAlign: TextAlign.center,
      ),
    );
  }
}
