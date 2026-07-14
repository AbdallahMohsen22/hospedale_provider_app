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
  }

  Future<void> _handleRefresh() async {
    await Future.wait([
      context.read<DoctorHomeCubit>().getDoctorHomeData(),
      context.read<AssignmentsCubit>().getAvailableAssignments(),
      context.read<AssignmentsCubit>().getActiveAssignment(),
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
        backgroundColor: const Color(0xFFF8FAFC),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: _handleRefresh,
            color: const Color(0xFF13354E),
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
                            statusData?.availabilityStatus ??
                            context.tr.offline,
                        orElse: () => context.tr.offline,
                      );
                      return _buildAvailabilityToggle(status);
                    },
                  ),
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
                  hGap24,
                  Text(
                    context.tr.active_assignment_caps,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF94A3B8),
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
                        getActiveAssignmentLoading: () => const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF13354E),
                          ),
                        ),
                        getActiveAssignmentSuccess: (activeAssignment) {
                          if (activeAssignment == null) {
                            return Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(20.r),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(24.r),
                                border: Border.all(
                                  color: const Color(0xFFF1F5F9),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.assignment_outlined,
                                    size: 40.sp,
                                    color: const Color(0xFFCBD5E1),
                                  ),
                                  hGap12,
                                  Text(
                                    context.tr.no_active_assignment,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF94A3B8),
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
                            style: const TextStyle(color: Colors.red),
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
                          color: const Color(0xFF13354E),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          context.pushNamed(availableAssignmentsPageRoute);
                        },
                        child: Text(
                          context.tr.view_all,
                          style: TextStyle(
                            color: const Color(0xFF13354E),
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  hGap16,
                  _buildAvailableAssignmentsList(),
                  hGap24,
                  //_buildLiveMapCard(),
                  hGap100, // Bottom navigation space
                ],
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
                  backgroundColor: const Color(0xFFE2E8F0),
                  backgroundImage: user?.avatar != null
                      ? NetworkImage(user!.avatar!)
                      : null,
                  child: user?.avatar == null
                      ? Icon(
                          Icons.person,
                          color: const Color(0xFF64748B),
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
                      color: const Color(0xFF10B981),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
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
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  Text(
                    user?.name != null ? user!.name : context.tr.doctor,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF13354E),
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
                color: Colors.white,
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
                color: const Color(0xFF13354E),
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
        color: const Color(0xFFE2E8F0).withValues(alpha: 0.5),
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
            color: isSelected ? const Color(0xFF13354E) : Colors.transparent,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : const Color(0xFF64748B),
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF94A3B8),
              letterSpacing: 0.5,
            ),
          ),
          hGap8,
          Text(
            value,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF13354E),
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF94A3B8),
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
                  color: const Color(0xFF13354E),
                ),
              ),
              wGap12,
              Expanded(
                child: Container(
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: percentage.clamp(0, 1),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF13354E),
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
        color: const Color(0xFF13354E),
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
                    color: const Color(0xFF10B981), // Success green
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
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF13354E),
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
                      /*context.pushNamed(
                        visitExecutionPageRoute,
                        arguments: visit!.id,
                      );*/
                      context.pushNamed(
                        visitTrackingPageRoute,
                        arguments: visit?.id,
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
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              );
            }
            final displayList = assignments.take(5).toList();
            return Column(
              children: displayList
                  .map(
                    _buildAvailableAssignmentsItem,
                  )
                  .toList(),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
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
      onTap: () => context.pushNamed(
        newAssignmentPageRoute,
        arguments: assignment,
      ),
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xFFF1F5F9)),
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
                        color: const Color(0xFF13354E),
                      ),
                    ),
                    Text(
                      scheduledAt != null
                          ? DateFormat('a').format(scheduledAt)
                          : "--",
                      style: TextStyle(
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF94A3B8),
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
                          color: const Color(0xFF13354E),
                        ),
                      ),
                      Text(
                        service?.name ?? context.tr.service_label,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF64748B),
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
                          ? const Color(0xFFFFE4E6)
                          : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      visit.priority!.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        color: visit.priority!.toLowerCase() == 'urgent'
                            ? const Color(0xFFEF4444)
                            : const Color(0xFF64748B),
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
                      color: AppColors.primaryColor,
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
                      side: const BorderSide(color: Color(0xFFF1F5F9)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Text(
                      context.tr.decline_label,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF64748B),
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
                      backgroundColor: const Color(0xFF13354E),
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

  Widget _buildLiveMapCard() {
    return Container(
      width: double.infinity,
      height: 120.h,
      decoration: BoxDecoration(
        color: const Color(0xFFE2E8F0),
        borderRadius: BorderRadius.circular(20.r),
        image: const DecorationImage(
          image: AssetImage(
            "assets/images/map_bg.png",
          ), // Needs to be generated or replaced
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.explore_outlined, color: Color(0xFF13354E)),
              wGap8,
              Text(
                context.tr.view_live_area_map,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF13354E),
                ),
              ),
            ],
          ),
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
