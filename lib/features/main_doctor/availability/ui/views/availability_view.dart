import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/availability/data/models/availability_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/availability/logic/availability_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/availability/logic/availability_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AvailabilityView extends StatefulWidget {
  const AvailabilityView({super.key});

  @override
  State<AvailabilityView> createState() => _AvailabilityViewState();
}

class _AvailabilityViewState extends State<AvailabilityView> {
  @override
  void initState() {
    super.initState();
    context.read<AvailabilityCubit>().getAvailability();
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
          context.tr.availability_title,
          style: TextStyle(
            fontSize: 17.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<AvailabilityCubit, AvailabilityState>(
        builder: (context, state) {
          final data = state.data;
          if (state.isLoading && data == null) {
            return _buildAvailabilitySkeleton(context);
          }
          if (data == null) return const SizedBox.shrink();
          return ResponsiveScaffoldBody(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                _buildOnCallCard(context, data),
                hGap16,
                _buildWorkingHoursCard(context, data),
                hGap16,
                _buildBreaksCard(context, data),
                hGap16,
                if (data.timeOff != null)
                  _buildTimeOffCard(context, data.timeOff!),
                hGap16,
                _buildCoverageCard(context, data),
                hGap16,
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: context.customColors.accentBlueBg,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.sync,
                        color: context.customColors.accentBlue,
                        size: 16,
                      ),
                      wGap8,
                      Expanded(
                        child: Text(
                          data.lastSyncedLabel,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: context.customColors.accentBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                hGap20,
                ElevatedButton.icon(
                  onPressed: state.isSaving
                      ? null
                      : () => context
                            .read<AvailabilityCubit>()
                            .saveAvailability(),
                  icon: state.isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(context.tr.update_availability),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.customColors.brandPrimary,
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 56.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    elevation: 0,
                  ),
                ),
                hGap40,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAvailabilitySkeleton(BuildContext context) {
    final placeholder = AvailabilityData(
      availabilityStatus: 'available',
      onCall: true,
      days: [
        DaySchedule(day: 'Monday', enabled: true, start: '09:00', end: '17:00'),
        DaySchedule(
          day: 'Tuesday',
          enabled: true,
          start: '09:00',
          end: '17:00',
        ),
        DaySchedule(
          day: 'Wednesday',
          enabled: true,
          start: '09:00',
          end: '17:00',
        ),
        DaySchedule(day: 'Thursday', enabled: false, start: '--', end: '--'),
        DaySchedule(day: 'Friday', enabled: true, start: '09:00', end: '13:00'),
      ],
      breaks: const [
        ScheduledBreak(title: 'Lunch Break', subtitle: '12:00 - 13:00'),
      ],
      timeOff: null,
      substitute: const SubstituteProvider(
        name: 'Dr. Placeholder',
        specialty: 'General Medicine',
      ),
      coverageEnabled: true,
      coverageZones: const [
        CoverageZone(city: 'Downtown', radiusKm: 10, isActive: true),
      ],
      lastSyncedLabel: 'Synced just now',
    );
    return ResponsiveScaffoldBody(
      child: AppSkeletonizer(
        enabled: true,
        child: ListView(
          padding: EdgeInsets.all(16.r),
          children: [
            _buildOnCallCard(context, placeholder),
            hGap16,
            _buildWorkingHoursCard(context, placeholder),
            hGap16,
            _buildBreaksCard(context, placeholder),
            hGap16,
            _buildCoverageCard(context, placeholder),
            hGap16,
            Bone.button(width: double.infinity, height: 56.h),
            hGap40,
          ],
        ),
      ),
    );
  }

  Widget _buildOnCallCard(BuildContext context, AvailabilityData data) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.brandPrimary,
        borderRadius: BorderRadius.circular(20.r),
        border: Border(
          left: BorderSide(color: context.customColors.danger, width: 4.w),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.local_hospital, color: Colors.white),
              wGap8,
              Text(
                context.tr.emergency_dispatch,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          hGap8,
          Text(
            context.tr.emergency_dispatch_desc,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.white.withValues(alpha: 0.7),
              height: 1.4,
            ),
          ),
          hGap16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                data.onCall ? context.tr.on_call_caps : context.tr.offline_caps,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              Switch(
                value: data.onCall,
                onChanged: (v) =>
                    context.read<AvailabilityCubit>().toggleOnCall(v),
                activeThumbColor: Colors.white,
                activeTrackColor: context.customColors.success,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWorkingHoursCard(BuildContext context, AvailabilityData data) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    color: context.customColors.textPrimary,
                    size: 18,
                  ),
                  wGap8,
                  Text(
                    context.tr.standard_working_hours,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Text(
                context.tr.copy_monday_to_all,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.accentBlue,
                ),
              ),
            ],
          ),
          hGap12,
          for (var i = 0; i < data.days.length; i++)
            _buildDayRow(context, data, i),
        ],
      ),
    );
  }

  Widget _buildDayRow(BuildContext context, AvailabilityData data, int index) {
    final day = data.days[index];
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Checkbox(
            value: day.enabled,
            onChanged: (v) =>
                context.read<AvailabilityCubit>().toggleDay(index, v ?? false),
            activeColor: context.customColors.brandPrimary,
          ),
          SizedBox(
            width: 78.w,
            child: Text(
              day.day,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: day.enabled
                    ? context.customColors.textPrimary
                    : context.customColors.textMuted,
              ),
            ),
          ),
          Expanded(
            child: !day.enabled
                ? Text(
                    context.tr.unavailable_label,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textMuted,
                    ),
                  )
                : Text(
                    '${day.start} - ${day.end}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: context.customColors.textPrimary,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreaksCard(BuildContext context, AvailabilityData data) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.scheduled_breaks,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              /*TextButton.icon(
                onPressed: () {},
                icon: Icon(
                  Icons.add,
                  size: 16,
                  color: context.customColors.textPrimary,
                ),
                label: Text(
                  context.tr.add_break,
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),*/
            ],
          ),
          for (final b in data.breaks)
            Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: context.customColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      Icons.coffee_outlined,
                      size: 16,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  wGap12,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          b.title,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: context.customColors.textPrimary,
                          ),
                        ),
                        Text(
                          b.subtitle,
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: context.customColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTimeOffCard(BuildContext context, TimeOffPeriod timeOff) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.time_off,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          hGap12,
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: context.customColors.scaffoldBackground,
              borderRadius: BorderRadius.circular(12.r),
              border: Border(
                left: BorderSide(
                  color: context.customColors.accentBlue,
                  width: 3.w,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        timeOff.label,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.textPrimary,
                        ),
                      ),
                      Text(
                        timeOff.dateRange,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.customColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: context.customColors.successBg,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    timeOff.status,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.success,
                    ),
                  ),
                ),
              ],
            ),
          ),
          hGap12,
          /*OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add, size: 16),
            label: Text(context.tr.schedule_new_absence),
            style: OutlinedButton.styleFrom(
              minimumSize: Size(double.infinity, 44.h),
              foregroundColor: context.customColors.textSecondary,
              side: BorderSide(color: context.customColors.borderStrong),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),*/
        ],
      ),
    );
  }

  Widget _buildCoverageCard(BuildContext context, AvailabilityData data) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.coverage_label,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              Row(
                children: [
                  Text(
                    context.tr.assign_substitute,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textSecondary,
                    ),
                  ),
                  Switch(
                    value: data.coverageEnabled,
                    onChanged: (v) =>
                        context.read<AvailabilityCubit>().toggleCoverage(v),
                    activeThumbColor: context.customColors.brandPrimary,
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              CircleAvatar(
                radius: 16.r,
                backgroundColor: context.customColors.surfaceMuted,
                child: Icon(
                  Icons.person,
                  color: context.customColors.textMuted,
                  size: 18,
                ),
              ),
              wGap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.substitute.name,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    Text(
                      data.substitute.specialty,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: context.customColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          hGap8,
          Text(
            context.tr.substitute_coverage_note,
            style: TextStyle(
              fontSize: 10.sp,
              color: context.customColors.textMuted,
              fontStyle: FontStyle.italic,
            ),
          ),
          if (data.coverageZones.isNotEmpty) ...[
            hGap12,
            Divider(height: 1, color: context.customColors.border),
            hGap12,
            Text(
              context.tr.coverage_zones_label,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textSecondary,
              ),
            ),
            hGap8,
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: data.coverageZones
                  .map(
                    (zone) => Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: zone.isActive
                            ? context.customColors.accentBlueBg
                            : context.customColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        '${zone.city} • ${zone.radiusKm}km',
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w700,
                          color: zone.isActive
                              ? context.customColors.accentBlue
                              : context.customColors.textMuted,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
