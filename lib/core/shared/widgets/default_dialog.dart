import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

/// The app's standard confirm/cancel dialog - a centered icon, a title,
/// an optional longer description, and two OutlinedButtons side by side
/// in a row (rather than the default Material AlertDialog's stacked
/// TextButtons), used everywhere the app needs a "are you sure?" prompt.
class DefaultAlertDialog extends StatelessWidget {
  const DefaultAlertDialog({
    required this.btn1,
    required this.btn2,
    required this.title,
    super.key,
    this.description,
    this.icon = Icons.help_outline_rounded,
    this.iconColor,
    this.iconBgColor,
    this.btn1Color,
    this.btn2Color,
    this.btn1Loading = false,
    this.btn2Loading = false,
    this.onPressed1,
    this.onPressed2,
  });
  final String title;
  final String? description;
  final IconData icon;
  final Color? iconColor;
  final Color? iconBgColor;
  final String btn1;
  final String btn2;
  final Color? btn1Color;
  final Color? btn2Color;
  final bool btn1Loading;
  final bool btn2Loading;
  final VoidCallback? onPressed1;
  final VoidCallback? onPressed2;

  @override
  Widget build(BuildContext context) {
    final resolvedIconColor = iconColor ?? context.customColors.danger;
    final resolvedBtn1Color = btn1Color ?? context.customColors.danger;
    final resolvedBtn2Color = btn2Color ?? context.customColors.brandPrimary;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 380.w),
          child: Container(
            padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 20.h),
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: context.customColors.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48.r,
                  height: 48.r,
                  decoration: BoxDecoration(
                    color:
                        iconBgColor ?? resolvedIconColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: resolvedIconColor, size: 26.sp),
                ),
                hGap16,
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textPrimary,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (description != null) ...[
                  hGap8,
                  Text(
                    description!,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: context.customColors.textSecondary,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
                hGap24,
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: btn1Loading ? null : onPressed1,
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size(double.infinity, 48.h),
                          side: BorderSide(color: resolvedBtn1Color),
                          foregroundColor: resolvedBtn1Color,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: btn1Loading
                            ? SizedBox(
                                width: 18.r,
                                height: 18.r,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: resolvedBtn1Color,
                                ),
                              )
                            : Text(
                                btn1,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700,
                                  color: resolvedBtn1Color,
                                ),
                              ),
                      ),
                    ),
                    wGap12,
                    Expanded(
                      child: OutlinedButton(
                        onPressed: btn2Loading ? null : onPressed2,
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size(double.infinity, 48.h),
                          side: BorderSide(
                            color: resolvedBtn2Color,
                            width: 1.4,
                          ),
                          foregroundColor: resolvedBtn2Color,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: btn2Loading
                            ? SizedBox(
                                width: 18.r,
                                height: 18.r,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: resolvedBtn2Color,
                                ),
                              )
                            : Text(
                                btn2,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700,
                                  color: resolvedBtn2Color,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
