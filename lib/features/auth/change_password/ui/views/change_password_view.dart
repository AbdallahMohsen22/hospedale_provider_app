import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/auth/change_password/data/models/change_password_request_model.dart';
import 'package:hospedale_provider_app/features/auth/change_password/logic/change_password_cubit.dart';
import 'package:hospedale_provider_app/features/auth/change_password/logic/change_password_state.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({required this.email, required this.otp, super.key});

  final String email;
  final String otp;

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;
  String _password = '';

  bool get _hasMinLength => _password.length >= 8;
  bool get _hasSpecialChar =>
      RegExp(r'[!@#$%^&*(),.?":{}|<>_\-]').hasMatch(_password);
  bool get _hasNumber => RegExp('[0-9]').hasMatch(_password);

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSubmitPressed(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      context.read<ChangePasswordCubit>().resetPassword(
        ChangePasswordRequestModel(
          email: widget.email,
          otp: widget.otp,
          password: _passwordController.text,
          passwordConfirmation: _confirmPasswordController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChangePasswordCubit, ChangePasswordState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (message) {
            AppHelper.showToast(message);
            context.pushNamedAndRemoveUntil(
              loginPageRoute,
              predicate: (route) => false,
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
                  hGap20,
                  Container(
                    padding: EdgeInsets.all(20.r),
                    decoration: BoxDecoration(
                      color: context.customColors.surfaceMuted,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.lock_reset,
                      color: context.customColors.textPrimary,
                      size: 40.sp,
                    ),
                  ),
                  hGap20,
                  Text(
                    context.tr.create_new_password_title,
                    style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                      fontSize: 22.sp,
                      color: context.customColors.textPrimary,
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
                        color: context.customColors.textPrimary,
                      ),
                    ),
                  ),
                  hGap8,
                  CustomFormField(
                    controller: _passwordController,
                    onChanged: (v) => setState(() => _password = v),
                    isPassword: !_passwordVisible,
                    hint: '••••••••',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return context.tr.please_enter_password;
                      }
                      if (value.length < 8) {
                        return context.tr.password_min_length;
                      }
                      return null;
                    },
                    postIcon: IconButton(
                      icon: Icon(
                        _passwordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.grey.shade400,
                        size: 20.sp,
                      ),
                      onPressed: () =>
                          setState(() => _passwordVisible = !_passwordVisible),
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
                        _strengthLabel(context),
                        style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          color: context.customColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  hGap8,
                  Row(
                    children: List.generate(
                      4,
                      (index) => Expanded(
                        child: Container(
                          height: 4.h,
                          margin: EdgeInsets.symmetric(horizontal: 2.w),
                          decoration: BoxDecoration(
                            color: index < _strengthScore
                                ? context.customColors.brandPrimary
                                : AppColors.grey.shade200,
                            borderRadius: BorderRadius.circular(2.r),
                          ),
                        ),
                      ),
                    ),
                  ),
                  hGap20,
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      context.tr.confirm_new_password_label,
                      style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                  ),
                  hGap8,
                  CustomFormField(
                    controller: _confirmPasswordController,
                    isPassword: !_confirmPasswordVisible,
                    hint: context.tr.confirm_new_password_hint,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return context.tr.please_confirm_password;
                      }
                      if (value != _passwordController.text) {
                        return context.tr.passwords_do_not_match;
                      }
                      return null;
                    },
                    postIcon: IconButton(
                      icon: Icon(
                        _confirmPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.grey.shade400,
                        size: 20.sp,
                      ),
                      onPressed: () => setState(
                        () =>
                            _confirmPasswordVisible = !_confirmPasswordVisible,
                      ),
                    ),
                  ),
                  hGap24,
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: context.customColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.tr.security_checklist_title,
                          style: CustomTextStyle.kBlack700BoldTextStyle
                              .copyWith(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w700,
                                color: context.customColors.textPrimary,
                                letterSpacing: 1.2,
                              ),
                        ),
                        hGap12,
                        _ChecklistItem(
                          text: context.tr.checklist_at_least_8,
                          isDone: _hasMinLength,
                        ),
                        hGap8,
                        _ChecklistItem(
                          text: context.tr.checklist_special_char,
                          isDone: _hasSpecialChar,
                        ),
                        hGap8,
                        _ChecklistItem(
                          text: context.tr.checklist_one_number,
                          isDone: _hasNumber,
                        ),
                      ],
                    ),
                  ),
                  hGap24,
                  BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
                    builder: (context, state) {
                      final isLoading = state.maybeWhen(
                        loading: () => true,
                        orElse: () => false,
                      );
                      return CustomButton(
                        loading: isLoading,
                        label: context.tr.update_password_button,
                        onPressed: () => _onSubmitPressed(context),
                        textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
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
        ),
      ),
    );
  }

  int get _strengthScore =>
      (_hasMinLength ? 1 : 0) +
      (_hasSpecialChar ? 1 : 0) +
      (_hasNumber ? 1 : 0) +
      (_password.length >= 12 ? 1 : 0);

  String _strengthLabel(BuildContext context) {
    if (_password.isEmpty) return '';
    if (_strengthScore <= 1) return context.tr.password_strength_weak;
    if (_strengthScore <= 2) return context.tr.password_strength_medium;
    return context.tr.password_strength_strong;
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
          color: isDone
              ? context.customColors.textPrimary
              : AppColors.grey.shade300,
        ),
        wGap12,
        Text(
          text,
          style: CustomTextStyle.kGreyTextStyle.copyWith(
            fontSize: 12.sp,
            color: isDone
                ? context.customColors.textPrimary.withValues(alpha: 0.8)
                : AppColors.grey.shade400,
          ),
        ),
      ],
    );
  }
}
