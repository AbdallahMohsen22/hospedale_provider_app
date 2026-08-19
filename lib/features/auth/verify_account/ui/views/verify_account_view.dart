import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:pinput/pinput.dart';

class VerifyAccountView extends StatefulWidget {
  const VerifyAccountView({super.key});

  @override
  State<VerifyAccountView> createState() => _VerifyAccountViewState();
}

class _VerifyAccountViewState extends State<VerifyAccountView> {
  final TextEditingController _pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 48.w,
      height: 56.h,
      textStyle: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
        fontSize: 20.sp,
        color: context.customColors.textPrimary,
      ),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey.shade200),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              hGap20,
              Container(
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: context.customColors.surfaceMuted,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.forum_outlined,
                  color: context.customColors.textPrimary,
                  size: 40.sp,
                ),
              ),
              hGap20,
              Text(
                context.tr.verification_code_title,
                style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                  fontSize: 22.sp,
                  color: context.customColors.textPrimary,
                ),
              ),
              hGap12,
              Text(
                context.tr.verification_code_desc,
                textAlign: TextAlign.center,
                style: CustomTextStyle.kGreyTextStyle.copyWith(
                  fontSize: 12.sp,
                  height: 1.5,
                ),
              ),
              hGap24,
              Pinput(
                controller: _pinController,
                length: 6,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: defaultPinTheme.copyWith(
                  decoration: defaultPinTheme.decoration!.copyWith(
                    border: Border.all(
                      color: context.customColors.brandPrimary,
                    ),
                  ),
                ),
                submittedPinTheme: defaultPinTheme,
                separatorBuilder: (index) => SizedBox(width: 8.w),
              ),
              hGap24,
              Text(
                context.tr.didnt_receive_code,
                style: CustomTextStyle.kGreyTextStyle.copyWith(fontSize: 12.sp),
              ),
              hGap8,
              GestureDetector(
                onTap: () {},
                child: Text(
                  "${context.tr.resend_code_prefix}00:45",
                  style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),
              hGap24,
              CustomButton(
                stream: Stream.value(true),
                label: context.tr.verify_continue_button,
                onPressed: () => context.pushNamedAndRemoveUntil(
                  bottomNavBarPageRoute,
                  predicate: (route) => false,
                ),

                textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              hGap20,
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.textsms_outlined,
                      size: 18.sp,
                      color: AppColors.grey.shade400,
                    ),
                    wGap8,
                    Text(
                      context.tr.use_sms_instead,
                      style: CustomTextStyle.kGreyTextStyle.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        color: context.customColors.textPrimary.withValues(
                          alpha: 0.8,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              hGap20,
            ],
          ),
        ),
      ),
    );
  }
}
