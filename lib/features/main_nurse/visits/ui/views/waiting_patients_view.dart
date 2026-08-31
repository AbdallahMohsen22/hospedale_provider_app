import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/models/nurse_visit_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_state.dart';
import 'package:url_launcher/url_launcher.dart';

enum _VisitFilter { today, upcoming, inProgress, completed }

/// The nurse's "Visits" tab - backed by the real GET /nurse/visits endpoint
/// (status query maps directly onto the filter tabs below).
class WaitingPatientsView extends StatefulWidget {
  const WaitingPatientsView({super.key});

  @override
  State<WaitingPatientsView> createState() => _WaitingPatientsViewState();
}

class _WaitingPatientsViewState extends State<WaitingPatientsView> {
  _VisitFilter _filter = _VisitFilter.today;
  double? _myLat;
  double? _myLng;

  @override
  void initState() {
    super.initState();
    _loadMyLocation();
  }

  Future<void> _loadMyLocation() async {
    try {
      final location = await di<LocationService>().getLocation();
      if (!mounted) return;
      setState(() {
        _myLat = location.latitude;
        _myLng = location.longitude;
      });
    } catch (_) {
      // Distance chips simply stay hidden without a location fix.
    }
  }

  double? _distanceMiles(String? lat, String? lng) {
    final targetLat = double.tryParse(lat ?? '');
    final targetLng = double.tryParse(lng ?? '');
    if (_myLat == null ||
        _myLng == null ||
        targetLat == null ||
        targetLng == null) {
      return null;
    }
    const earthRadiusMiles = 3958.8;
    double degToRad(double deg) => deg * (math.pi / 180);
    final dLat = degToRad(targetLat - _myLat!);
    final dLon = degToRad(targetLng - _myLng!);
    final a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(degToRad(_myLat!)) *
            math.cos(degToRad(targetLat)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusMiles * c;
  }

  Future<void> _launchMap(String lat, String lng) async {
    final url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        AppHelper.showToast(context.tr.could_not_launch_maps, isError: true);
      }
    }
  }

  Future<void> _call(String? phone) async {
    if (phone == null || phone.isEmpty) return;
    final url = Uri(scheme: 'tel', path: phone);
    if (!await launchUrl(url)) {
      if (mounted) {
        AppHelper.showToast(context.tr.could_not_launch_maps, isError: true);
      }
    }
  }

  List<NurseVisitListItem> _sorted(List<NurseVisitListItem> visits) {
    final list = [...visits];
    list.sort((a, b) {
      final aTime = a.scheduledDateTime;
      final bTime = b.scheduledDateTime;
      if (aTime == null && bTime == null) return 0;
      if (aTime == null) return 1;
      if (bTime == null) return -1;
      return aTime.compareTo(bTime);
    });
    return list;
  }

  List<NurseVisitListItem> _filtered(List<NurseVisitListItem> visits) {
    final now = DateTime.now();
    return visits.where((visit) {
      final status = visit.status?.toLowerCase();
      final scheduledAt = visit.scheduledDateTime;
      switch (_filter) {
        case _VisitFilter.today:
          return scheduledAt == null ||
              (scheduledAt.year == now.year &&
                  scheduledAt.month == now.month &&
                  scheduledAt.day == now.day);
        case _VisitFilter.upcoming:
          return scheduledAt != null &&
              scheduledAt.isAfter(DateTime(now.year, now.month, now.day + 1));
        case _VisitFilter.inProgress:
          return status == 'en_route' ||
              status == 'arrived' ||
              status == 'in_progress';
        case _VisitFilter.completed:
          return status == 'completed';
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      body: SafeArea(
        child: BlocBuilder<NurseVisitsCubit, NurseVisitsState>(
          buildWhen: (previous, current) => current.maybeMap(
            visitsLoading: (_) => true,
            visitsSuccess: (_) => true,
            visitsError: (_) => true,
            orElse: () => false,
          ),
          builder: (context, state) {
            return state.maybeWhen(
              visitsLoading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              visitsError: (message) => Center(child: Text(message)),
              visitsSuccess: (visits) {
                final all = _sorted(visits);
                final filtered = _filtered(all);
                return ResponsiveScaffoldBody(
                  child: RefreshIndicator(
                    onRefresh: () =>
                        context.read<NurseVisitsCubit>().getVisits(),
                    color: context.customColors.brandPrimary,
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildHeader(context),
                          hGap16,
                          _buildFilterTabs(context),
                          hGap12,
                          _buildStatGrid(context, all),
                          hGap16,
                          ..._buildEntryList(context, filtered),
                          hGap100,
                        ],
                      ),
                    ),
                  ),
                );
              },
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            context.tr.nurse_visits_tab,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
        ),
        IconButton(
          onPressed: () => context.pushNamed(scheduleHomeVisitPageRoute),
          icon: Icon(
            Icons.add_circle_outline_rounded,
            color: context.customColors.brandPrimary,
          ),
          tooltip: context.tr.schedule_home_visit_title,
        ),
      ],
    );
  }

  Widget _buildFilterTabs(BuildContext context) {
    final tabs = {
      _VisitFilter.today: context.tr.today_tab,
      _VisitFilter.upcoming: context.tr.upcoming_tab,
      _VisitFilter.inProgress: context.tr.in_progress_tab,
      _VisitFilter.completed: context.tr.completed_tab,
    };
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: tabs.entries.map((entry) {
          final isSelected = _filter == entry.key;
          return Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: GestureDetector(
              onTap: () => setState(() => _filter = entry.key),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? context.customColors.brandPrimary
                      : context.customColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  entry.value,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: isSelected
                        ? context.customColors.onBrandPrimary
                        : context.customColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStatGrid(BuildContext context, List<NurseVisitListItem> all) {
    final total = all.length;
    final completed = all
        .where((v) => v.status?.toLowerCase() == 'completed')
        .length;
    final inProgress = all
        .where(
          (v) =>
              v.status?.toLowerCase() == 'en_route' ||
              v.status?.toLowerCase() == 'arrived' ||
              v.status?.toLowerCase() == 'in_progress',
        )
        .length;
    final remaining = total - completed - inProgress;
    return Row(
      children: [
        Expanded(
          child: _statTile(context.tr.total_visits_label, total.toString()),
        ),
        wGap8,
        Expanded(
          child: _statTile(context.tr.completed_label, completed.toString()),
        ),
        wGap8,
        Expanded(
          child: _statTile(
            context.tr.in_progress_tab,
            inProgress.toString(),
            highlight: inProgress > 0,
          ),
        ),
        wGap8,
        Expanded(
          child: _statTile(
            context.tr.remaining_label,
            remaining < 0 ? '0' : remaining.toString(),
          ),
        ),
      ],
    );
  }

  Widget _statTile(String label, String value, {bool highlight = false}) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: highlight
            ? context.customColors.brandPrimary
            : context.customColors.surfaceMuted,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: highlight
                  ? context.customColors.onBrandPrimary
                  : context.customColors.textPrimary,
            ),
          ),
          hGap2,
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 9.sp,
              color: highlight
                  ? context.customColors.onBrandPrimary.withValues(alpha: 0.8)
                  : context.customColors.textMuted,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildEntryList(
    BuildContext context,
    List<NurseVisitListItem> entries,
  ) {
    if (entries.isEmpty) {
      return [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 32.h),
          child: Center(
            child: Column(
              children: [
                Icon(
                  Icons.people_outline_rounded,
                  size: 48.sp,
                  color: context.customColors.hintDisabled,
                ),
                hGap12,
                Text(
                  context.tr.no_waiting_patients,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ];
    }
    return entries.map((entry) => _buildEntryCard(context, entry)).toList();
  }

  Widget _buildEntryCard(BuildContext context, NurseVisitListItem entry) {
    final status = entry.status?.toLowerCase();
    final isActive =
        status == 'en_route' || status == 'arrived' || status == 'in_progress';
    final isUrgent = entry.priority?.toLowerCase() == 'urgent';
    final distance = _distanceMiles(entry.latitudeText, entry.longitudeText);
    final timeLabel = entry.timeFormatted ?? entry.scheduledTime;

    final Color badgeColor;
    final Color badgeBg;
    final String badgeText;
    if (isActive) {
      badgeColor = context.customColors.accentBlue;
      badgeBg = context.customColors.accentBlueBg;
      badgeText = context.tr.in_progress_tab;
    } else if (status == 'completed') {
      badgeColor = context.customColors.success;
      badgeBg = context.customColors.successBg;
      badgeText = context.tr.completed_label;
    } else if (isUrgent) {
      badgeColor = context.customColors.danger;
      badgeBg = context.customColors.dangerBg;
      badgeText = entry.priority!.toUpperCase();
    } else {
      badgeColor = context.customColors.warning;
      badgeBg = context.customColors.warningBg;
      badgeText = context.tr.waiting_status_label;
    }

    return InkWell(
      onTap: entry.id == null
          ? null
          : () => context.pushNamed(
              nurseVisitDetailPageRoute,
              arguments: entry.id,
            ),
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isActive
                ? context.customColors.brandPrimary
                : context.customColors.border,
            width: isActive ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    entry.patientName ?? context.tr.patient,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    badgeText,
                    style: TextStyle(
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w800,
                      color: badgeColor,
                    ),
                  ),
                ),
              ],
            ),
            hGap4,
            Text(
              "${entry.serviceName ?? context.tr.service_label} • ${context.tr.case_prefix} #${entry.id ?? '-'}",
              style: TextStyle(
                fontSize: 11.sp,
                color: context.customColors.textSecondary,
              ),
            ),
            hGap8,
            Text(
              (timeLabel != null && timeLabel.isNotEmpty)
                  ? timeLabel
                  : context.tr.not_scheduled,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            if (entry.addressText != null) ...[
              hGap12,
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: context.customColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 15.sp,
                      color: context.customColors.textSecondary,
                    ),
                    wGap8,
                    Expanded(
                      child: Text(
                        entry.addressText!,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.customColors.textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (distance != null)
                      Text(
                        "${distance.toStringAsFixed(1)} ${context.tr.mi_away_suffix}",
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w700,
                          color: context.customColors.textMuted,
                        ),
                      ),
                  ],
                ),
              ),
            ],
            hGap12,
            Divider(height: 1, color: context.customColors.border),
            hGap12,
            Row(
              children: [
                Expanded(
                  child: _actionButton(
                    icon: Icons.call_outlined,
                    label: context.tr.call_label,
                    onPressed: entry.patientPhone != null
                        ? () => _call(entry.patientPhone)
                        : null,
                  ),
                ),
                wGap8,
                Expanded(
                  child: _actionButton(
                    icon: Icons.navigation_outlined,
                    label: context.tr.navigate_label,
                    onPressed:
                        entry.latitudeText != null &&
                            entry.longitudeText != null
                        ? () => _launchMap(
                            entry.latitudeText!,
                            entry.longitudeText!,
                          )
                        : null,
                  ),
                ),
                wGap8,
                Expanded(
                  child: _actionButton(
                    icon: Icons.visibility_outlined,
                    label: context.tr.view_details_label,
                    filled: true,
                    onPressed: entry.id == null
                        ? null
                        : () => context.pushNamed(
                            nurseVisitDetailPageRoute,
                            arguments: entry.id,
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Builds icon+label buttons for the 3-across Call/Navigate/View Details
  /// row by hand rather than via `ElevatedButton.icon`/`OutlinedButton.icon`
  /// - those factories lay icon+label out in a non-flexible Row internally,
  /// which overflows ("View Details" especially) once three sit side by
  /// side on narrower phones. Wrapping the label in [Flexible] here lets it
  /// ellipsize instead of overflowing on any screen width.
  Widget _actionButton({
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
    bool filled = false,
  }) {
    final foreground = filled
        ? context.customColors.onBrandPrimary
        : context.customColors.textPrimary;
    final child = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14.sp),
        wGap4,
        Flexible(
          child: Text(
            label,
            style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
    if (filled) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: context.customColors.brandPrimary,
          foregroundColor: foreground,
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        child: child,
      );
    }
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: foreground,
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
        side: BorderSide(color: context.customColors.borderStrong),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
      child: child,
    );
  }
}
