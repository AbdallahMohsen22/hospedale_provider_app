import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/recent_activity_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/recent_activity_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/recent_activity_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

class RecentActivityListView extends StatefulWidget {
  const RecentActivityListView({super.key});

  @override
  State<RecentActivityListView> createState() => _RecentActivityListViewState();
}

class _RecentActivityListViewState extends State<RecentActivityListView> {
  @override
  void initState() {
    super.initState();
    context.read<RecentActivityCubit>().getRecentActivity();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.recent_activity_title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: context.customColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<RecentActivityCubit, RecentActivityState>(
        builder: (context, state) {
          if (state.isLoading && state.items.isEmpty) {
            return _buildSkeleton();
          }
          if (state.items.isEmpty) {
            return Center(
              child: Text(
                context.tr.no_recent_activity,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: context.customColors.textMuted,
                ),
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () =>
                context.read<RecentActivityCubit>().getRecentActivity(),
            color: context.customColors.brandPrimary,
            child: ResponsiveScaffoldBody(
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(16.r),
                itemCount: state.items.length,
                separatorBuilder: (context, index) => hGap12,
                itemBuilder: (context, index) =>
                    RecentActivityCard(item: state.items[index]),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSkeleton() {
    return AppSkeletonizer(
      enabled: true,
      child: ResponsiveScaffoldBody(
        child: ListView.separated(
          padding: EdgeInsets.all(16.r),
          itemCount: 8,
          separatorBuilder: (context, index) => hGap12,
          itemBuilder: (context, index) => _buildSkeletonRow(context),
        ),
      ),
    );
  }

  // Mirrors RecentActivityCard's own layout (icon chip + two text lines +
  // trailing time) instead of reusing AppSkeletonCard, whose fixed internal
  // icon/text sizing doesn't fit this row's more compact height.
  Widget _buildSkeletonRow(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Bone.circle(size: 34.r),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Bone.text(width: 140, fontSize: 13),
                hGap6,
                const Bone.text(width: 100, fontSize: 11.5),
              ],
            ),
          ),
          wGap8,
          const Bone.text(width: 40, fontSize: 10),
        ],
      ),
    );
  }
}

/// One activity row, shared by the home summary and this full list -
/// picks a status/type-appropriate icon since the backend now returns a
/// real `type` field instead of just a free-text sentence.
class RecentActivityCard extends StatelessWidget {
  const RecentActivityCard({required this.item, super.key});
  final RecentActivityItem item;

  (IconData, Color, Color) _iconFor(BuildContext context) {
    switch (item.type) {
      case 'review':
        return (
          Icons.star_rounded,
          context.customColors.warning,
          context.customColors.warningBg,
        );
      case 'visit_completed':
        return (
          Icons.check_circle_outline,
          context.customColors.success,
          context.customColors.successBg,
        );
      case 'visit_cancelled':
        return (
          Icons.cancel_outlined,
          context.customColors.danger,
          context.customColors.dangerBg,
        );
      case 'emr_condition':
        return (
          Icons.description_outlined,
          context.customColors.accentBlue,
          context.customColors.accentBlueBg,
        );
      default:
        return (
          Icons.circle_notifications_outlined,
          context.customColors.textMuted,
          context.customColors.surfaceMuted,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final title = item.localizedTitle(locale);
    final description = item.localizedDescription(locale);
    final (icon, iconColor, iconBg) = _iconFor(context);
    final amount = item.amount;

    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 18.sp),
          ),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textPrimary,
                  ),
                ),
                if (description != null && description.isNotEmpty) ...[
                  hGap2,
                  Text(
                    description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5.sp,
                      color: context.customColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          wGap8,
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (item.time != null)
                Text(
                  item.time!.stringFormat(DateFormatType.timeAgo),
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              if (amount != null && amount > 0) ...[
                hGap4,
                Text(
                  '+${amount.toStringAsFixed(0)} ${context.tr.nis_currency}',
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.success,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
