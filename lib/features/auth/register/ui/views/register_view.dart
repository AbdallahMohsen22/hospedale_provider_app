import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/database/user_cache_service.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_state.dart'
    hide Loading;
import 'package:hospedale_provider_app/features/auth/register/data/models/register_request_body.dart';
import 'package:hospedale_provider_app/features/auth/register/logic/register_cubit.dart';
import 'package:hospedale_provider_app/features/auth/register/logic/register_state.dart';
// import 'package:hospedale_provider_app/features/auth/ui/widgets/social_auth_buttons.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _idNumberController = TextEditingController();

  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;
  String? _countryCode;
  String _selectedRole = 'doctor';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _idNumberController.dispose();
    super.dispose();
  }

  RegisterRequestBody _buildRegisterBody() {
    return RegisterRequestBody(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: "${_countryCode ?? ''}${_phoneController.text.trim()}",
      password: _passwordController.text,
      passwordConfirmation: _confirmPasswordController.text,
      role: _selectedRole,
      idNumber: _idNumberController.text.trim(),
    );
  }

  void _submitRegister() {
    context.read<RegisterCubit>().register(_buildRegisterBody());
  }

  void _onContinueOrRegister() {
    if (!_formKey.currentState!.validate()) return;
    _submitRegister();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<RegisterCubit, RegisterState>(
          listener: (context, state) {
            state.whenOrNull(
              success: (response) {
                final user = response.data?.user;
                if (user != null) {
                  context.read<UserCubit>().updateUser(user);
                } else {
                  context.read<UserCubit>().loadUser();
                }
                //final role = response.data?.role ?? user?.role ?? _selectedRole;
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
        ),
        BlocListener<LoginCubit, LoginState>(
          listener: (context, state) {
            state.whenOrNull(
              success: (response) {
                final user = response.data?.user;
                if (user != null) {
                  if (!kAllowedProviderRoles.contains(
                    user.role?.toLowerCase(),
                  )) {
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
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: context.customColors.textPrimary,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      //padding: EdgeInsets.all(16.r),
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
                  hGap20,
                  Text(
                    context.tr.register_account,
                    style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                      fontSize: 22.sp,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  hGap10,
                  Text(
                    context.tr.join_network,
                    style: CustomTextStyle.kGreyTextStyle.copyWith(
                      fontSize: 12.sp,
                      height: 1.5,
                    ),
                  ),
                  hGap12,
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: context.customColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.verified_user,
                          color: context.customColors.textPrimary,
                          size: 20.sp,
                        ),
                        wGap12,
                        Expanded(
                          child: Text(
                            context.tr.why_need_this,
                            style: CustomTextStyle.kGreyTextStyle.copyWith(
                              fontSize: 11.sp,
                              color: context.customColors.textPrimary,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  hGap20,
                  ..._buildAccountStepFields(context),
                  hGap24,
                  BlocBuilder<RegisterCubit, RegisterState>(
                    builder: (context, state) {
                      return CustomButton(
                        condition: state is! Loading,
                        stream: Stream.value(true),
                        label: context.tr.create_account,
                        onPressed: _onContinueOrRegister,
                        textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
                  ),
                  hGap20,
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: RichText(
                        text: TextSpan(
                          text: context.tr.already_have_account,
                          style: CustomTextStyle.kGreyTextStyle.copyWith(
                            fontSize: 12.sp,
                          ),
                          children: [
                            TextSpan(
                              text: context.tr.log_in,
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
                  // Sign up with Google / Apple - temporarily disabled.
                  // hGap20,
                  // Row(
                  //   children: [
                  //     const Expanded(child: Divider()),
                  //     Padding(
                  //       padding: EdgeInsets.symmetric(horizontal: 16.w),
                  //       child: Text(
                  //         context.tr.or_continue_with,
                  //         style: CustomTextStyle.kGreyTextStyle.copyWith(
                  //           fontSize: 9.sp,
                  //           fontWeight: FontWeight.w600,
                  //         ),
                  //       ),
                  //     ),
                  //     const Expanded(child: Divider()),
                  //   ],
                  // ),
                  // hGap20,
                  // SocialAuthButtons(
                  //   appleLabel: context.tr.sign_up_apple,
                  //   googleLabel: context.tr.sign_up_google,
                  //   appleFirst: false,
                  // ),
                  hGap50,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildAccountStepFields(BuildContext context) {
    return [
      _FieldLabel(label: context.tr.i_am_a),
      Row(
        children: [
          Expanded(
            child: _RoleOption(
              label: context.tr.doctor,
              icon: Icons.medical_services_outlined,
              isSelected: _selectedRole == 'doctor',
              onTap: () => setState(() => _selectedRole = 'doctor'),
            ),
          ),
          wGap12,
          Expanded(
            child: _RoleOption(
              label: context.tr.nurse,
              icon: Icons.local_hospital_outlined,
              isSelected: _selectedRole == 'nurse',
              onTap: () => setState(() => _selectedRole = 'nurse'),
            ),
          ),
        ],
      ),
      hGap16,
      _FieldLabel(label: context.tr.full_name),
      CustomFormField(
        controller: _nameController,
        hint: "John Doe",
        preIcon: Icon(
          Icons.person_outline,
          color: AppColors.grey.shade400,
          size: 20.sp,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return context.tr.please_enter_name;
          }
          return null;
        },
      ),
      hGap12,
      _FieldLabel(label: context.tr.email_address),
      CustomFormField(
        controller: _emailController,
        hint: "name@example.com",
        keyboardType: TextInputType.emailAddress,
        preIcon: Icon(
          Icons.email_outlined,
          color: AppColors.grey.shade400,
          size: 20.sp,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return context.tr.please_enter_email;
          }
          if (!AppRegExp.emailRegExp.hasMatch(value)) {
            return context.tr.please_enter_valid_email;
          }
          return null;
        },
      ),
      hGap12,
      _FieldLabel(label: context.tr.phone_number_label),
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
            hintStyle: TextStyle(color: context.customColors.hintDisabled),
            prefixIcon: Icon(
              Icons.search,
              color: context.customColors.textMuted,
            ),
            filled: true,
            fillColor: context.customColors.scaffoldBackground,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: context.customColors.borderStrong),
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
            final isAr = Localizations.localeOf(context).languageCode == 'ar';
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
                      style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ] else ...[
                    Text(
                      isAr ? "الكود" : "Code",
                      style: CustomTextStyle.kGreyTextStyle.copyWith(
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
            final isAr = Localizations.localeOf(context).languageCode == 'ar';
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
      hGap12,
      _FieldLabel(label: context.tr.id_number),
      CustomFormField(
        controller: _idNumberController,
        hint: context.tr.id_number,
        keyboardType: TextInputType.text,
        preIcon: Icon(
          Icons.badge_outlined,
          color: AppColors.grey.shade400,
          size: 20.sp,
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return context.tr.please_enter_id_number;
          }
          return null;
        },
      ),
      hGap12,
      _FieldLabel(label: context.tr.password_label),
      CustomFormField(
        controller: _passwordController,
        isPassword: !_passwordVisible,
        hint: "••••••••",
        preIcon: Icon(
          Icons.lock_outline,
          color: AppColors.grey.shade400,
          size: 20.sp,
        ),
        postIcon: IconButton(
          icon: Icon(
            _passwordVisible
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: AppColors.grey.shade400,
            size: 20.sp,
          ),
          onPressed: () => setState(() => _passwordVisible = !_passwordVisible),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return context.tr.please_enter_password;
          }
          if (value.length < 8) {
            return context.tr.password_must_be_at_least_8_characters;
          }
          return null;
        },
      ),
      hGap12,
      _FieldLabel(label: context.tr.confirm_password),
      CustomFormField(
        controller: _confirmPasswordController,
        isPassword: !_confirmPasswordVisible,
        hint: "••••••••",
        preIcon: Icon(
          Icons.lock_reset,
          color: AppColors.grey.shade400,
          size: 20.sp,
        ),
        postIcon: IconButton(
          icon: Icon(
            _confirmPasswordVisible
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: AppColors.grey.shade400,
            size: 20.sp,
          ),
          onPressed: () => setState(
            () => _confirmPasswordVisible = !_confirmPasswordVisible,
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return context.tr.please_confirm_password;
          }
          if (value != _passwordController.text) {
            return context.tr.passwords_dont_match;
          }
          return null;
        },
      ),
    ];
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(
        label,
        style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          color: context.customColors.textPrimary,
        ),
      ),
    );
  }
}

class _RoleOption extends StatelessWidget {
  const _RoleOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: isSelected
              ? context.customColors.brandPrimary
              : context.customColors.surfaceMuted,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? context.customColors.brandPrimary
                : Colors.transparent,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 22.sp,
              color: isSelected
                  ? Colors.white
                  : context.customColors.textPrimary,
            ),
            hGap4,
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: isSelected
                    ? Colors.white
                    : context.customColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
