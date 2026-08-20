import 'package:flutter/material.dart';

/// Semantic color roles used throughout the doctor-facing screens. Every
/// screen previously hardcoded these as raw `Color(0xFFxxxxxx)` literals
/// (1200+ call sites across 50 files) instead of reading them from the
/// theme, so light/dark mode had no way to reach them. Access via
/// `context.customColors.<role>` (see [ThemeContextExtensions]).
class CustomColors {
  const CustomColors._({
    required this.scaffoldBackground,
    required this.surface,
    required this.surfaceMuted,
    required this.border,
    required this.borderStrong,
    required this.textPrimary,
    required this.brandPrimary,
    required this.onBrandPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.hintDisabled,
    required this.accentBlue,
    required this.accentBlueBg,
    required this.danger,
    required this.dangerStrong,
    required this.dangerBg,
    required this.success,
    required this.successBg,
    required this.warning,
    required this.warningBg,
    required this.purple,
    required this.purpleBg,
    required this.errorColor,
    required this.black,
    required this.onPrimary,
    required this.onSecondary,
    required this.onPrimaryVariant,
    required this.skeletonBase,
    required this.skeletonHighlight,
  });

  factory CustomColors._light() {
    return const CustomColors._(
      scaffoldBackground: Color(0xFFF8FAFC),
      surface: Color(0xFFFFFFFF),
      surfaceMuted: Color(0xFFF1F5F9),
      border: Color(0xFFF1F5F9),
      borderStrong: Color(0xFFE2E8F0),
      textPrimary: Color(0xFF13354E),
      brandPrimary: Color(0xFF13354E),
      onBrandPrimary: Color(0xFFFFFFFF),
      textSecondary: Color(0xFF64748B),
      textMuted: Color(0xFF94A3B8),
      hintDisabled: Color(0xFFCBD5E1),
      accentBlue: Color(0xFF2563EB),
      accentBlueBg: Color(0xFFEFF6FF),
      danger: Color(0xFFEF4444),
      dangerStrong: Color(0xFFDC2626),
      dangerBg: Color(0xFFFEF2F2),
      success: Color(0xFF16A34A),
      successBg: Color(0xFFDCFCE7),
      warning: Color(0xFFD97706),
      warningBg: Color(0xFFFEF3C7),
      purple: Color(0xFF7C3AED),
      purpleBg: Color(0xFFF5F3FF),
      errorColor: Color(0xFFEF4444),
      black: Color(0xFF13354E),
      onPrimary: Color(0xFFFFFFFF),
      onSecondary: Color(0xFFD09B28),
      onPrimaryVariant: Color(0xFFEBEBF5),
      skeletonBase: Color(0xFFEDF1F5),
      skeletonHighlight: Color(0xFFFFFFFF),
    );
  }

  factory CustomColors._dark() {
    return const CustomColors._(
      scaffoldBackground: Color(0xFF0B1420),
      surface: Color(0xFF141E2B),
      surfaceMuted: Color(0xFF1C2836),
      border: Color(0xFF1C2836),
      borderStrong: Color(0xFF2B3B4E),
      textPrimary: Color(0xFFEAF2FA),
      brandPrimary: Color(0xFF3B7CA6),
      onBrandPrimary: Color(0xFFFFFFFF),
      textSecondary: Color(0xFF9FB0C3),
      textMuted: Color(0xFF6E7F92),
      hintDisabled: Color(0xFF3A4759),
      accentBlue: Color(0xFF5B9BF5),
      accentBlueBg: Color(0xFF16273D),
      danger: Color(0xFFF87171),
      dangerStrong: Color(0xFFEF4444),
      dangerBg: Color(0xFF3A1414),
      success: Color(0xFF4ADE80),
      successBg: Color(0xFF15321F),
      warning: Color(0xFFFBBF24),
      warningBg: Color(0xFF3A2E10),
      purple: Color(0xFFA78BFA),
      purpleBg: Color(0xFF241C3B),
      errorColor: Color(0xFFF87171),
      black: Color(0xFFEAF2FA),
      onPrimary: Color(0xFFFFFFFF),
      onSecondary: Color(0xFFD09B28),
      onPrimaryVariant: Color(0xFFEBEBF5),
      skeletonBase: Color(0xFF1E2A38),
      skeletonHighlight: Color(0xFF2E3F52),
    );
  }

  /// Page background (was `Color(0xFFF8FAFC)`).
  final Color scaffoldBackground;

  /// Card / sheet / app bar surfaces (was `Colors.white`).
  final Color surface;

  /// Subtle fills - icon chips, disabled rows (was `Color(0xFFF1F5F9)`).
  final Color surfaceMuted;

  /// Hairline borders/dividers (was `Color(0xFFF1F5F9)` used as a border).
  final Color border;

  /// More visible borders - inputs, outlined buttons (was `Color(0xFFE2E8F0)`).
  final Color borderStrong;

  /// Primary text/icon color (was `Color(0xFF13354E)` used as foreground).
  final Color textPrimary;

  /// Brand fills - buttons, active chips, banners (was `Color(0xFF13354E)`
  /// used as a background).
  final Color brandPrimary;

  /// Foreground content placed on top of [brandPrimary].
  final Color onBrandPrimary;

  /// Secondary text (was `Color(0xFF64748B)`).
  final Color textSecondary;

  /// Muted text/icons - timestamps, hints (was `Color(0xFF94A3B8)`).
  final Color textMuted;

  /// Placeholder/disabled text (was `Color(0xFFCBD5E1)`).
  final Color hintDisabled;

  /// Links, selected states, progress (was `Color(0xFF2563EB)`).
  final Color accentBlue;

  /// Background for [accentBlue] banners/badges.
  final Color accentBlueBg;

  /// Destructive/urgent (was `Color(0xFFEF4444)` / `Color(0xFFDC2626)` /
  /// `Color(0xFFE11D48)`).
  final Color danger;

  /// A stronger destructive shade for emphasis.
  final Color dangerStrong;

  /// Background for [danger] banners/badges.
  final Color dangerBg;

  /// Positive/success (was `Color(0xFF10B981)` / `Color(0xFF16A34A)` /
  /// `Color(0xFF15803D)`).
  final Color success;

  /// Background for [success] banners/badges.
  final Color successBg;

  /// Warning/caution (was `Color(0xFFD97706)` / `Color(0xFFF59E0B)`).
  final Color warning;

  /// Background for [warning] banners/badges.
  final Color warningBg;

  /// AI/insight accent (was `Color(0xFF7C3AED)` / `Color(0xFF6366F1)`).
  final Color purple;

  /// Background for [purple] banners/badges.
  final Color purpleBg;

  /// Legacy aliases kept for the pre-existing (patient-app-era) shared
  /// widgets and onboarding screens that already read `context.customColors`
  /// before this token set was expanded - not used by the doctor screens.
  final Color errorColor;
  final Color black;
  final Color onPrimary;
  final Color onSecondary;
  final Color onPrimaryVariant;

  /// Base/highlight pair for skeleton-loading shimmer (see [AppSkeletonizer]).
  final Color skeletonBase;
  final Color skeletonHighlight;
}

extension CustomColorsExtension on ThemeData {
  CustomColors get customColors {
    if (brightness == Brightness.dark) return CustomColors._dark();
    return CustomColors._light();
  }
}
