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
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr.available_assignments_caps,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF13354E),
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
              getAvailableAssignmentsLoading: () =>
                  const Center(child: CircularProgressIndicator()),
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
                          color: const Color(0xFFCBD5E1),
                        ),
                        hGap16,
                        Text(
                          context.tr.no_available_assignments,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF94A3B8),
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

    DateTime? scheduledAt;
    if (visit?.scheduledAt != null) {
      scheduledAt = DateTime.parse(visit!.scheduledAt!);
    }

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFDBEAFE),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  service?.name ?? context.tr.service_label,
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF3B82F6),
                  ),
                ),
              ),
              if (visit?.priority != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: visit!.priority!.toLowerCase() == 'urgent'
                        ? const Color(0xFFFFE4E6)
                        : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    visit.priority!.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w800,
                      color: visit.priority!.toLowerCase() == 'urgent'
                          ? const Color(0xFFEF4444)
                          : const Color(0xFF64748B),
                    ),
                  ),
                ),
            ],
          ),
          hGap16,
          Text(
            patient?.fullName ?? context.tr.patient,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF13354E),
            ),
          ),
          Text(
            "${patient?.age ?? ''} ${context.tr.yrs_old} • ${patient?.gender ?? ''}",
            style: TextStyle(
              fontSize: 13.sp,
              color: const Color(0xFF64748B),
            ),
          ),
          hGap16,
          const Divider(color: Color(0xFFF1F5F9)),
          hGap16,
          _buildInfoRow(
            Icons.access_time_filled_rounded,
            scheduledAt != null
                ? DateFormat('EEE, MMM d • h:mm a').format(scheduledAt)
                : context.tr.not_scheduled,
          ),
          hGap12,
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
                    color: AppColors.primaryColor,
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
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    context.tr.decline_label,
                    style: TextStyle(
                      fontSize: 14.sp,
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
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    backgroundColor: const Color(0xFF13354E),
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

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18.sp, color: const Color(0xFF94A3B8)),
        wGap12,
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF13354E),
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
      if (mounted) AppHelper.showToast(context.tr.could_not_launch_maps, isError: true);
    }
  }
}
