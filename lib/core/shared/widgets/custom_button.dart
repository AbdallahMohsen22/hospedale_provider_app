import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/theme/app_colors.dart';
import 'package:hospedale_provider_app/core/theme/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.stream,
    this.condition = true,
    this.loading = false,
    this.isUpperCase = false,
    this.textStyle,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
  });
  final Stream? stream;
  final bool condition;
  final bool loading;
  final String label;
  final VoidCallback onPressed;
  final bool isUpperCase;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;


  @override
  Widget build(BuildContext context) {
    if (stream != null) {
      return StreamBuilder(
        stream: stream,
        builder: (context, snapshot) {
          return _buildButton(context, snapshot.hasData);
        },
      );
    }
    return _buildButton(context, true);
  }

  Widget _buildButton(BuildContext context, bool hasData) {
    return ConditionalBuilder(
      condition: condition && !loading,
      builder: (context) => ElevatedButton(
        onPressed: hasData ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          minimumSize: Size(double.infinity, 56.h),
          side: borderColor != null ? BorderSide(color: borderColor!) : null,
        ),
        child: Text(
          isUpperCase ? label.toUpperCase() : label,
          style: textStyle ?? CustomTextStyle.kBtnTextStyle.copyWith(color: foregroundColor),
        ),
      ),
      fallback: (context) => const Center(
        child: CircularProgressIndicator(color: AppColors.primaryColor),
      ),
    );
  }
}

