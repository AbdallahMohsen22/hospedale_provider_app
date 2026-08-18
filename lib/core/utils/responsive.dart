import 'package:flutter/material.dart';

/// Breakpoints and layout helpers for tablet/desktop/web viewports.
///
/// The app is designed mobile-first (see [flutter_screenutil] for density
/// scaling); these helpers only kick in on wider viewports so phone layouts
/// are completely unaffected.
class Responsive {
  Responsive._();

  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 1024;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktopBreakpoint;
}

/// Wraps a screen's scrollable body so it stays a comfortable phone-width
/// column and centers itself on tablet/desktop/web instead of stretching
/// edge-to-edge.
class ResponsiveScaffoldBody extends StatelessWidget {
  const ResponsiveScaffoldBody({
    required this.child,
    this.maxWidth = 480,
    super.key,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    if (!Responsive.isTablet(context)) return child;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
