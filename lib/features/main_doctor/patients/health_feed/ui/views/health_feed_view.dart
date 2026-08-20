import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/data/models/health_feed_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/logic/health_feed_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/logic/health_feed_state.dart';

class HealthFeedView extends StatefulWidget {
  const HealthFeedView({required this.patientId, super.key});
  final int patientId;

  @override
  State<HealthFeedView> createState() => _HealthFeedViewState();
}

class _HealthFeedViewState extends State<HealthFeedView> {
  @override
  void initState() {
    super.initState();
    context.read<HealthFeedCubit>().getHealthFeed(widget.patientId);
  }

  (IconData, Color) _iconFor(HealthFeedType type) {
    return switch (type) {
      HealthFeedType.lab => (
        Icons.biotech_outlined,
        context.customColors.dangerStrong,
      ),
      HealthFeedType.medication => (
        Icons.medication_outlined,
        context.customColors.accentBlue,
      ),
      HealthFeedType.imaging => (
        Icons.image_outlined,
        context.customColors.brandPrimary,
      ),
      HealthFeedType.followUp => (
        Icons.favorite_border,
        context.customColors.success,
      ),
      HealthFeedType.hospitalization => (
        Icons.local_hospital_outlined,
        context.customColors.purple,
      ),
    };
  }

  String _labelFor(BuildContext context, HealthFeedType type) {
    return switch (type) {
      HealthFeedType.lab => context.tr.critical_lab_result,
      HealthFeedType.medication => context.tr.medication_update,
      HealthFeedType.imaging => context.tr.imaging_label,
      HealthFeedType.followUp => context.tr.follow_up_visit,
      HealthFeedType.hospitalization => context.tr.hospitalization_label,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.unified_health_feed,
          style: TextStyle(
            fontSize: 17.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<HealthFeedCubit, HealthFeedState>(
        builder: (context, state) {
          if (state.isLoading && state.events.isEmpty) {
            return ResponsiveScaffoldBody(
              child: ListView(
                padding: EdgeInsets.all(16.r),
                children: [
                  AppSkeletonCard(
                    height: 120,
                    margin: EdgeInsets.only(bottom: 16.h),
                  ),
                  AppSkeletonCard(
                    height: 120,
                    margin: EdgeInsets.only(bottom: 16.h),
                  ),
                  AppSkeletonCard(
                    height: 120,
                    margin: EdgeInsets.only(bottom: 16.h),
                  ),
                ],
              ),
            );
          }
          final groups = <String, List<HealthFeedEvent>>{};
          for (final e in state.events) {
            groups.putIfAbsent(e.monthGroup, () => []).add(e);
          }
          return ResponsiveScaffoldBody(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                Text(
                  context.tr.chronological_journey,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: context.customColors.textSecondary,
                  ),
                ),
                hGap16,
                for (final entry in groups.entries) ...[
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: context.customColors.borderStrong,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      entry.key.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textSecondary,
                      ),
                    ),
                  ),
                  hGap12,
                  ...entry.value.map(_buildEventCard),
                  hGap12,
                ],
                hGap40,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildEventCard(HealthFeedEvent event) {
    final (icon, color) = _iconFor(event.type);
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 18),
              ),
              wGap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _labelFor(context, event.type).toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        color: event.isCritical
                            ? context.customColors.dangerStrong
                            : color,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      event.title,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                event.date,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: context.customColors.textMuted,
                ),
              ),
            ],
          ),
          if (event.detailLines.isNotEmpty) ...[
            hGap12,
            ...event.detailLines.map(
              (l) => Container(
                margin: EdgeInsets.only(bottom: 6.h),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: l.contains('↗')
                      ? context.customColors.dangerBg
                      : context.customColors.scaffoldBackground,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  l,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: l.contains('↗')
                        ? context.customColors.dangerStrong
                        : context.customColors.textPrimary,
                  ),
                ),
              ),
            ),
          ],
          if (event.subtitle != null) ...[
            hGap8,
            Text(
              event.subtitle!,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.customColors.textSecondary,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
