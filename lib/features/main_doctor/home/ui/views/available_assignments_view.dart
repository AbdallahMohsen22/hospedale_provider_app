import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/available_assignments_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class AvailableAssignmentsView extends StatefulWidget {
  const AvailableAssignmentsView({super.key});

  @override
  State<AvailableAssignmentsView> createState() =>
      _AvailableAssignmentsViewState();
}

class _AvailableAssignmentsViewState extends State<AvailableAssignmentsView> {
  @override
  void initState() {
    super.initState();
    context.read<AssignmentsCubit>().getAvailableAssignments();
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
        appBar: AppBar(
          backgroundColor: context.customColors.surface,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: context.customColors.textPrimary,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr.available_assignments_caps,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: context.customColors.textPrimary,
            ),
          ),
        ),
        body: BlocBuilder<AssignmentsCubit, AssignmentsState>(
          buildWhen: (previous, current) => current.maybeMap(
            getAvailableAssignmentsLoading: (_) => true,
            getAvailableAssignmentsSuccess: (_) => true,
            getAvailableAssignmentsError: (_) => true,
            orElse: () => false,
          ),
          builder: (context, state) {
            return state.maybeWhen(
              getAvailableAssignmentsLoading: () => ListView(
                padding: EdgeInsets.all(24.r),
                children: [
                  AppSkeletonCard(
                    height: 260,
                    margin: EdgeInsets.only(bottom: 16.h),
                  ),
                  AppSkeletonCard(
                    height: 260,
                    margin: EdgeInsets.only(bottom: 16.h),
                  ),
                  AppSkeletonCard(
                    height: 260,
                    margin: EdgeInsets.only(bottom: 16.h),
                  ),
                ],
              ),
              getAvailableAssignmentsError: (message) =>
                  Center(child: Text(message)),
              getAvailableAssignmentsSuccess: (assignments) {
                if (assignments.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.assignment_late_outlined,
                          size: 64.sp,
                          color: context.customColors.hintDisabled,
                        ),
                        hGap16,
                        Text(
                          context.tr.no_available_assignments,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: context.customColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return ListView.builder(
                  padding: EdgeInsets.all(24.r),
                  itemCount: assignments.length,
                  itemBuilder: (context, index) {
                    return _buildAssignmentItem(assignments[index]);
                  },
                );
              },
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAssignmentItem(AssignmentModel assignment) {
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
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: context.customColors.border),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row only gives its children their natural (unbounded)
              // width, so without Expanded here the Wrap never sees a
              // width to actually wrap within - it just laid the service
              // chip and visit-type badge on one line regardless of
              // available space, overflowing on narrower screens or with
              // longer localized text (Arabic/Hebrew service names, "Online
              // Consultation"). Expanded gives it real bounds to wrap
              // inside.
              Expanded(
                child: Wrap(
                  spacing: 8.w,
                  runSpacing: 6.h,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: context.customColors.accentBlueBg,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        serviceName,
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.accentBlue,
                        ),
                      ),
                    ),
                    _buildVisitTypeBadge(
                      context,
                      isOnline: visit?.isOnlineConsultation ?? false,
                    ),
                  ],
                ),
              ),
              if (visit?.priority != null) ...[
                wGap8,
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: visit!.priority!.toLowerCase() == 'urgent'
                        ? context.customColors.dangerBg
                        : context.customColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    visit.priority!.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w800,
                      color: visit.priority!.toLowerCase() == 'urgent'
                          ? context.customColors.danger
                          : context.customColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ],
          ),
          hGap16,
          Text(
            patient?.fullName ?? context.tr.patient,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          Text(
            "${patient?.age ?? ''} ${context.tr.yrs_old} • ${patient?.gender ?? ''}",
            style: TextStyle(
              fontSize: 13.sp,
              color: context.customColors.textSecondary,
            ),
          ),
          hGap16,
          Divider(color: context.customColors.border),
          hGap16,
          _buildInfoRow(
            Icons.access_time_filled_rounded,
            scheduledAt != null
                ? DateFormat('EEE, MMM d • h:mm a').format(scheduledAt)
                : context.tr.not_scheduled,
          ),
          hGap12,
          // Online consultations carry a virtual `{type, label}` address
          // shape with no street/city/house_number - formatting that with
          // the same in-person template below would print empty ", , "
          // punctuation, so it gets its own honest row instead.
          if (visit?.isOnlineConsultation ?? false)
            _buildInfoRow(
              Icons.videocam_rounded,
              context.tr.online_consultation_label,
            )
          else
            Row(
              children: [
                Expanded(
                  child: _buildInfoRow(
                    Icons.location_on_rounded,
                    "${address?.street ?? ''}, ${address?.houseNumber ?? ''} ${address?.apartmentNumber != null ? ', ${context.tr.apartment_label} ${address?.apartmentNumber}' : ''}, ${address?.city ?? ''}",
                  ),
                ),
                if (visit?.latitude != null && visit?.longitude != null)
                  IconButton(
                    onPressed: () =>
                        _launchMap(visit!.latitude!, visit.longitude!),
                    icon: Icon(
                      Icons.location_on_rounded,
                      color: context.customColors.textPrimary,
                      size: 20.sp,
                    ),
                    tooltip: context.tr.view_on_map,
                  ),
              ],
            ),
          hGap24,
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
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    side: BorderSide(color: context.customColors.borderStrong),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    context.tr.decline_label,
                    style: TextStyle(
                      fontSize: 14.sp,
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
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    backgroundColor: context.customColors.brandPrimary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    context.tr.accept_label,
                    style: TextStyle(
                      fontSize: 14.sp,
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
    );
  }

  /// Small icon+label pill distinguishing an online consultation (no
  /// physical address to travel to) from a home visit.
  Widget _buildVisitTypeBadge(BuildContext context, {required bool isOnline}) {
    final color = isOnline
        ? context.customColors.accentBlue
        : context.customColors.textSecondary;
    final bgColor = isOnline
        ? context.customColors.accentBlueBg
        : context.customColors.surfaceMuted;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isOnline ? Icons.videocam_rounded : Icons.home_outlined,
            size: 12.sp,
            color: color,
          ),
          wGap4,
          Text(
            isOnline
                ? context.tr.online_consultation_label
                : context.tr.home_visit_label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18.sp, color: context.customColors.textMuted),
        wGap12,
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              color: context.customColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _launchMap(String lat, String lng) async {
    final url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted)
        AppHelper.showToast(context.tr.could_not_launch_maps, isError: true);
    }
  }
}
