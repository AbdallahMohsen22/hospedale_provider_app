import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/database/user_cache_service.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_state.dart';
import 'package:hospedale_provider_app/features/auth/ui/widgets/social_auth_buttons.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool _passwordVisible = false;
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _countryCode;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      final phone = _phoneController.text.trim();
      final password = _passwordController.text;

      context.read<LoginCubit>().login(
        phone: "${_countryCode ?? ''}$phone",
        password: password,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (response) {
            final user = response.data?.user;
            if (user != null) {
              if (!kAllowedProviderRoles.contains(user.role?.toLowerCase())) {
                final isAr =
                    Localizations.localeOf(context).languageCode == 'ar';
                final msg = isAr
                    ? "هذا التطبيق مخصص للأطباء والممرضين فقط."
                    : "This app is only for doctors and nurses.";
                AppHelper.showToast(msg, isError: true);
                UserCacheService.deleteUser();
                return;
              }
              UserCubit.get(context).updateUser(user);
            }
            context.pushNamedAndRemoveUntil(
              bottomNavBarPageRoute,
              predicate: (route) => false,
            );
          },
          error: (message) {
            AppHelper.showToast(message, isError: true);
          },
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  hGap24,
                  Center(
                    child: Container(
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        //color: context.customColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Image.asset(
                        AppImages.images.appIconAndroid.path,
                        height: 120.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  hGap16,
                  Center(
                    child: Column(
                      children: [
                        Text(
                          context.tr.welcome_back,
                          style: CustomTextStyle.kBlack700BoldTextStyle
                              .copyWith(
                                fontSize: 22.sp,
                                color: context.customColors.textPrimary,
                              ),
                        ),
                        hGap10,
                        Text(
                          context.tr.sign_in_desc,
                          textAlign: TextAlign.center,
                          style: CustomTextStyle.kGreyTextStyle.copyWith(
                            fontSize: 12.sp,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  hGap24,
                  Text(
                    context.tr.phone_number_label,
                    style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  hGap8,
                  CustomFormField(
                    controller: _phoneController,
                    hint: "XXXXXXXXX",
                    keyboardType: TextInputType.phone,
                    preIcon: CountryCodePicker(
                      onChanged: (code) {
                        setState(() {
                          _countryCode = code.dialCode;
                        });
                      },
                      dialogBackgroundColor: context.customColors.surface,
                      headerTextStyle: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                      dialogTextStyle: TextStyle(
                        fontSize: 14.sp,
                        color: context.customColors.textPrimary,
                      ),
                      closeIcon: Icon(
                        Icons.close,
                        color: context.customColors.textPrimary,
                      ),
                      searchStyle: TextStyle(
                        fontSize: 14.sp,
                        color: context.customColors.textPrimary,
                      ),
                      searchDecoration: InputDecoration(
                        hintText: context.tr.search,
                        hintStyle: TextStyle(
                          color: context.customColors.hintDisabled,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: context.customColors.textMuted,
                        ),
                        filled: true,
                        fillColor: context.customColors.scaffoldBackground,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(
                            color: context.customColors.borderStrong,
                          ),
                        ),
                      ),
                      favorite: const [
                        '+970',
                        'PS',
                        '+972',
                        'ISR',
                        '+20',
                        'EG',
                      ],
                      builder: (code) {
                        final isAr =
                            Localizations.localeOf(context).languageCode ==
                            'ar';
                        final hasSelection = _countryCode != null;
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (hasSelection && code != null) ...[
                                Image.asset(
                                  code.flagUri!,
                                  package: 'country_code_picker',
                                  width: 24.w,
                                ),
                                wGap8,
                                Text(
                                  code.dialCode ?? "",
                                  style: CustomTextStyle.kBlack700BoldTextStyle
                                      .copyWith(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ] else ...[
                                Text(
                                  isAr ? "الكود" : "Code",
                                  style: CustomTextStyle.kGreyTextStyle
                                      .copyWith(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ],
                              Icon(
                                Icons.arrow_drop_down,
                                color: AppColors.grey.shade600,
                                size: 18.sp,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    validator: (value) {
                      if (_countryCode == null || _countryCode!.isEmpty) {
                        final isAr =
                            Localizations.localeOf(context).languageCode ==
                            'ar';
                        return isAr
                            ? "الرجاء اختيار كود الدولة"
                            : "Please select country code";
                      }
                      if (value == null || value.isEmpty) {
                        return context.tr.please_enter_phone;
                      }
                      return null;
                    },
                  ),
                  hGap16,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.tr.password_label,
                        style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          color: context.customColors.textPrimary,
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Navigator.pushNamed(context, forgotPassPageRoute),
                        child: Text(
                          context.tr.forgot_password_q,
                          style: CustomTextStyle.kBlack700BoldTextStyle
                              .copyWith(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                                color: context.customColors.textPrimary,
                              ),
                        ),
                      ),
                    ],
                  ),
                  hGap8,
                  CustomFormField(
                    controller: _passwordController,
                    isPassword: !_passwordVisible,
                    hint: context.tr.enter_password_hint,
                    preIcon: Icon(
                      Icons.lock_outline,
                      color: AppColors.grey.shade400,
                      size: 20.sp,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return context.tr.please_enter_password;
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
                  hGap20,
                  BlocBuilder<LoginCubit, LoginState>(
                    builder: (context, state) {
                      return CustomButton(
                        loading: state is Loading,
                        label: context.tr.login_button,
                        onPressed: () => _onLoginPressed(context),
                        textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
                  ),

                  /// TODO: Uncomment when social auth is implemented
                  hGap20,
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          context.tr.or_label,
                          style: CustomTextStyle.kGreyTextStyle.copyWith(
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                  hGap20,
                  SocialAuthButtons(
                    appleLabel: context.tr.continue_apple,
                    googleLabel: context.tr.continue_google,
                  ),
                  hGap24,
                  Center(
                    child: GestureDetector(
                      onTap: () =>
                          Navigator.pushNamed(context, registerPageRoute),
                      child: RichText(
                        text: TextSpan(
                          text: context.tr.dont_have_account,
                          style: CustomTextStyle.kGreyTextStyle.copyWith(
                            fontSize: 12.sp,
                          ),
                          children: [
                            TextSpan(
                              text: context.tr.sign_up,
                              style: CustomTextStyle.kBlack700BoldTextStyle
                                  .copyWith(
                                    fontSize: 12.sp,
                                    color: context.customColors.textPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  hGap24,
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.verified_user_outlined,
                          size: 16.sp,
                          color: AppColors.grey.shade400,
                        ),
                        wGap8,
                        Text(
                          context.tr.hipaa_secure,
                          style: CustomTextStyle.kGreyTextStyle.copyWith(
                            fontSize: 9.sp,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  hGap16,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
