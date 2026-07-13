import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_state.dart'
    hide Loading;
import 'package:hospedale_provider_app/features/auth/register/data/models/register_request_body.dart';
import 'package:hospedale_provider_app/features/auth/register/logic/register_cubit.dart';
import 'package:hospedale_provider_app/features/auth/register/logic/register_state.dart';
import 'package:hospedale_provider_app/features/auth/ui/widgets/social_auth_buttons.dart';
import 'package:hospedale_provider_app/core/database/user_cache_service.dart';
import 'package:intl/intl.dart' hide TextDirection;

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
  final _dobController = TextEditingController();
  final _addressController = TextEditingController();
  final _idNumberController = TextEditingController();

  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;
  bool _loadingLocation = false;
  String? _countryCode;

  final String _selectedRole = 'doctor';
  String _selectedGender = 'male';
  String _paymentMethod = 'cash';
  DateTime? _selectedDate;
  int _registrationStep = 0;
  double? _locationLat;
  double? _locationLng;

  bool get _isDoctor => _selectedRole == 'doctor';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _dobController.dispose();
    _addressController.dispose();
    _idNumberController.dispose();
    super.dispose();
  }

  RegisterRequestBody _buildRegisterBody({
    bool includePersonalDetails = false,
  }) {
    return RegisterRequestBody(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: "${_countryCode ?? ''}${_phoneController.text.trim()}",
      password: _passwordController.text,
      passwordConfirmation: _confirmPasswordController.text,
      role: 'doctor', // _selectedRole is always doctor in this app
      idNumber: _idNumberController.text.trim(),
      dateOfBirth: _dobController.text,
      gender: _selectedGender,
      address:
          includePersonalDetails && _addressController.text.trim().isNotEmpty
          ? _addressController.text.trim()
          : null,
      latitude: includePersonalDetails ? _locationLat : null,
      longitude: includePersonalDetails ? _locationLng : null,
      paymentMethod: includePersonalDetails ? _paymentMethod : null,
    );
  }

  void _submitRegister({required bool includePersonalDetails}) {
    context.read<RegisterCubit>().register(
      _buildRegisterBody(includePersonalDetails: includePersonalDetails),
    );
  }

  Future<void> _useCurrentLocation() async {
    setState(() => _loadingLocation = true);
    try {
      final location = await LocationService().getLocation();
      if (!mounted) return;
      setState(() {
        _locationLat = location.latitude;
        _locationLng = location.longitude;
        _loadingLocation = false;
      });
      AppHelper.showToast(context.tr.location_saved);
    } on Exception catch (_) {
      if (!mounted) return;
      setState(() => _loadingLocation = false);
      AppHelper.showToast(
        context.tr.failed_to_select_location,
        isError: true,
      );
    }
  }

  void _onContinueOrRegister() {
    if (!_formKey.currentState!.validate()) return;
    if (_registrationStep == 0 && _isDoctor) {
      setState(() => _registrationStep = 1);
      return;
    }
    _submitRegister(includePersonalDetails: _registrationStep == 1);
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime(1990),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryColor,
              onSurface: AppColors.primaryColor,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _dobController.text = DateFormat('yyyy-MM-dd', 'en').format(picked);
      });
    }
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
                  if (user.role?.toLowerCase() != 'doctor') {
                    final isAr =
                        Localizations.localeOf(context).languageCode == 'ar';
                    final msg = isAr
                        ? "هذا التطبيق مخصص للأطباء فقط."
                        : "This app is only for doctors.";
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
            icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
            onPressed: () {
              if (_registrationStep > 0) {
                setState(() => _registrationStep = 0);
              } else {
                Navigator.pop(context);
              }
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
                  ),
                  hGap20,
                  Text(
                    _registrationStep == 0
                        ? context.tr.register_account
                        : context.tr.register_location_payment_title,
                    style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                      fontSize: 22.sp,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  hGap10,
                  Text(
                    _registrationStep == 0
                        ? context.tr.join_network
                        : context.tr.register_location_payment_subtitle,
                    style: CustomTextStyle.kGreyTextStyle.copyWith(
                      fontSize: 12.sp,
                      height: 1.5,
                    ),
                  ),
                  if (_registrationStep == 0) ...[
                    hGap12,
                    Container(
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F4F7),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.verified_user,
                            color: AppColors.primaryColor,
                            size: 20.sp,
                          ),
                          wGap12,
                          Expanded(
                            child: Text(
                              context.tr.why_need_this,
                              style: CustomTextStyle.kGreyTextStyle.copyWith(
                                fontSize: 11.sp,
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w500,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    hGap12,
                    Text(
                      context.tr.register_complete_later_hint,
                      style: CustomTextStyle.kGreyTextStyle.copyWith(
                        fontSize: 11.sp,
                        color: const Color(0xFF64748B),
                        height: 1.4,
                      ),
                    ),
                  ],
                  hGap20,
                  if (_registrationStep == 0)
                    ..._buildAccountStepFields(context),
                  if (_registrationStep == 1)
                    ..._buildLocationPaymentStep(context),
                  hGap24,
                  BlocBuilder<RegisterCubit, RegisterState>(
                    builder: (context, state) {
                      return Column(
                        children: [
                          CustomButton(
                            condition: state is! Loading,
                            stream: Stream.value(true),
                            label: _registrationStep == 0 && _isDoctor
                                ? context.tr.continueBtn
                                : context.tr.create_account,
                            onPressed: _onContinueOrRegister,
                            textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
                              color: Colors.white,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (_registrationStep == 1) ...[
                            hGap12,
                            TextButton(
                              onPressed: state is Loading
                                  ? null
                                  : () => _submitRegister(
                                      includePersonalDetails: false,
                                    ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    context.tr.skip,
                                    style: CustomTextStyle
                                        .kBlack700BoldTextStyle
                                        .copyWith(
                                          fontSize: 18.sp,
                                          color: AppColors.primaryColor,
                                        ),
                                  ),
                                  wGap8,
                                  Transform.flip(
                                    flipX:
                                        Directionality.of(context) ==
                                        TextDirection.rtl,
                                    child: Icon(
                                      FontAwesomeIcons.angleRight,
                                      color: AppColors.primaryColor,
                                      size: 20.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                  if (_registrationStep == 0) ...[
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
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    hGap20,
                    Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Text(
                            context.tr.or_continue_with,
                            style: CustomTextStyle.kGreyTextStyle.copyWith(
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                    hGap20,
                    SocialAuthButtons(
                      appleLabel: context.tr.sign_up_apple,
                      googleLabel: context.tr.sign_up_google,
                      appleFirst: false,
                    ),
                  ],
                  hGap24,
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
          if (value == null || value.isEmpty)
            return context.tr.please_enter_name;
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
          if (value == null || value.isEmpty)
            return context.tr.please_enter_email;
          if (!AppRegExp.emailRegExp.hasMatch(value))
            return context.tr.please_enter_valid_email;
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
          if (value == null || value.isEmpty)
            return context.tr.please_enter_phone;
          return null;
        },
      ),
      hGap12,
      _FieldLabel(label: context.tr.id_number),
      CustomFormField(
        controller: _idNumberController,
        hint: "123456789",
        keyboardType: TextInputType.number,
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
      /*hGap12,
      _FieldLabel(label: context.tr.role),
      Row(
        children: [
          Expanded(
            child: _SelectionCard(
              label: context.tr.doctor,
              isSelected: _selectedRole == 'doctor',
              onTap: () => setState(() => _selectedRole = 'doctor'),
              icon: Icons.person_outline,
            ),
          ),
          wGap12,
          Expanded(
            child: _SelectionCard(
              label: context.tr.doctor,
              isSelected: _selectedRole == 'doctor',
              onTap: () => setState(() => _selectedRole = 'doctor'),
              icon: Icons.medical_services_outlined,
            ),
          ),
        ],
      ),*/
      hGap12,
      _FieldLabel(label: context.tr.gender),
      Row(
        children: [
          Expanded(
            child: _SelectionCard(
              label: context.tr.male,
              isSelected: _selectedGender == 'male',
              onTap: () => setState(() => _selectedGender = 'male'),
              icon: Icons.male,
            ),
          ),
          wGap12,
          Expanded(
            child: _SelectionCard(
              label: context.tr.female,
              isSelected: _selectedGender == 'female',
              onTap: () => setState(() => _selectedGender = 'female'),
              icon: Icons.female,
            ),
          ),
        ],
      ),
      hGap12,
      _FieldLabel(label: context.tr.date_of_birth),
      GestureDetector(
        onTap: () => _selectDate(context),
        child: AbsorbPointer(
          child: CustomFormField(
            controller: _dobController,
            hint: "YYYY-MM-DD",
            preIcon: Icon(
              Icons.calendar_today_outlined,
              color: AppColors.grey.shade400,
              size: 20.sp,
            ),
            validator: (value) {
              if (value == null || value.isEmpty) return context.tr.select_date;
              return null;
            },
          ),
        ),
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
          if (value == null || value.isEmpty)
            return context.tr.please_enter_password;
          if (value.length < 8)
            return context.tr.password_must_be_at_least_8_characters;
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
          if (value == null || value.isEmpty)
            return context.tr.please_confirm_password;
          if (value != _passwordController.text)
            return context.tr.passwords_dont_match;
          return null;
        },
      ),
    ];
  }

  List<Widget> _buildLocationPaymentStep(BuildContext context) {
    return [
      _FieldLabel(label: context.tr.address),
      CustomFormField(
        controller: _addressController,
        hint: context.tr.address,
        preIcon: Icon(
          Icons.home_outlined,
          color: AppColors.grey.shade400,
          size: 20.sp,
        ),
      ),
      hGap12,
      OutlinedButton.icon(
        onPressed: _loadingLocation ? null : _useCurrentLocation,
        icon: _loadingLocation
            ? SizedBox(
                width: 18.w,
                height: 18.w,
                child: const CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(Icons.my_location, size: 20.sp),
        label: Text(
          _locationLat != null && _locationLng != null
              ? '${context.tr.my_current_location} ✓'
              : context.tr.my_current_location,
          style: TextStyle(fontSize: 13.sp),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryColor,
          side: const BorderSide(color: AppColors.primaryColor),
          padding: EdgeInsets.symmetric(vertical: 14.h),
          minimumSize: Size(double.infinity, 48.h),
        ),
      ),
      hGap16,
      _FieldLabel(label: context.tr.payment_method),
      Row(
        children: [
          Expanded(
            child: _SelectionCard(
              label: context.tr.cash_method,
              isSelected: _paymentMethod == 'cash',
              onTap: () => setState(() => _paymentMethod = 'cash'),
              icon: Icons.payments_outlined,
            ),
          ),
          wGap12,
          Expanded(
            child: _SelectionCard(
              label: context.tr.card_method,
              isSelected: _paymentMethod == 'card',
              onTap: () => setState(() => _paymentMethod = 'card'),
              icon: Icons.credit_card,
            ),
          ),
        ],
      ),
    ];
  }
}

class _SelectionCard extends StatelessWidget {
  const _SelectionCard({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.icon,
  });
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor.withValues(alpha: 0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : AppColors.grey.shade200,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 20.sp,
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.grey.shade400,
            ),
            wGap8,
            Text(
              label,
              style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                fontSize: 12.sp,
                color: isSelected
                    ? AppColors.primaryColor
                    : AppColors.grey.shade600,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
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
          color: AppColors.primaryColor,
        ),
      ),
    );
  }
}
