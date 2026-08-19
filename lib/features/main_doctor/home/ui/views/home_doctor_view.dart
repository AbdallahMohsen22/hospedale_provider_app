import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/available_assignments_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/doctor_home_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/doctor_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/doctor_home_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/home_extras_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/home_extras_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/recent_activity_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/recent_activity_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/recent_activity_model.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_state.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeDoctorView extends StatefulWidget {
  const HomeDoctorView({super.key});

  @override
  State<HomeDoctorView> createState() => _HomeDoctorViewState();
}

class _HomeDoctorViewState extends State<HomeDoctorView> {
  @override
  void initState() {
    super.initState();
    context.read<DoctorHomeCubit>().getDoctorHomeData();
    context.read<HomeExtrasCubit>().loadAll();
  }

  Future<void> _handleRefresh() async {
    await Future.wait([
      context.read<DoctorHomeCubit>().getDoctorHomeData(),
      context.read<AssignmentsCubit>().getAvailableAssignments(),
      context.read<AssignmentsCubit>().getActiveAssignment(),
      context.read<HomeExtrasCubit>().loadAll(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AssignmentsCubit, AssignmentsState>(
      listener: (context, state) {
        state.maybeWhen(
          acceptAssignmentSuccess: AppHelper.showToast,
          acceptAssignmentError: (message) =>
              AppHelper.showToast(message, isError: true),
          declineAssignmentSuccess: AppHelper.showToast,
          declineAssignmentError: (message) =>
              AppHelper.showToast(message, isError: true),
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: context.customColors.scaffoldBackground,
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: _handleRefresh,
            color: context.customColors.brandPrimary,
            child: ResponsiveScaffoldBody(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    hGap12,
                    _buildHeader(context),
                    hGap16,
                    BlocBuilder<DoctorHomeCubit, DoctorHomeState>(
                      builder: (context, state) {
                        final status = state.maybeWhen(
                          success: (statusData, _) =>
                              statusData?.availabilityStatus ?? "",
                          orElse: () => "",
                        );
                        return _buildAvailabilityToggle(status);
                      },
                    ),
                    hGap16,
                    _buildActiveCaseSection(context),
                    hGap16,
                    BlocBuilder<DoctorHomeCubit, DoctorHomeState>(
                      builder: (context, state) {
                        final stats = state.maybeWhen(
                          success: (_, statsData) => statsData,
                          orElse: () => null,
                        );
                        return _buildStatsRow(stats);
                      },
                    ),
                    hGap16,
                    _buildAiInsightSection(context),
                    hGap24,
                    Text(
                      context.tr.active_assignment_caps,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textMuted,
                        letterSpacing: 1,
                      ),
                    ),
                    hGap16,

                    // ActiveAssignment
                    BlocBuilder<AssignmentsCubit, AssignmentsState>(
                      buildWhen: (previous, current) => current.maybeMap(
                        getActiveAssignmentLoading: (_) => true,
                        getActiveAssignmentSuccess: (_) => true,
                        getActiveAssignmentError: (_) => true,
                        orElse: () => false,
                      ),
                      builder: (context, state) {
                        return state.maybeWhen(
                          getActiveAssignmentLoading: () => Center(
                            child: CircularProgressIndicator(
                              color: context.customColors.brandPrimary,
                            ),
                          ),
                          getActiveAssignmentSuccess: (activeAssignment) {
                            if (activeAssignment == null) {
                              return Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(20.r),
                                decoration: BoxDecoration(
                                  color: context.customColors.surface,
                                  borderRadius: BorderRadius.circular(24.r),
                                  border: Border.all(
                                    color: context.customColors.border,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.assignment_outlined,
                                      size: 40.sp,
                                      color: context.customColors.hintDisabled,
                                    ),
                                    hGap12,
                                    Text(
                                      context.tr.no_active_assignment,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        color: context.customColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                            return _buildActiveAssignmentCard(
                              context,
                              activeAssignment,
                            );
                          },
                          getActiveAssignmentError: (message) => Center(
                            child: Text(
                              message,
                              style: TextStyle(
                                color: context.customColors.danger,
                              ),
                            ),
                          ),
                          orElse: () => const SizedBox.shrink(),
                        );
                      },
                    ),
                    hGap24,

                    // AVAILABLE ASSIGNMENTS
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.tr.available_assignments_caps,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w800,
                            color: context.customColors.textPrimary,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            context.pushNamed(availableAssignmentsPageRoute);
                          },
                          child: Text(
                            context.tr.view_all,
                            style: TextStyle(
                              color: context.customColors.textPrimary,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    hGap16,
                    _buildAvailableAssignmentsList(),
                    hGap24,
                    _buildUrgentAlertsSection(context),
                    hGap24,
                    _buildRecentActivitySection(context),
                    hGap24,
                    _buildWellnessRewardsRow(context),
                    hGap24,
                    _buildLiveMapCard(context),
                    hGap16,
                    _buildEmergencySosButton(context),
                    hGap100, // Bottom navigation space
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, state) {
        final user = state.maybeWhen(
          loaded: (user) => user,
          orElse: () => null,
        );
        return Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 24.r,
                  backgroundColor: context.customColors.borderStrong,
                  backgroundImage: user?.avatar != null
                      ? NetworkImage(user!.avatar!)
                      : null,
                  child: user?.avatar == null
                      ? Icon(
                          Icons.person,
                          color: context.customColors.textSecondary,
                          size: 24.sp,
                        )
                      : null,
                ),
                Positioned(
                  right: 2,
                  bottom: 2,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: context.customColors.success,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: context.customColors.surface,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            wGap12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr.welcome_back,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textSecondary,
                    ),
                  ),
                  Text(
                    user?.name != null ? user!.name : context.tr.doctor,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Container(
              //padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: context.customColors.surface,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: IconButton(
                icon: Icon(
                  Icons.notifications_none,
                  size: 24.sp,
                ),
                color: context.customColors.textPrimary,
                onPressed: () {
                  context.pushNamed(notificationsPageRoute);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildAvailabilityToggle(String currentStatus) {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: context.customColors.borderStrong.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          _buildToggleItem(
            context.tr.available,
            statusValue: "available",
            isSelected: currentStatus.toLowerCase() == "available",
          ),
          _buildToggleItem(
            context.tr.busy,
            statusValue: "busy",
            isSelected: currentStatus.toLowerCase() == "busy",
          ),
          _buildToggleItem(
            context.tr.offline,
            statusValue: "offline",
            isSelected: currentStatus.toLowerCase() == "offline",
          ),
        ],
      ),
    );
  }

  Widget _buildToggleItem(
    String label, {
    required String statusValue,
    required bool isSelected,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: isSelected
            ? null
            : () {
                context.read<DoctorHomeCubit>().updateDoctorStatus(statusValue);
              },
        child: Container(
          height: 40.h,
          decoration: BoxDecoration(
            color: isSelected
                ? context.customColors.brandPrimary
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: isSelected
                    ? Colors.white
                    : context.customColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsRow(DoctorStatisticsData? stats) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            label: context.tr.visits_done_caps,
            value: stats?.totalVisitsCompleted?.toString() ?? "0",
          ),
        ),
        wGap16,
        Expanded(
          child: _buildGoalCard(
            label: context.tr.today_goal_caps,
            value: "${stats?.todayGoalPercentage?.toInt() ?? 0}%",
            percentage: (stats?.todayGoalPercentage ?? 0) / 100,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({required String label, required String value}) {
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
            label,
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textMuted,
              letterSpacing: 0.5,
            ),
          ),
          hGap8,
          Text(
            value,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalCard({
    required String label,
    required String value,
    double percentage = 0,
  }) {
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
            label,
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textMuted,
              letterSpacing: 0.5,
            ),
          ),
          hGap8,
          Row(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              wGap12,
              Expanded(
                child: Container(
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: context.customColors.borderStrong,
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: percentage.clamp(0, 1),
                    child: Container(
                      decoration: BoxDecoration(
                        color: context.customColors.brandPrimary,
                        borderRadius: BorderRadius.circular(3.r),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActiveAssignmentCard(
    BuildContext context,
    ActiveAssignmentModel assignment,
  ) {
    final visit = assignment.visit;
    final patient = visit?.patient;
    final service = visit?.service;
    final address = visit?.address;

    DateTime? scheduledAt;
    if (visit?.scheduledAt != null) {
      scheduledAt = DateTime.parse(visit!.scheduledAt!);
    }

    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.brandPrimary,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  assignment.assignmentStatus?.toUpperCase() ??
                      context.tr.accepted_caps,
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              if (scheduledAt != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      context.tr.scheduled_caps,
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                    Text(
                      DateFormat('h:mm a').format(scheduledAt),
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          hGap4,
          Text(
            patient?.fullName ?? context.tr.patient,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          Row(
            children: [
              Text(
                service?.name ?? context.tr.service_label,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
              if (assignment.estimatedCompensation != null) ...[
                const Spacer(),
                Text(
                  "${assignment.estimatedCompensation} ${context.tr.nis_currency}",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.success, // Success green
                  ),
                ),
              ],
            ],
          ),
          hGap8,
          Text(
            "${patient?.age ?? ''} ${context.tr.yrs_old} • ${patient?.gender ?? ''} • ${patient?.phone ?? ''}",
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.white.withValues(alpha: 0.6),
            ),
          ),
          if (visit?.notes != null && visit!.notes!.isNotEmpty) ...[
            hGap12,
            Text(
              "${context.tr.notes_label}: ${visit.notes}",
              style: TextStyle(
                fontSize: 12.sp,
                color: Colors.white.withValues(alpha: 0.6),
                fontStyle: FontStyle.italic,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          hGap16,
          Row(
            children: [
              Icon(
                Icons.location_on,
                color: Colors.white.withValues(alpha: 0.6),
                size: 16,
              ),
              wGap8,
              Expanded(
                child: Text(
                  "${address?.street ?? ''}, ${address?.houseNumber ?? ''} ${address?.apartmentNumber != null ? ', Apt ${address?.apartmentNumber}' : ''}, ${address?.city ?? ''}",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ),
            ],
          ),
          hGap20,
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (visit?.latitude != null && visit?.longitude != null) {
                      _launchMap(visit!.latitude!, visit.longitude!);
                    }
                  },
                  icon: const Icon(Icons.near_me_outlined),
                  label: Text(context.tr.navigate_action),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.customColors.surface,
                    foregroundColor: context.customColors.textPrimary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
              ),
              wGap12,
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (visit?.id != null) {
                      // Start on Tracking (en-route/arrival); it hands off
                      // to Visit Execution automatically once arrived.
                      context.pushNamed(
                        visitTrackingPageRoute,
                        arguments: visit!.id,
                      );
                    }
                  },
                  icon: const Icon(Icons.medical_services_outlined),
                  label: Text(context.tr.start_visit),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.1),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      side: BorderSide(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvailableAssignmentsList() {
    return BlocBuilder<AssignmentsCubit, AssignmentsState>(
      buildWhen: (previous, current) => current.maybeMap(
        getAvailableAssignmentsLoading: (_) => true,
        getAvailableAssignmentsSuccess: (_) => true,
        getAvailableAssignmentsError: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return state.maybeWhen(
          getAvailableAssignmentsLoading: () =>
              const Center(child: CircularProgressIndicator()),
          getAvailableAssignmentsError: (message) =>
              Center(child: Text(message)),
          getAvailableAssignmentsSuccess: (assignments) {
            if (assignments.isEmpty) {
              return Center(
                child: Text(
                  context.tr.no_available_assignments,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              );
            }
            final displayList = assignments.take(3).toList();
            return Column(
              children: [
                ...displayList.map(_buildAvailableAssignmentsItem),
                _buildSeeMoreAssignmentsButton(context),
              ],
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildSeeMoreAssignmentsButton(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(availableAssignmentsPageRoute),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              context.tr.view_all,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textPrimary,
              ),
            ),
            wGap4,
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 12.sp,
              color: context.customColors.textPrimary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailableAssignmentsItem(AssignmentModel assignment) {
    final visit = assignment.visit;
    final patient = visit?.patient;
    final service = visit?.service;

    DateTime? scheduledAt;
    if (visit?.scheduledAt != null) {
      scheduledAt = DateTime.parse(visit!.scheduledAt!);
    }

    return GestureDetector(
      onTap: () async {
        final changed = await context.pushNamed<bool>(
          newAssignmentPageRoute,
          arguments: assignment,
        );
        if (changed == true && context.mounted) {
          context.read<AssignmentsCubit>().getAvailableAssignments();
          context.read<AssignmentsCubit>().getActiveAssignment();
        }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  children: [
                    Text(
                      scheduledAt != null
                          ? DateFormat('HH:mm').format(scheduledAt)
                          : "--:--",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    Text(
                      scheduledAt != null
                          ? DateFormat('a').format(scheduledAt)
                          : "--",
                      style: TextStyle(
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w700,
                        color: context.customColors.textMuted,
                      ),
                    ),
                  ],
                ),
                wGap20,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        patient?.fullName ?? context.tr.patient,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: context.customColors.textPrimary,
                        ),
                      ),
                      Text(
                        service?.name ?? context.tr.service_label,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.customColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (visit?.priority != null)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: visit!.priority!.toLowerCase() == 'urgent'
                          ? context.customColors.dangerBg
                          : context.customColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      visit.priority!.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        color: visit.priority!.toLowerCase() == 'urgent'
                            ? context.customColors.danger
                            : context.customColors.textSecondary,
                      ),
                    ),
                  ),
                if (visit?.latitude != null && visit?.longitude != null) ...[
                  wGap8,
                  IconButton(
                    onPressed: () =>
                        _launchMap(visit!.latitude!, visit.longitude!),
                    icon: Icon(
                      Icons.location_on_rounded,
                      color: context.customColors.textPrimary,
                      size: 20.sp,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    tooltip: context.tr.view_on_map,
                  ),
                ],
              ],
            ),
            hGap12,
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      if (assignment.assignmentId != null) {
                        context.read<AssignmentsCubit>().declineAssignment(
                          assignment.assignmentId!,
                        );
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      side: BorderSide(color: context.customColors.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Text(
                      context.tr.decline_label,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: context.customColors.textSecondary,
                      ),
                    ),
                  ),
                ),
                wGap12,
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      if (assignment.assignmentId != null) {
                        context.read<AssignmentsCubit>().acceptAssignment(
                          assignment.assignmentId!,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      backgroundColor: context.customColors.brandPrimary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Text(
                      context.tr.accept_label,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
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

  bool _isUrgent(NotificationItem n) {
    final title = (n.title ?? n.data?.title ?? '').toLowerCase();
    final priority = (n.data?.priority ?? '').toLowerCase();
    return title.contains('sos') ||
        title.contains('emergency') ||
        title.contains('urgent') ||
        title.contains('missing') ||
        priority == 'sos' ||
        priority == 'urgent';
  }

  Widget _buildUrgentAlertsSection(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        final urgent = state.maybeWhen(
          getNotificationsSuccess: (notifications) =>
              notifications.where(_isUrgent).take(2).toList(),
          orElse: () => const <NotificationItem>[],
        );
        if (urgent.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.tr.urgent_alerts_caps,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textMuted,
                    letterSpacing: 1,
                  ),
                ),
                TextButton(
                  onPressed: () => context.pushNamed(notificationsPageRoute),
                  child: Text(
                    context.tr.view_all,
                    style: TextStyle(
                      color: context.customColors.textPrimary,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
              ],
            ),
            hGap8,
            Row(
              children: [
                for (var i = 0; i < urgent.length; i++) ...[
                  if (i > 0) wGap12,
                  Expanded(child: _buildUrgentAlertChip(context, urgent[i])),
                ],
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildUrgentAlertChip(BuildContext context, NotificationItem n) {
    final title = n.title ?? n.data?.title ?? context.tr.notification;
    return GestureDetector(
      onTap: () => context.pushNamed(notificationsPageRoute),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: context.customColors.dangerBg,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: context.customColors.dangerBg),
        ),
        child: Row(
          children: [
            Icon(
              Icons.error_outline,
              color: context.customColors.dangerStrong,
              size: 16,
            ),
            wGap8,
            Expanded(
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.dangerStrong,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivitySection(BuildContext context) {
    return BlocBuilder<RecentActivityCubit, RecentActivityState>(
      builder: (context, state) {
        if (state.items.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.tr.recent_activity_caps,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textMuted,
                    letterSpacing: 1,
                  ),
                ),
                Text(
                  context.tr.view_all,
                  style: TextStyle(
                    color: context.customColors.textPrimary,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
            hGap12,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.r),
              decoration: BoxDecoration(
                color: context.customColors.surface,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: context.customColors.border),
              ),
              child: Column(
                children: [
                  for (var i = 0; i < state.items.length; i++)
                    _buildRecentActivityRow(
                      state.items[i],
                      isLast: i == state.items.length - 1,
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRecentActivityRow(
    RecentActivityItem item, {
    required bool isLast,
  }) {
    final (icon, color) = switch (item.type) {
      RecentActivityType.prescription => (
        Icons.medication_outlined,
        context.customColors.accentBlue,
      ),
      RecentActivityType.labResult => (
        Icons.biotech_outlined,
        context.customColors.success,
      ),
      RecentActivityType.message => (
        Icons.chat_bubble_outline,
        context.customColors.purple,
      ),
      RecentActivityType.payment => (
        Icons.account_balance_wallet_outlined,
        context.customColors.warning,
      ),
    };
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(color: context.customColors.border),
              ),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          wGap12,
          Icon(icon, size: 16, color: color),
          wGap10,
          Expanded(
            child: Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: context.customColors.textPrimary,
              ),
            ),
          ),
          Text(
            item.timeAgo,
            style: TextStyle(
              fontSize: 10.sp,
              color: context.customColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveCaseSection(BuildContext context) {
    return BlocBuilder<HomeExtrasCubit, HomeExtrasState>(
      builder: (context, state) {
        final activeCase = state.activeCase;
        if (activeCase == null) return const SizedBox.shrink();
        final progress = activeCase.wellnessPercent != null
            ? (activeCase.wellnessPercent! / 100).clamp(0, 1).toDouble()
            : null;
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: context.customColors.surface,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(color: context.customColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: context.customColors.successBg,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      context.tr.active_case_caps,
                      style: TextStyle(
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.success,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  if (progress != null)
                    Text(
                      '${activeCase.wellnessPercent}%',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                ],
              ),
              hGap8,
              Text(
                activeCase.patientName,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              if (activeCase.caseId != null ||
                  activeCase.visitType != null ||
                  activeCase.dateLabel != null)
                Text(
                  [
                    if (activeCase.caseId != null)
                      '${context.tr.case_id_label}: ${activeCase.caseId}',
                    if (activeCase.visitType != null) activeCase.visitType,
                    if (activeCase.dateLabel != null) activeCase.dateLabel,
                  ].join(' • '),
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.customColors.textSecondary,
                  ),
                ),
              if (progress != null) ...[
                hGap10,
                ClipRRect(
                  borderRadius: BorderRadius.circular(3.r),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6.h,
                    backgroundColor: context.customColors.borderStrong,
                    color: context.customColors.brandPrimary,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildAiInsightSection(BuildContext context) {
    return BlocBuilder<HomeExtrasCubit, HomeExtrasState>(
      builder: (context, state) {
        final insight = state.aiInsight;
        if (insight == null) return const SizedBox.shrink();
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: context.customColors.purpleBg,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(color: context.customColors.purpleBg),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.auto_awesome,
                    color: context.customColors.purple,
                    size: 18.sp,
                  ),
                  wGap8,
                  Expanded(
                    child: Text(
                      context.tr.ai_health_insight,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.purple,
                      ),
                    ),
                  ),
                  Text(
                    '${context.tr.ai_score_label}: ${insight.score}/${insight.scoreMax}',
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.purple,
                    ),
                  ),
                ],
              ),
              if (insight.currentValue != null &&
                  insight.rangeLow != null &&
                  insight.rangeHigh != null) ...[
                hGap10,
                Text(
                  '${insight.testCategory ?? ''}${insight.testLabel != null ? ' • ${insight.testLabel}' : ''}',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.customColors.purple,
                  ),
                ),
                hGap4,
                Text(
                  '${insight.currentValue} (${context.tr.view_label}: ${insight.rangeLow}-${insight.rangeHigh})',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.purple,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildWellnessRewardsRow(BuildContext context) {
    return BlocBuilder<HomeExtrasCubit, HomeExtrasState>(
      builder: (context, state) {
        final wellness = state.wellness;
        final rewards = state.rewards;
        if (wellness == null && rewards == null) {
          return const SizedBox.shrink();
        }
        return Row(
          children: [
            if (wellness != null)
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(14.r),
                  decoration: BoxDecoration(
                    color: context.customColors.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: context.customColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.favorite,
                        color: context.customColors.dangerStrong,
                        size: 18,
                      ),
                      hGap8,
                      Text(
                        context.tr.heart_health,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.textPrimary,
                        ),
                      ),
                      Text(
                        wellness.timeLabel ?? context.tr.read_latest_article,
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: context.customColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (wellness != null && rewards != null) wGap12,
            if (rewards != null)
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(14.r),
                  decoration: BoxDecoration(
                    color: context.customColors.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: context.customColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.emoji_events_outlined,
                        color: context.customColors.warning,
                        size: 18,
                      ),
                      hGap8,
                      Text(
                        '${rewards.points}',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.textPrimary,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              context.tr.loyalty_points,
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: context.customColors.textMuted,
                              ),
                            ),
                          ),
                          Text(
                            context.tr.redeem_label,
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w800,
                              color: context.customColors.accentBlue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildLiveMapCard(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(schedulePageRoute),
      child: Container(
        height: 100.h,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          gradient: LinearGradient(
            colors: [
              context.customColors.hintDisabled,
              context.customColors.textMuted,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.map_outlined,
              size: 32.sp,
              color: Colors.white.withValues(alpha: 0.7),
            ),
            Positioned(
              bottom: 12.h,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: context.customColors.surface,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  context.tr.view_live_area_map,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencySosButton(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () => context.pushNamed(notificationsPageRoute),
      icon: Icon(
        Icons.emergency_outlined,
        color: context.customColors.dangerStrong,
      ),
      label: Text(
        context.tr.emergency_sos,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w800,
          color: context.customColors.dangerStrong,
        ),
      ),
      style: OutlinedButton.styleFrom(
        minimumSize: Size(double.infinity, 48.h),
        side: BorderSide(color: context.customColors.dangerBg),
        backgroundColor: context.customColors.dangerBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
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
}
