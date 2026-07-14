import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "HOSPEDALE",
          style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
            fontSize: 16.sp,
            letterSpacing: 1.5,
            color: AppColors.grey.shade500,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              hGap24,
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4F7),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Image.asset(
                  AppImages.images.appIconAndroid.path,
                  height: 50.h,
                  fit: BoxFit.contain,
                ),
              ),
              hGap24,
              Text(
                context.tr.forgot_password_title,
                style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                  fontSize: 22.sp,
                  color: AppColors.primaryColor,
                ),
              ),
              hGap12,
              Text(
                context.tr.forgot_password_desc,
                textAlign: TextAlign.center,
                style: CustomTextStyle.kGreyTextStyle.copyWith(
                  fontSize: 14.sp,
                  height: 1.5,
                ),
              ),
              hGap24,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  context.tr.email_or_phone_label,
                  style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
              hGap8,
              CustomFormField(
                onChanged: (v) {},
                hint: context.tr.email_or_phone_hint,
                postIcon: Icon(Icons.contact_mail_outlined, color: AppColors.grey.shade400, size: 20.sp),
              ),
              hGap24,
              CustomButton(
                stream: Stream.value(true),
                label: context.tr.send_reset_link,
                onPressed: () {
                  context.pushNamed(changePassPageRoute);
                },
                textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              hGap40,
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: RichText(
                  text: TextSpan(
                    text: context.tr.remember_password_q,
                    style: CustomTextStyle.kGreyTextStyle.copyWith(fontSize: 12.sp),
                    children: [
                      TextSpan(
                        text: context.tr.log_in,
                        style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                          fontSize: 11.sp,
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              hGap40,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.headset_mic_outlined, size: 16.sp, color: AppColors.grey.shade400),
                  wGap8,
                  Text(
                    context.tr.need_help_contact,
                    style: CustomTextStyle.kGreyTextStyle.copyWith(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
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
