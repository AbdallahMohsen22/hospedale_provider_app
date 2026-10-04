import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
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
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/recent_activity_list_view.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_state.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeDoctorView extends StatefulWidget {
  const HomeDoctorView({super.key});

  @override
  State<HomeDoctorView> createState() => _HomeDoctorViewState();
}

class _HomeDoctorViewState extends State<HomeDoctorView> {
  bool _myLocationLoading = true;
  LatLng? _myLocation;
  String? _myLocationError;

  @override
  void initState() {
    super.initState();
    context.read<DoctorHomeCubit>().getDoctorHomeData();
    context.read<HomeExtrasCubit>().loadAll();
    _loadMyLocation();
  }

  Future<void> _handleRefresh() async {
    await Future.wait([
      context.read<DoctorHomeCubit>().getDoctorHomeData(),
      context.read<AssignmentsCubit>().getAvailableAssignments(),
      context.read<AssignmentsCubit>().getActiveAssignment(),
      context.read<HomeExtrasCubit>().loadAll(),
      _loadMyLocation(),
    ]);
  }

  Future<void> _loadMyLocation() async {
    setState(() {
      _myLocationLoading = true;
      _myLocationError = null;
    });
    try {
      final locationData = await di<LocationService>().getLocation();
      if (!mounted) return;
      if (locationData.latitude == null || locationData.longitude == null) {
        throw Exception(context.tr.could_not_launch_maps);
      }
      setState(() {
        _myLocation = LatLng(locationData.latitude!, locationData.longitude!);
        _myLocationLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _myLocationLoading = false;
        _myLocationError = e.toString();
      });
    }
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
                        final isLoading = state.maybeWhen(
                          loading: () => true,
                          orElse: () => false,
                        );
                        final status = state.maybeWhen(
                          success: (statusData, _) =>
                              statusData?.availabilityStatus ?? "",
                          orElse: () => "",
                        );
                        return AppSkeletonizer(
                          enabled: isLoading,
                          child: _buildAvailabilityToggle(
                            isLoading ? "available" : status,
                          ),
                        );
                      },
                    ),
                    hGap16,
                    _buildActiveCaseSection(context),
                    hGap16,
                    _buildWellnessGoalCards(context),
                    hGap16,
                    BlocBuilder<DoctorHomeCubit, DoctorHomeState>(
                      builder: (context, state) {
                        final isLoading = state.maybeWhen(
                          loading: () => true,
                          orElse: () => false,
                        );
                        final stats = state.maybeWhen(
                          success: (_, statsData) => statsData,
                          orElse: () => null,
                        );
                        return AppSkeletonizer(
                          enabled: isLoading,
                          child: _buildStatsRow(
                            isLoading
                                ? DoctorStatisticsData(
                                    totalVisitsCompleted: 12,
                                    todayGoalPercentage: 60,
                                  )
                                : stats,
                          ),
                        );
                      },
                    ),
                    hGap16,
                    _buildAiInsightSection(context),
                    hGap24,
                    Text(
                      context.tr.active_assignment_caps,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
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
                          getActiveAssignmentLoading: () =>
                              _buildActiveAssignmentSkeleton(context),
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
                    _buildRewardsCard(context),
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
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        final user = state.maybeWhen(
          loaded: (user) => user,
          orElse: () => null,
        );
        return AppSkeletonizer(
          enabled: isLoading,
          child: Row(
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
                      isLoading
                          ? 'Loading Name'
                          : (user?.name != null
                                ? user!.name
                                : context.tr.doctor),
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      user?.role ?? '',
                      style: TextStyle(
                        color: context.customColors.textSecondary,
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
          ),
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

  Widget _buildActiveAssignmentSkeleton(BuildContext context) {
    return AppSkeletonizer(
      enabled: true,
      child: Container(
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Bone.text(width: 70), Bone.text(width: 60)],
            ),
            hGap12,
            const Bone.text(width: 140, fontSize: 18),
            hGap8,
            const Bone.text(width: 100),
            hGap8,
            const Bone.text(width: 180),
            hGap20,
            Row(
              children: [
                const Expanded(child: Bone.button(width: double.infinity)),
                wGap12,
                const Expanded(child: Bone.button(width: double.infinity)),
              ],
            ),
          ],
        ),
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
    final serviceName =
        service?.localizedName(Localizations.localeOf(context).languageCode) ??
        context.tr.service_label;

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
              Wrap(
                spacing: 6.w,
                runSpacing: 4.h,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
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
                  _buildVisitTypeBadge(
                    context,
                    isOnline: visit?.isOnlineConsultation ?? false,
                    onDarkBackground: true,
                  ),
                ],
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
                serviceName,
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
              // Navigating to a physical address makes no sense for an
              // online consultation (there are no coordinates to open in
              // Maps) - Visit Tracking itself decides what to show next
              // (map + arrival flow, or the Join Consultation button)
              // based on the same appointment_mode, so this button is the
              // only thing that differs between the two cases.
              if (!(visit?.isOnlineConsultation ?? false)) ...[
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
              ],
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (visit?.id != null) {
                      // Start on Tracking (en-route/arrival for an
                      // in-person visit; Join Consultation for an online
                      // one) - it hands off to Visit Execution
                      // automatically once arrived.
                      context.pushNamed(
                        visitTrackingPageRoute,
                        arguments: visit!.id,
                      );
                    }
                  },
                  icon: Icon(
                    visit?.isOnlineConsultation ?? false
                        ? Icons.video_call_outlined
                        : Icons.medical_services_outlined,
                  ),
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
          getAvailableAssignmentsLoading: () => Column(
            children: [
              AppSkeletonCard(
                height: 110,
                margin: EdgeInsets.only(bottom: 12.h),
              ),
              AppSkeletonCard(
                height: 110,
                margin: EdgeInsets.only(bottom: 12.h),
              ),
            ],
          ),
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

  /// Small icon+label pill distinguishing an online consultation (no
  /// physical address to travel to) from a home visit - both
  /// `_buildAvailableAssignmentsItem` and `_buildActiveAssignmentCard`
  /// already branch their action buttons on the same
  /// `visit.isOnlineConsultation` flag, but until now nothing told the
  /// doctor which kind of visit they were looking at before tapping in.
  Widget _buildVisitTypeBadge(
    BuildContext context, {
    required bool isOnline,
    bool onDarkBackground = false,
  }) {
    // `_buildActiveAssignmentCard`'s badge sits on a solid brandPrimary
    // card, where either tint below would be invisible - it always renders
    // as translucent white, matching that card's own status pill.
    final color = onDarkBackground
        ? Colors.white
        : (isOnline
              ? context.customColors.brandPrimary
              : context.customColors.textSecondary);
    final bgColor = onDarkBackground
        ? Colors.white.withValues(alpha: 0.1)
        : (isOnline
              ? context.customColors.brandPrimary.withValues(alpha: 0.1)
              : context.customColors.surfaceMuted);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isOnline ? Icons.videocam_rounded : Icons.home_outlined,
            size: 11.sp,
            color: color,
          ),
          wGap4,
          Text(
            isOnline
                ? context.tr.online_consultation_label
                : context.tr.home_visit_label,
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailableAssignmentsItem(AssignmentModel assignment) {
    final visit = assignment.visit;
    final patient = visit?.patient;
    final service = visit?.service;
    final serviceName =
        service?.localizedName(Localizations.localeOf(context).languageCode) ??
        context.tr.service_label;

    DateTime? scheduledAt;
    if (visit?.scheduledAt != null) {
      scheduledAt = DateTime.parse(visit!.scheduledAt!);
    }

    return GestureDetector(
      onTap: () async {
        // Router's onGenerateRoute always builds an untyped
        // MaterialPageRoute<dynamic> (see _buildRoute in
        // router_generator.dart) - pushNamed<bool> would make Navigator
        // try to cast that to Route<bool?> and crash, so this stays
        // untyped and compares the dynamic result instead.
        final result = await context.pushNamed(
          newAssignmentPageRoute,
          arguments: assignment,
        );
        if (result == true && context.mounted) {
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
                        serviceName,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.customColors.textSecondary,
                        ),
                      ),
                      hGap4,
                      _buildVisitTypeBadge(
                        context,
                        isOnline: visit?.isOnlineConsultation ?? false,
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
        final visible = state.items.take(5).toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.tr.recent_activity_caps,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: () => context.pushNamed(recentActivityPageRoute),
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
            hGap12,
            Column(
              children: [
                for (final item in visible) ...[
                  RecentActivityCard(item: item),
                  if (item != visible.last) hGap12,
                ],
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildActiveCaseSection(BuildContext context) {
    return BlocBuilder<HomeExtrasCubit, HomeExtrasState>(
      builder: (context, state) {
        final activeCase = state.activeCase;
        if (activeCase == null) return const SizedBox.shrink();
        final subtitleParts = [
          '${context.tr.case_id_label}: CP-${activeCase.caseId}',
          if (activeCase.serviceName != null) activeCase.serviceName!,
          if (activeCase.scheduledAt != null)
            activeCase.scheduledAt!.stringFormat(DateFormatType.dayMonthYear),
        ];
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
                  if (activeCase.status != null)
                    Flexible(
                      child: Text(
                        activeCase.status!.replaceAll('_', ' ').toUpperCase(),
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.textSecondary,
                          letterSpacing: 0.5,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
              Text(
                subtitleParts.join(' • '),
                style: TextStyle(
                  fontSize: 11.sp,
                  color: context.customColors.textSecondary,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAiInsightSection(BuildContext context) {
    return BlocBuilder<HomeExtrasCubit, HomeExtrasState>(
      builder: (context, state) {
        if (state.aiInsights.isEmpty) return const SizedBox.shrink();
        final insight = state.aiInsights.first;
        final locale = Localizations.localeOf(context).languageCode;
        final title = insight.localizedTitle(locale);
        final content = insight.localizedContent(locale);
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: context.customColors.brandPrimary,
            borderRadius: BorderRadius.circular(18.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.auto_awesome, color: Colors.white, size: 16.sp),
                  wGap8,
                  Expanded(
                    child: Text(
                      context.tr.ai_health_insight,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  if (state.aiInsights.length > 1)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        '+${state.aiInsights.length - 1}',
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              ),
              hGap10,
              if (title.isNotEmpty)
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              hGap4,
              Text(
                content,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.white.withValues(alpha: 0.9),
                  height: 1.4,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Two `_buildGoalCard`-styled tiles fed by `GET doctor/wellness`
  /// (`shift_hours` + `rest_recommendation`). Note: the backend has no
  /// concept of "Family Wellness visit allowance" or a "General Checkup"
  /// appointment - this endpoint only returns shift-tracking data - so
  /// those are shown here instead of fabricating data that doesn't exist.
  Widget _buildWellnessGoalCards(BuildContext context) {
    return BlocBuilder<HomeExtrasCubit, HomeExtrasState>(
      builder: (context, state) {
        final wellness = state.wellness;
        if (wellness == null) return const SizedBox.shrink();
        final locale = Localizations.localeOf(context).languageCode;
        final restRecommendation = wellness.localizedRestRecommendation(
          locale,
        );
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (wellness.shiftHours != null)
                Expanded(
                  child: _buildGoalCard(
                    label: context.tr.shift_hours_label.toUpperCase(),
                    value: '${wellness.shiftHours}h',
                    percentage: (wellness.shiftHours! / 8).clamp(0, 1),
                  ),
                ),
              if (wellness.shiftHours != null &&
                  (restRecommendation?.isNotEmpty ?? false))
                wGap16,
              if (restRecommendation?.isNotEmpty ?? false)
                Expanded(
                  child: Container(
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
                          context.tr.rest_recommendation_label.toUpperCase(),
                          style: TextStyle(
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w800,
                            color: context.customColors.textMuted,
                            letterSpacing: 0.5,
                          ),
                        ),
                        hGap8,
                        Text(
                          restRecommendation!,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: context.customColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRewardsCard(BuildContext context) {
    return BlocBuilder<HomeExtrasCubit, HomeExtrasState>(
      builder: (context, state) {
        final rewards = state.rewards;
        if (rewards == null) return const SizedBox.shrink();
        return Row(
          children: [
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
                    Text(
                      context.tr.loyalty_points,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: context.customColors.textMuted,
                      ),
                    ),
                    if (rewards.tier != null) ...[
                      hGap4,
                      Text(
                        rewards.tier!,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.warning,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// this card to view live map area
  Widget _buildLiveMapCard(BuildContext context) {
    final height = 160.h;

    if (_myLocationLoading) {
      return AppSkeletonizer(
        enabled: true,
        child: Bone(
          width: double.infinity,
          height: height,
          borderRadius: BorderRadius.circular(20.r),
        ),
      );
    }

    if (_myLocationError != null || _myLocation == null) {
      return Container(
        height: height,
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: context.customColors.surfaceMuted,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.location_off_outlined,
              size: 28.sp,
              color: context.customColors.textMuted,
            ),
            hGap8,
            Text(
              context.tr.location_unavailable,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textSecondary,
              ),
            ),
            hGap6,
            TextButton(
              onPressed: _loadMyLocation,
              child: Text(
                context.tr.retry,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.accentBlue,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final myLocation = _myLocation!;
    return GestureDetector(
      onTap: () => _launchMap(
        myLocation.latitude.toString(),
        myLocation.longitude.toString(),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: Stack(
            children: [
              IgnorePointer(
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: myLocation,
                    zoom: 15.5,
                  ),
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  zoomControlsEnabled: false,
                  zoomGesturesEnabled: false,
                  scrollGesturesEnabled: false,
                  rotateGesturesEnabled: false,
                  tiltGesturesEnabled: false,
                  mapToolbarEnabled: false,
                  markers: {
                    Marker(
                      markerId: const MarkerId('me'),
                      position: myLocation,
                      icon: BitmapDescriptor.defaultMarkerWithHue(
                        BitmapDescriptor.hueAzure,
                      ),
                    ),
                  },
                ),
              ),
              Positioned(
                bottom: 12.h,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: context.customColors.surface,
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.my_location,
                          size: 14.sp,
                          color: context.customColors.accentBlue,
                        ),
                        wGap5,
                        Text(
                          context.tr.your_live_location,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: context.customColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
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
