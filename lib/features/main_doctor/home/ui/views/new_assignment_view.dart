import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/available_assignments_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';
import 'package:intl/intl.dart';

class NewAssignmentView extends StatelessWidget {
  const NewAssignmentView({required this.assignment, super.key});
  final AssignmentModel assignment;

  @override
  Widget build(BuildContext context) {
    final visit = assignment.visit;
    final patient = visit?.patient;
    final service = visit?.service;
    final address = visit?.address;

    DateTime? scheduledAt;
    if (visit?.scheduledAt != null) {
      scheduledAt = DateTime.parse(visit!.scheduledAt!);
    }

    return BlocListener<AssignmentsCubit, AssignmentsState>(
      listener: (context, state) {
        state.maybeWhen(
          acceptAssignmentSuccess: (message) {
            AppHelper.showToast(message);
            Navigator.pop(context);
          },
          declineAssignmentSuccess: (message) {
            AppHelper.showToast(message);
            Navigator.pop(context);
          },
          acceptAssignmentError: (message) =>
              AppHelper.showToast(message, isError: true),
          declineAssignmentError: (message) =>
              AppHelper.showToast(message, isError: true),
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF8FAFC),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr.new_assignment_title,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF13354E),
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              _buildScheduledTime(context, scheduledAt),
              hGap20,
              _buildPriorityBadge(context, visit?.priority),
              hGap20,
              _buildCompensationCard(context, service?.price),
              hGap32,
              _buildSectionHeader(
                Icons.person_outline,
                context.tr.patient_information_label,
              ),
              hGap16,
              _buildPatientCard(context, patient, service),
              hGap32,
              _buildSectionHeader(
                Icons.location_on_outlined,
                context.tr.location_label_caps,
              ),
              hGap16,
              _buildLocationCard(context, address),
              if (visit?.notes != null && visit!.notes!.isNotEmpty) ...[
                hGap32,
                _buildSectionHeader(Icons.notes, context.tr.clinical_notes),
                hGap16,
                _buildNotesCard(visit.notes!),
              ],
              hGap100, // Bottom buttons space
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomActions(context),
      ),
    );
  }

  Widget _buildScheduledTime(BuildContext context, DateTime? scheduledAt) {
    if (scheduledAt == null) return const SizedBox.shrink();
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.tr.scheduled_for,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF13354E),
              ),
            ),
            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  size: 16,
                  color: Color(0xFF13354E),
                ),
                wGap8,
                Text(
                  DateFormat('EEE, MMM d • h:mm a').format(scheduledAt),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF13354E),
                  ),
                ),
              ],
            ),
          ],
        ),
        hGap12,
        Container(
          height: 4.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(2.r),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: 1,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF13354E),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriorityBadge(BuildContext context, String? priority) {
    if (priority == null) return const SizedBox.shrink();
    return Row(
      children: [
        const Icon(Icons.priority_high, color: Color(0xFF13354E), size: 16),
        wGap8,
        Text(
          "${priority.toUpperCase()} ${context.tr.priority_assignment_caps}",
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildCompensationCard(BuildContext context, String? price) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Text(
            context.tr.estimated_compensation,
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF64748B),
            ),
          ),
          hGap8,
          Text(
            "${price ?? '0.00'} ${context.tr.nis_currency}",
            style: TextStyle(
              fontSize: 36.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF13354E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF13354E), size: 20),
        wGap12,
        Text(
          title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF13354E),
          ),
        ),
      ],
    );
  }

  Widget _buildPatientCard(
    BuildContext context,
    PatientModel? patient,
    ServiceModel? service,
  ) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                        fontSize: 14.sp,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              if (patient?.phone != null)
                IconButton(
                  onPressed: () {}, // TODO: Implement call
                  icon: const Icon(
                    Icons.phone_in_talk,
                    color: Color(0xFF10B981),
                  ),
                ),
            ],
          ),
          hGap20,
          _buildPatientDetailRow(
            Icons.medical_services_outlined,
            context.tr.service_requested_label,
            service?.name ?? "N/A",
          ),
          if (service?.durationMinutes != null) ...[
            hGap16,
            _buildPatientDetailRow(
              Icons.timer_outlined,
              context.tr.duration_label,
              "${service!.durationMinutes} ${context.tr.minutes_label}",
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPatientDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(icon, color: const Color(0xFF13354E), size: 18),
        ),
        wGap16,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: const Color(0xFF94A3B8),
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF13354E),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLocationCard(BuildContext context, AddressModel? address) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 200.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
              image: const DecorationImage(
                image: AssetImage("assets/images/map_bg.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: const Center(
              child: Icon(Icons.location_pin, color: Colors.red, size: 48),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${address?.street ?? ''}, ${address?.houseNumber ?? ''}",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF13354E),
                  ),
                ),
                hGap4,
                Text(
                  "${address?.city ?? ''}${address?.apartmentNumber != null ? ' • ${context.tr.apartment_label} ${address?.apartmentNumber}' : ''}",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesCard(String notes) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Text(
        notes,
        style: TextStyle(
          fontSize: 14.sp,
          color: const Color(0xFF13354E),
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return BlocBuilder<AssignmentsCubit, AssignmentsState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          acceptAssignmentLoading: () => true,
          declineAssignmentLoading: () => true,
          orElse: () => false,
        );

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: isLoading
                    ? null
                    : () {
                        if (assignment.assignmentId != null) {
                          context.read<AssignmentsCubit>().acceptAssignment(
                            assignment.assignmentId!,
                          );
                        }
                      },
                icon: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.check_circle_outline),
                label: Text(context.tr.accept_assignment),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 60.h),
                  backgroundColor: const Color(0xFF13354E),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  elevation: 0,
                ),
              ),
              hGap12,
              TextButton.icon(
                onPressed: isLoading
                    ? null
                    : () {
                        if (assignment.assignmentId != null) {
                          context.read<AssignmentsCubit>().declineAssignment(
                            assignment.assignmentId!,
                          );
                        }
                      },
                icon: const Icon(Icons.close),
                label: Text(context.tr.decline_label),
                style: TextButton.styleFrom(
                  minimumSize: Size(double.infinity, 60.h),
                  foregroundColor: const Color(0xFF64748B),
                  backgroundColor: const Color(0xFFE2E8F0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
