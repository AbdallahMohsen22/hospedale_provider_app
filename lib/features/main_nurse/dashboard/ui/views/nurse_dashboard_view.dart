import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_state.dart';
import 'package:hospedale_provider_app/features/main_nurse/dashboard/data/models/nurse_dashboard_stats_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/dashboard/logic/nurse_dashboard_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/dashboard/logic/nurse_dashboard_state.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_state.dart';

class NurseDashboardView extends StatefulWidget {
  const NurseDashboardView({super.key, this.onNavigateToTab});
  final void Function(int tabIndex)? onNavigateToTab;
  @override
  State<NurseDashboardView> createState() => _NurseDashboardViewState();
}

class _NurseDashboardViewState extends State<NurseDashboardView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      body: SafeArea(
        child: ResponsiveScaffoldBody(
          child: BlocBuilder<NurseDashboardCubit, NurseDashboardState>(
            builder: (context, state) {
              final isLoading = state.maybeWhen(
                success: (_) => false,
                error: (_) => false,
                orElse: () => true,
              );
              final stats = state.maybeWhen(
                success: (stats) => stats,
                orElse: NurseDashboardStatsData.new,
              );
              return AppSkeletonizer(
                enabled: isLoading,
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(context, stats),
                      hGap20,
                      ..._buildTileCards(context, stats),
                      hGap20,
                      _buildMetricsGrid(context, stats),
                      if (_buildNextVisitCard(context, stats.nextVisit)
                          case final nextVisitCard?) ...[
                        hGap16,
                        nextVisitCard,
                      ],
                      hGap100,
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, NurseDashboardStatsData stats) {
    return Row(
      children: [
        BlocBuilder<UserCubit, UserState>(
          builder: (context, state) {
            final avatarUrl = state.maybeWhen(
              loaded: (user) => user.avatar,
              orElse: () => null,
            );
            return CircleAvatar(
              radius: 24.r,
              backgroundColor: context.customColors.accentBlueBg,
              backgroundImage: avatarUrl != null && avatarUrl.isNotEmpty
                  ? NetworkImage(avatarUrl)
                  : null,
              child: avatarUrl == null || avatarUrl.isEmpty
                  ? Icon(
                      Icons.person_rounded,
                      color: context.customColors.accentBlue,
                    )
                  : null,
            );
          },
        ),
        wGap12,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.app_brand_name,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.customColors.textSecondary,
                ),
              ),
              BlocBuilder<UserCubit, UserState>(
                builder: (context, state) {
                  final name = state.maybeWhen(
                    loaded: (user) => user.name,
                    orElse: () => null,
                  );
                  // Prefer the live UserCubit name (synced immediately by
                  // Edit Profile on save) over the dashboard-stats snapshot,
                  // which is only fetched once per session and can go stale.
                  final greetingName = (name != null && name.isNotEmpty)
                      ? name
                      : (stats.nurseName ?? '');
                  return Text(
                    greetingName,

                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: context.customColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  );
                },
              ),
              if (stats.nurseRole != null && stats.nurseRole!.isNotEmpty) ...[
                SizedBox(height: 2.h),
                Text(
                  stats.nurseRole!,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.customColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
        BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
            final hasUnread = state.maybeWhen(
              getNotificationsSuccess: (notifications) =>
                  notifications.any((n) => n.readAt == null),
              orElse: () => false,
            );
            return Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  onPressed: () => context.pushNamed(notificationsPageRoute),
                  icon: Icon(
                    Icons.notifications_none_rounded,
                    color: context.customColors.textPrimary,
                  ),
                ),
                if (hasUnread)
                  Positioned(
                    right: 8.w,
                    top: 8.h,
                    child: Container(
                      width: 8.w,
                      height: 8.w,
                      decoration: BoxDecoration(
                        color: context.customColors.danger,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  static const _tabIndexByKey = {
    'waiting_for_visit': 2,
    'visits': 1,
    'patient_file': 3,
  };

  List<Widget> _buildTileCards(
    BuildContext context,
    NurseDashboardStatsData stats,
  ) {
    final tiles = stats.tiles;
    if (tiles == null || tiles.isEmpty) {
      return [
        _buildNavCard(
          context,
          icon: Icons.assignment_late_rounded,
          title: context.tr.waiting_for_visit_label,
          subtitle: context.tr.stat_not_available,
          onTap: () => widget.onNavigateToTab?.call(2),
        ),
        hGap12,
        _buildNavCard(
          context,
          icon: Icons.directions_run_rounded,
          title: context.tr.nurse_visits_tab,
          subtitle: context.tr.todays_schedule_label,
          onTap: () => widget.onNavigateToTab?.call(1),
        ),
        hGap12,
        _buildNavCard(
          context,
          icon: Icons.folder_shared_rounded,
          title: context.tr.patient_file_label,
          subtitle: context.tr.search_records_label,
          onTap: () => widget.onNavigateToTab?.call(3),
        ),
      ];
    }
    final cards = <Widget>[];
    for (var i = 0; i < tiles.length; i++) {
      final tile = tiles[i];
      final tabIndex = _tabIndexByKey[tile.key];
      cards.add(
        _buildNavCard(
          context,
          icon: _iconForTileKey(tile.icon ?? tile.key),
          title: _titleForTile(context, tile),
          subtitle: _subtitleForTile(context, tile),
          onTap: tabIndex != null
              ? () => widget.onNavigateToTab?.call(tabIndex)
              : null,
        ),
      );
      if (i != tiles.length - 1) cards.add(hGap12);
    }
    return cards;
  }

  // The backend's `tiles`/`bottom_metrics` arrays drive card layout
  // dynamically, but their title/subtitle/label text always comes back in
  // English regardless of Accept-Language. For the tile/metric keys this
  // app already ships copy for, render the localized string instead of the
  // raw backend text; unrecognized keys (future backend additions) still
  // fall back to whatever text the API sent rather than showing nothing.
  String _titleForTile(BuildContext context, NurseDashboardTile tile) {
    switch (tile.key) {
      case 'waiting_for_visit':
        return context.tr.waiting_for_visit_label;
      case 'visits':
        return context.tr.nurse_visits_tab;
      case 'patient_file':
        return context.tr.patient_file_label;
      default:
        return tile.title ?? '';
    }
  }

  String _subtitleForTile(BuildContext context, NurseDashboardTile tile) {
    switch (tile.key) {
      case 'waiting_for_visit':
        return tile.count != null
            ? "${tile.count} ${context.tr.patients}"
            : context.tr.stat_not_available;
      case 'visits':
        return context.tr.todays_schedule_label;
      case 'patient_file':
        return context.tr.search_records_label;
      default:
        return tile.subtitle ?? context.tr.stat_not_available;
    }
  }

  IconData _iconForTileKey(String? key) {
    switch (key) {
      case 'calendar-clock':
      case 'waiting_for_visit':
        return Icons.assignment_late_rounded;
      case 'calendar-user':
      case 'visits':
        return Icons.directions_run_rounded;
      case 'folder-id':
      case 'patient_file':
        return Icons.folder_shared_rounded;
      default:
        return Icons.dashboard_customize_rounded;
    }
  }

  Widget _buildNavCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return Material(
      color: context.customColors.brandPrimary,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Row(
            children: [
              Container(
                width: 44.w,
                height: 44.w,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 22.sp),
              ),
              wGap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.white.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ),
              if (onTap != null)
                Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.white.withValues(alpha: 0.75),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricsGrid(
    BuildContext context,
    NurseDashboardStatsData stats,
  ) {
    final chips = <Widget>[];

    final metrics = stats.bottomMetrics;
    if (metrics != null && metrics.isNotEmpty) {
      for (final metric in metrics) {
        final colors = _colorsForVariant(context, metric.variant);
        chips.add(
          _buildStatCard(
            context,
            icon: _iconForVariant(metric.variant),
            iconColor: colors.$1,
            iconBg: colors.$2,
            value: metric.count?.toString() ?? context.tr.stat_not_available,
            label: _labelForMetric(context, metric),
          ),
        );
      }
    } else {
      chips.add(
        _buildStatCard(
          context,
          icon: Icons.medical_services_rounded,
          iconColor: context.customColors.accentBlue,
          iconBg: context.customColors.accentBlueBg,
          value:
              stats.criticalCount?.toString() ?? context.tr.stat_not_available,
          label: context.tr.critical_label,
        ),
      );
      chips.add(
        _buildStatCard(
          context,
          icon: Icons.check_circle_rounded,
          iconColor: context.customColors.success,
          iconBg: context.customColors.successBg,
          value:
              stats.completedCount?.toString() ?? context.tr.stat_not_available,
          label: context.tr.completed_label,
        ),
      );
    }

    if (stats.pendingReportsCount != null) {
      chips.add(
        _buildStatCard(
          context,
          icon: Icons.description_outlined,
          iconColor: context.customColors.warning,
          iconBg: context.customColors.warningBg,
          value: stats.pendingReportsCount.toString(),
          label: context.tr.pending_reports_label,
        ),
      );
    }
    if (stats.urgentAlertsCount != null) {
      chips.add(
        _buildStatCard(
          context,
          icon: Icons.notification_important_rounded,
          iconColor: context.customColors.danger,
          iconBg: context.customColors.dangerBg,
          value: stats.urgentAlertsCount.toString(),
          label: context.tr.urgent_alerts_label,
        ),
      );
    }
    if (stats.activePatientsCount != null) {
      chips.add(
        _buildStatCard(
          context,
          icon: Icons.people_alt_rounded,
          iconColor: context.customColors.accentBlue,
          iconBg: context.customColors.accentBlueBg,
          value: stats.activePatientsCount.toString(),
          label: context.tr.active_patients_label,
        ),
      );
    }
    if (stats.patientFilesCount != null) {
      chips.add(
        _buildStatCard(
          context,
          icon: Icons.folder_copy_rounded,
          iconColor: context.customColors.accentBlue,
          iconBg: context.customColors.accentBlueBg,
          value: stats.patientFilesCount.toString(),
          label: context.tr.patient_files_label,
        ),
      );
    }
    if (stats.completedVisitsCount != null) {
      chips.add(
        _buildStatCard(
          context,
          icon: Icons.task_alt_rounded,
          iconColor: context.customColors.success,
          iconBg: context.customColors.successBg,
          value: stats.completedVisitsCount.toString(),
          label: context.tr.completed_visits_label,
        ),
      );
    }

    final chipWidth = (1.sw - 32.w - 12.w) / 2;
    return Wrap(
      spacing: 12.w,
      runSpacing: 12.h,
      children: chips
          .map((chip) => SizedBox(width: chipWidth, child: chip))
          .toList(),
    );
  }

  (Color, Color) _colorsForVariant(BuildContext context, String? variant) {
    switch (variant) {
      case 'danger':
        return (context.customColors.danger, context.customColors.dangerBg);
      case 'warning':
        return (context.customColors.warning, context.customColors.warningBg);
      case 'success':
        return (context.customColors.success, context.customColors.successBg);
      default:
        return (
          context.customColors.accentBlue,
          context.customColors.accentBlueBg,
        );
    }
  }

  IconData _iconForVariant(String? variant) {
    switch (variant) {
      case 'danger':
        return Icons.medical_services_rounded;
      case 'warning':
        return Icons.warning_amber_rounded;
      case 'success':
        return Icons.check_circle_rounded;
      default:
        return Icons.info_outline_rounded;
    }
  }

  String _labelForMetric(BuildContext context, NurseDashboardMetric metric) {
    switch (metric.key) {
      case 'critical':
        return context.tr.critical_label;
      case 'completed':
        return context.tr.completed_label;
      default:
        return metric.label ?? '';
    }
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String value,
    required String label,
  }) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 18.sp),
          ),
          hGap8,
          Text(
            value,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: context.customColors.textPrimary,
            ),
          ),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              color: context.customColors.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget? _buildNextVisitCard(BuildContext context, dynamic nextVisit) {
    if (nextVisit is! Map) return null;
    final patientName = nextVisit['patient_name']?.toString();
    final serviceName = nextVisit['service_name']?.toString();
    final scheduledAt = (nextVisit['scheduled_at'] ?? nextVisit['time'])
        ?.toString();
    if (patientName == null && serviceName == null && scheduledAt == null) {
      return null;
    }
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44.w,
            height: 44.w,
            decoration: BoxDecoration(
              color: context.customColors.accentBlueBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.upcoming_rounded,
              color: context.customColors.accentBlue,
              size: 22.sp,
            ),
          ),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.next_visit_label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.customColors.textSecondary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  [
                    patientName,
                    serviceName,
                  ].where((e) => e != null && e.isNotEmpty).join(' · '),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: context.customColors.textPrimary,
                  ),
                ),
                if (scheduledAt != null) ...[
                  SizedBox(height: 2.h),
                  Text(
                    scheduledAt,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
