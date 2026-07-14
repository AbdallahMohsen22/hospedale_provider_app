import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_state.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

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

        final appleButton = _SocialAuthButton(
          label: appleLabel,
          icon: Icons.apple,
          onPressed: isLoading
              ? null
              : () => context.read<LoginCubit>().loginWithApple(),
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        );

        final googleButton = _SocialAuthButton(
          label: googleLabel,
          icon: FontAwesomeIcons.google,
          onPressed: isLoading
              ? null
              : () => context.read<LoginCubit>().loginWithGoogle(),
          backgroundColor: Colors.white,
          foregroundColor: const Color.fromARGB(255, 0, 0, 0),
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
  final IconData icon;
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
          Icon(icon, size: 24.sp),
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
