import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/auth/forget_password/logic/forget_password_cubit.dart';
import 'package:hospedale_provider_app/features/auth/forget_password/logic/forget_password_state.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onSendPressed(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      context.read<ForgetPasswordCubit>().sendResetOtp(
        _emailController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (email, otp, message) {
            AppHelper.showToast(message);
            context.pushNamed(
              changePassPageRoute,
              arguments: {'email': email, 'otp': otp},
            );
          },
          error: (message) => AppHelper.showToast(message, isError: true),
        );
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: context.customColors.textPrimary,
            ),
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
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  hGap24,
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: context.customColors.surfaceMuted,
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
                      color: context.customColors.textPrimary,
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
                        color: context.customColors.textPrimary,
                      ),
                    ),
                  ),
                  hGap8,
                  CustomFormField(
                    controller: _emailController,
                    hint: context.tr.email_or_phone_hint,
                    keyboardType: TextInputType.emailAddress,
                    postIcon: Icon(
                      Icons.contact_mail_outlined,
                      color: AppColors.grey.shade400,
                      size: 20.sp,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return context.tr.please_enter_email;
                      }
                      return null;
                    },
                  ),
                  hGap24,
                  BlocBuilder<ForgetPasswordCubit, ForgetPasswordState>(
                    builder: (context, state) {
                      final isLoading = state.maybeWhen(
                        loading: () => true,
                        orElse: () => false,
                      );
                      return CustomButton(
                        loading: isLoading,
                        label: context.tr.send_reset_link,
                        onPressed: () => _onSendPressed(context),
                        textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
                  ),
                  hGap40,
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: RichText(
                      text: TextSpan(
                        text: context.tr.remember_password_q,
                        style: CustomTextStyle.kGreyTextStyle.copyWith(
                          fontSize: 12.sp,
                        ),
                        children: [
                          TextSpan(
                            text: context.tr.log_in,
                            style: CustomTextStyle.kBlack700BoldTextStyle
                                .copyWith(
                                  fontSize: 11.sp,
                                  color: context.customColors.textPrimary,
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
                      Icon(
                        Icons.headset_mic_outlined,
                        size: 16.sp,
                        color: AppColors.grey.shade400,
                      ),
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
        ),
      ),
    );
  }
}
