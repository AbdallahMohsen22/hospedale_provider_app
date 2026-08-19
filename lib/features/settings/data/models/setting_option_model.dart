import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:hospedale_provider_app/core/constants/cache_constants.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/database/user_cache_service.dart';
import 'package:hospedale_provider_app/core/helpers/cache_helper.dart';
import 'package:hospedale_provider_app/cubits/language_cubit/language_cubit.dart';
import 'package:hospedale_provider_app/features/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/settings/logic/delete_account_cubit.dart';
import 'package:hospedale_provider_app/features/settings/logic/delete_account_state.dart';

class SettingOption {
  const SettingOption({
    required this.title,
    required this.icon,
    required this.onTap,
    this.subtitle,
    this.trailing,
    this.iconColor,
    this.textColor,
  });
  final String title;
  final String? subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final Widget? trailing;
  final Color? iconColor;
  final Color? textColor;
}

class SettingCategory {
  const SettingCategory({required this.title, required this.options});
  final String title;
  final List<SettingOption> options;
}

List<SettingCategory> getSettingsCategories(BuildContext context) {
  final languageCubit = context.read<LanguageCubit>();
  final currentLocale = languageCubit.state.locale;
  final currentLangCode = currentLocale.languageCode;
  final isDarkMode = context.watch<ThemeCubit>().state == ThemeMode.dark;

  String currentLanguageName;
  if (currentLangCode == 'ar') {
    currentLanguageName = "العربية";
  } else if (currentLangCode == 'he') {
    currentLanguageName = "עברית";
  } else {
    currentLanguageName = "English (US)";
  }

  return [
    SettingCategory(
      title: context.tr.account,
      options: [
        SettingOption(
          title: context.tr.personal_info,
          subtitle: context.tr.personal_info_subtitle,
          icon: Icons.person_outline,
          onTap: () => context.pushNamed(editProfilePageRoute),
        ),
      ],
    ),
    SettingCategory(
      title: context.tr.preferences,
      options: [
        SettingOption(
          title: context.tr.dark_mode,
          icon: Icons.nightlight_outlined,
          onTap: () => context.read<ThemeCubit>().updateTheme(
            isDarkMode ? ThemeMode.light : ThemeMode.dark,
          ),
          trailing: Transform.scale(
            scale: 0.8,
            child: Switch(
              value: isDarkMode,
              onChanged: (v) => context.read<ThemeCubit>().updateTheme(
                v ? ThemeMode.dark : ThemeMode.light,
              ),
              activeThumbColor: AppColors.primaryColor,
            ),
          ),
        ),
        SettingOption(
          title: context.tr.notifications,
          subtitle: context.tr.enabled,
          icon: Icons.notifications_none,
          onTap: () => context.pushNamed(notificationsPageRoute),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "${context.tr.enabled} ",
                style: TextStyle(
                  color: context.customColors.textMuted,
                  fontSize: 12.sp,
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: context.customColors.textMuted,
                size: 18.sp,
              ),
            ],
          ),
        ),
        SettingOption(
          title: context.tr.language,
          subtitle: currentLanguageName,
          icon: Icons.language,
          onTap: () => _showLanguageBottomSheet(context),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "$currentLanguageName ",
                style: TextStyle(
                  color: context.customColors.textMuted,
                  fontSize: 12.sp,
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: context.customColors.textMuted,
                size: 18.sp,
              ),
            ],
          ),
        ),
      ],
    ),
    SettingCategory(
      title: context.tr.security,
      options: [
        SettingOption(
          title: context.tr.privacy_data,
          icon: Icons.lock_outline,
          onTap: () => context.pushNamed(privacyPolicyPageRoute),
        ),
        SettingOption(
          title: context.tr.logout,
          icon: Icons.logout,
          iconColor: context.customColors.dangerStrong,
          textColor: context.customColors.dangerStrong,
          onTap: () async {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(context.tr.logout),
                content: Text(context.tr.logout_confirm),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(context.tr.cancel),
                  ),
                  TextButton(
                    onPressed: () async {
                      // Best-effort server-side logout - local session is
                      // always cleared below regardless of the outcome.
                      try {
                        await GetIt.instance<SettingsRepo>().logout();
                      } catch (_) {}

                      // Clear all saved data
                      await CacheHelper.removeData(CacheConstants.rememberMe);
                      await CacheHelper.removeSecuredData(
                        CacheConstants.userAccessTokenKey,
                      );
                      await CacheHelper.removeSecuredData(
                        CacheConstants.refreshTokenKey,
                      );
                      await UserCacheService.deleteUser();

                      // Clear Dio headers
                      DioFactory.clearTokenFromHeader();

                      if (context.mounted) {
                        context.pushNamedAndRemoveUntil(
                          loginPageRoute,
                          predicate: (route) => false,
                        );
                      }
                    },
                    child: Text(
                      context.tr.logout,
                      style: TextStyle(color: context.customColors.danger),
                    ),
                  ),
                ],
              ),
            );
          },
        ),

        /// delete account
        SettingOption(
          title: context.tr.delete_account,
          icon: Icons.delete,
          iconColor: context.customColors.dangerStrong,
          textColor: context.customColors.dangerStrong,
          onTap: () => _showDeleteAccountDialog(context),
        ),
      ],
    ),
  ];
}

void _showDeleteAccountDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (dialogContext) => BlocProvider(
      create: (_) => GetIt.instance<DeleteAccountCubit>(),
      child: BlocConsumer<DeleteAccountCubit, DeleteAccountState>(
        listener: (listenerContext, state) async {
          state.whenOrNull(
            success: () async {
              // Clear all saved data after server confirms deletion
              await CacheHelper.removeData(CacheConstants.rememberMe);
              await CacheHelper.removeSecuredData(
                CacheConstants.userAccessTokenKey,
              );
              await CacheHelper.removeSecuredData(
                CacheConstants.refreshTokenKey,
              );
              await UserCacheService.deleteUser();

              // Clear Dio headers
              DioFactory.clearTokenFromHeader();

              if (listenerContext.mounted) {
                Navigator.of(listenerContext).pop(); // close dialog
              }
              if (context.mounted) {
                context.pushNamedAndRemoveUntil(
                  loginPageRoute,
                  predicate: (route) => false,
                );
              }
            },
            error: (message) {
              if (listenerContext.mounted) {
                Navigator.of(listenerContext).pop(); // close dialog
              }
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                    backgroundColor: context.customColors.dangerStrong,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
          );
        },
        builder: (builderContext, state) {
          final isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            title: Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: builderContext.customColors.dangerStrong,
                ),
                SizedBox(width: 8.w),
                Text(
                  context.tr.delete_account,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: builderContext.customColors.dangerStrong,
                  ),
                ),
              ],
            ),
            content: Text(
              context.tr.delete_account_desc,
              style: TextStyle(
                fontSize: 13.sp,
                color: builderContext.customColors.textSecondary,
                height: 1.5,
              ),
            ),
            actions: [
              TextButton(
                onPressed: isLoading
                    ? null
                    : () => Navigator.of(builderContext).pop(),
                child: Text(
                  context.tr.cancel,
                  style: TextStyle(
                    color: builderContext.customColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              TextButton(
                onPressed: isLoading
                    ? null
                    : () => builderContext
                          .read<DeleteAccountCubit>()
                          .deleteAccount(),
                child: isLoading
                    ? SizedBox(
                        width: 18.r,
                        height: 18.r,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: builderContext.customColors.dangerStrong,
                        ),
                      )
                    : Text(
                        context.tr.confirm,
                        style: TextStyle(
                          color: builderContext.customColors.dangerStrong,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

void _showLanguageBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: context.customColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr.language,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            hGap24,
            _buildLanguageItem(
              context,
              title: "English",
              subtitle: "English (US)",
              locale: const Locale('en'),
            ),
            hGap16,
            _buildLanguageItem(
              context,
              title: "العربية",
              subtitle: "Arabic",
              locale: const Locale('ar'),
            ),
            hGap16,
            _buildLanguageItem(
              context,
              title: "עברית",
              subtitle: "Hebrew",
              locale: const Locale('he'),
            ),
            hGap24,
          ],
        ),
      );
    },
  );
}

Widget _buildLanguageItem(
  BuildContext context, {
  required String title,
  required String subtitle,
  required Locale locale,
}) {
  final isSelected =
      context.read<LanguageCubit>().state.locale.languageCode ==
      locale.languageCode;

  return InkWell(
    onTap: () {
      context.read<LanguageCubit>().setLanguage(locale);
      Navigator.pop(context);
    },
    borderRadius: BorderRadius.circular(12.r),
    child: Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected
              ? context.customColors.brandPrimary
              : context.customColors.borderStrong,
          width: isSelected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12.r),
        color: isSelected
            ? context.customColors.brandPrimary.withValues(alpha: 0.05)
            : Colors.transparent,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          if (isSelected)
            Icon(Icons.check_circle, color: context.customColors.textPrimary),
        ],
      ),
    ),
  );
}
