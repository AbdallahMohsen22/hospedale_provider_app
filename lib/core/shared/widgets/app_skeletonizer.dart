import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Theme-aware wrapper around [Skeletonizer] used for every "first load"
/// state in the app - build the same widget tree you'd show once data
/// arrives (with placeholder strings/values), wrap it in this, and pass
/// [enabled] from the cubit's loading flag. Skeletonizer automatically
/// shades every Text/Icon/Container-shaped node into a shimmering bone, so
/// the loading state has the same layout and dimensions as the real
/// content instead of a generic centered spinner.
///
/// Example:
/// ```dart
/// AppSkeletonizer(
///   enabled: state.isLoading,
///   child: _buildAssignmentCard(state.data ?? AssignmentModel.placeholder()),
/// )
/// ```
class AppSkeletonizer extends StatelessWidget {
  const AppSkeletonizer({
    required this.enabled,
    required this.child,
    super.key,
  });

  final bool enabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.customColors;
    return Skeletonizer(
      enabled: enabled,
      effect: ShimmerEffect(
        baseColor: colors.skeletonBase,
        highlightColor: colors.skeletonHighlight,
        duration: const Duration(milliseconds: 1200),
      ),
      child: child,
    );
  }
}

/// A single skeleton "card" shaped like this app's list items - a compact
/// building block for screens that show N repeated cards while loading
/// (assignment lists, activity feeds, etc.) without needing real data.
class AppSkeletonCard extends StatelessWidget {
  const AppSkeletonCard({
    super.key,
    this.height = 88,
    this.margin,
  });

  final double height;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return AppSkeletonizer(
      enabled: true,
      child: Container(
        height: height.h,
        margin: margin,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Bone.circle(size: 40.r),
            wGap12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Bone.text(words: 2),
                  hGap8,
                  const Bone.text(words: 3),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
