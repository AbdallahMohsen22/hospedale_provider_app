import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_state.dart';

/// Google / Apple sign-in actions shared by login and register screens.
class SocialAuthButtons extends StatelessWidget {
  const SocialAuthButtons({
    required this.appleLabel,
    required this.googleLabel,
    this.appleFirst = true,
    super.key,
  });

  final String appleLabel;
  final String googleLabel;
  final bool appleFirst;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final isLoading = state is Loading;
        final showApple = !kIsWeb && (Platform.isIOS || Platform.isMacOS);

        final loginCubit = context.read<LoginCubit>();
        final appleButton = _SocialAuthButton(
          label: appleLabel,
          icon: Icon(Icons.apple, size: 24.sp),
          onPressed: isLoading
              ? null
              : () async {
                  final role = await _pickProviderRole(context);
                  if (role == null) return;
                  loginCubit.loginWithApple(role: role);
                },
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        );

        final googleButton = _SocialAuthButton(
          label: googleLabel,
          icon: FaIcon(FontAwesomeIcons.google, size: 24.sp),
          onPressed: isLoading
              ? null
              : () async {
                  final role = await _pickProviderRole(context);
                  if (role == null) return;
                  loginCubit.loginWithGoogle(role: role);
                },
          backgroundColor: context.customColors.surface,
          foregroundColor: context.customColors.textPrimary,
          showBorder: true,
        );

        return Column(
          children: [
            if (showApple && appleFirst) ...[
              appleButton,
              hGap12,
              googleButton,
            ] else ...[
              googleButton,
              if (showApple) ...[
                hGap12,
                appleButton,
              ],
            ],
          ],
        );
      },
    );
  }
}

/// Prompts for "doctor" or "nurse" before starting a Google/Apple sign-in.
/// The backend's login/{google,apple} endpoints auto-create an account the
/// first time a given identity is seen, defaulting to a non-provider role -
/// since this app is provider-only, the role has to be supplied up front or
/// a brand-new social sign-up gets rejected client-side with no way in.
Future<String?> _pickProviderRole(BuildContext context) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      return Container(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
        decoration: BoxDecoration(
          color: sheetContext.customColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: sheetContext.customColors.borderStrong,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),
            hGap20,
            Text(
              sheetContext.tr.i_am_a,
              style: CustomTextStyle.kBlack700BoldTextStyle.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: sheetContext.customColors.textPrimary,
              ),
            ),
            hGap16,
            Row(
              children: [
                Expanded(
                  child: _ProviderRoleOption(
                    label: sheetContext.tr.doctor,
                    icon: Icons.medical_services_outlined,
                    onTap: () => Navigator.pop(sheetContext, 'doctor'),
                  ),
                ),
                wGap12,
                Expanded(
                  child: _ProviderRoleOption(
                    label: sheetContext.tr.nurse,
                    icon: Icons.local_hospital_outlined,
                    onTap: () => Navigator.pop(sheetContext, 'nurse'),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

class _ProviderRoleOption extends StatelessWidget {
  const _ProviderRoleOption({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: context.customColors.surfaceMuted,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: context.customColors.borderStrong),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 24.sp,
              color: context.customColors.brandPrimary,
            ),
            hGap8,
            Text(
              label,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialAuthButton extends StatelessWidget {
  const _SocialAuthButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    required this.backgroundColor,
    required this.foregroundColor,
    this.showBorder = false,
  });

  final String label;
  final Widget icon;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        disabledBackgroundColor: backgroundColor.withValues(alpha: 0.6),
        disabledForegroundColor: foregroundColor.withValues(alpha: 0.6),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: showBorder
              ? BorderSide(color: AppColors.grey.shade200)
              : BorderSide.none,
        ),
        minimumSize: Size(double.infinity, 48.h),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          wGap12,
          Text(
            label,
            style: CustomTextStyle.kBtnTextStyle.copyWith(
              color: foregroundColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
