import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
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
                decoration: const BoxDecoration(
                  color: Color(0xFFF0F4F7),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.lock_reset, color: AppColors.primaryColor, size: 40.sp),
              ),
              hGap20,
              Text(
                context.tr.create_new_password_title,
                style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                  fontSize: 22.sp,
                  color: AppColors.primaryColor,
                ),
              ),
              hGap12,
              Text(
                context.tr.create_new_password_desc,
                textAlign: TextAlign.center,
                style: CustomTextStyle.kGreyTextStyle.copyWith(
                  fontSize: 12.sp,
                  height: 1.5,
                ),
              ),
              hGap24,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  context.tr.new_password_label,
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
                isPassword: !_passwordVisible,
                hint: context.tr.new_password_hint,
                postIcon: IconButton(
                  icon: Icon(
                    _passwordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: AppColors.grey.shade400,
                    size: 20.sp,
                  ),
                  onPressed: () => setState(() => _passwordVisible = !_passwordVisible),
                ),
              ),
              hGap8,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.tr.password_strength_label,
                    style: CustomTextStyle.kGreyTextStyle.copyWith(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.1,
                    ),
                  ),
                  Text(
                    context.tr.password_strength_strong,
                    style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
              hGap8,
              Row(
                children: List.generate(4, (index) => Expanded(
                  child: Container(
                    height: 4.h,
                    margin: EdgeInsets.symmetric(horizontal: 2.w),
                    decoration: BoxDecoration(
                      color: index < 3 ? AppColors.primaryColor : AppColors.grey.shade200,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                )),
              ),
              hGap20,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  context.tr.confirm_new_password_label,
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
                isPassword: !_confirmPasswordVisible,
                hint: context.tr.confirm_new_password_hint,
                postIcon: IconButton(
                  icon: Icon(
                    _confirmPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: AppColors.grey.shade400,
                    size: 20.sp,
                  ),
                  onPressed: () => setState(() => _confirmPasswordVisible = !_confirmPasswordVisible),
                ),
              ),
              hGap24,
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr.security_checklist_title,
                      style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                       fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                        letterSpacing: 1.2,
                      ),
                    ),
                    hGap12,
                    _ChecklistItem(text: context.tr.checklist_at_least_8, isDone: true),
                    hGap8,
                    _ChecklistItem(text: context.tr.checklist_special_char, isDone: true),
                    hGap8,
                    _ChecklistItem(text: context.tr.checklist_one_number, isDone: false),
                  ],
                ),
              ),
              hGap24,
              CustomButton(
                stream: Stream.value(true),
                label: context.tr.update_password_button,
                onPressed: () {
                  Navigator.pushNamed(context, passwordResetSuccessPageRoute);
                },
                textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              hGap25,
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, loginPageRoute),
                child: Text(
                  context.tr.back_to_sign_in,
                  style: CustomTextStyle.kGreyTextStyle.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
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

class _ChecklistItem extends StatelessWidget {

  const _ChecklistItem({required this.text, required this.isDone});
  final String text;
  final bool isDone;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          isDone ? Icons.check_circle : Icons.circle_outlined,
          size: 18.sp,
          color: isDone ? AppColors.primaryColor : AppColors.grey.shade300,
        ),
        wGap12,
        Text(
          text,
          style: CustomTextStyle.kGreyTextStyle.copyWith(
            fontSize: 12.sp,
            color: isDone ? AppColors.primaryColor.withValues(alpha: 0.8) : AppColors.grey.shade400,
          ),
        ),
      ],
    );
  }
}
