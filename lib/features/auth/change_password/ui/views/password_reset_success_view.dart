import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class PasswordResetSuccessView extends StatelessWidget {
  const PasswordResetSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 3),
              Container(
                padding: EdgeInsets.all(24.r),
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9), // Light green background
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle,
                  color: const Color(0xFF1DB07F), // Green checkmark
                  size: 80.sp,
                ),
              ),
              hGap24,
              Text(
                context.tr.password_reset_success_title,
                textAlign: TextAlign.center,
                style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                  fontSize: 22.sp,
                  color: AppColors.primaryColor,
                ),
              ),
              hGap12,
              Text(
                context.tr.password_reset_success_desc,
                textAlign: TextAlign.center,
                style: CustomTextStyle.kGreyTextStyle.copyWith(
                  fontSize: 12.sp,
                  height: 1.5,
                  color: AppColors.grey.shade600,
                ),
              ),
              const Spacer(flex: 2),
              CustomButton(
                stream: Stream.value(true),
                label: context.tr.back_to_login_button,
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    loginPageRoute,
                    (route) => false,
                  );
                },
                textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              hGap24,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons
                        .add_box, // Using a box with plus as a placeholder for logo
                    size: 18.sp,
                    color: AppColors.grey.shade400,
                  ),
                  wGap8,
                  Text(
                    "HOSPEDALE",
                    style: CustomTextStyle.kGreyTextStyle.copyWith(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              hGap20,
            ],
          ),
        ),
      ),
    );
  }
}
