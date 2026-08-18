import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_details_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';

class VisitExecutionView extends StatefulWidget {
  const VisitExecutionView({required this.visitId, super.key});
  final int visitId;

  @override
  State<VisitExecutionView> createState() => _VisitExecutionViewState();
}

class _VisitExecutionViewState extends State<VisitExecutionView> {
  bool isArrived = false;
  bool isTreatmentStarted = false;
  VisitDetailsData? visitDetails;

  @override
  void initState() {
    super.initState();
    context.read<AssignmentsCubit>().getVisitDetails(widget.visitId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AssignmentsCubit, AssignmentsState>(
      listener: (context, state) {
        state.maybeWhen(
          getVisitDetailsSuccess: (details) {
            setState(() {
              visitDetails = details;
              isArrived =
                  details.status == 'arrived' ||
                  details.status == 'in_treatment';
              isTreatmentStarted = details.status == 'in_treatment';
            });
          },
          getVisitDetailsError: (message) =>
              AppHelper.showToast(message, isError: true),
          orElse: () {},
        );
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              context.tr.visit_execution_title,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF13354E),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.info_outline, color: Color(0xFF13354E)),
                onPressed: () {},
              ),
              wGap8,
            ],
          ),
          body: state.maybeWhen(
            getVisitDetailsLoading: () => const Center(
              child: CircularProgressIndicator(color: Color(0xFF13354E)),
            ),
            orElse: () => visitDetails == null
                ? Center(child: Text(context.tr.no_visit_details))
                : SingleChildScrollView(
                    padding: EdgeInsets.all(24.w),
                    child: Column(
                      children: [
                        _buildStatusHeader(),
                        hGap24,
                        if (!isArrived) ...[
                          _buildPatientVerification(),
                        ] else ...[
                          _buildTreatmentInfo(),
                        ],
                      ],
                    ),
                  ),
          ),
          bottomNavigationBar: visitDetails != null
              ? _buildBottomButton()
              : null,
        );
      },
    );
  }

  Widget _buildStatusHeader() {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.status_label_caps,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF64748B),
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  isTreatmentStarted
                      ? context.tr.visit_in_progress
                      : (isArrived
                            ? context.tr.ready_for_check_in
                            : context.tr.awaiting_check_in),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF13354E),
                  ),
                ),
              ],
            ),
          ),
          if (!isArrived) ...[
            wGap16,
            SizedBox(
              width: 120.w,
              child: ElevatedButton.icon(
                onPressed: () {
                  // This is just UI state for now, arrival is usually done in tracking
                  setState(() => isArrived = true);
                },
                icon: Icon(Icons.location_on, size: 20.sp),
                label: Text(
                  context.tr.arrived_label,
                  style: TextStyle(fontSize: 14.sp),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF13354E),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.zero,
                  minimumSize: Size(0, 48.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }


  Widget _buildPatientVerification() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.patient_verification,
          style: TextStyle(
            fontSize: 22.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
        hGap16,
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: const Color(0xFFF1F5F9)),
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16.r),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    height: 200.h,
                    color: const Color(0xFFE2E8F0),
                    child: Center(
                      child: Icon(
                        Icons.badge_outlined,
                        size: 64.sp,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: EdgeInsets.all(20.r),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.tr.photo_id_check,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF13354E),
                            ),
                          ),
                          hGap4,
                          Text(
                            context.tr.photo_id_check_desc,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    wGap16,
                    Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: const Color(0xFF13354E),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: const Icon(
                        Icons.qr_code_scanner,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        hGap24,
        Row(
          children: [
            SizedBox(
              height: 24.h,
              width: 24.w,
              child: Checkbox(value: true, onChanged: (v) {}),
            ),
            wGap8,
            Expanded(
              child: Text(
                context.tr.consent_confirmed,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF13354E),
                ),
              ),
            ),
          ],
        ),
        hGap32,
        _buildExceptionSection(),
      ],
    );
  }

  Widget _buildExceptionSection() {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFFEE2E2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.error_outline, color: Color(0xFFEF4444)),
              wGap8,
              Text(
                context.tr.exceptions_label,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFFEF4444),
                ),
              ),
            ],
          ),
          hGap12,
          Text(
            context.tr.exceptions_desc,
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFFEF4444).withValues(alpha: 0.8),
            ),
          ),
          hGap16,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: const Color(0xFFFEE2E2)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                hint: Text(context.tr.select_cancel_reason),
                items: [
                  DropdownMenuItem(
                    value: "1",
                    child: Text(context.tr.reason_patient_not_home),
                  ),
                  DropdownMenuItem(
                    value: "2",
                    child: Text(context.tr.reason_safety_concern),
                  ),
                  DropdownMenuItem(
                    value: "3",
                    child: Text(context.tr.reason_medical_emergency),
                  ),
                ],
                onChanged: (v) {},
              ),
            ),
          ),
          hGap16,
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.cancel_outlined, color: Color(0xFFEF4444)),
            label: Text(context.tr.cannot_proceed),
            style: OutlinedButton.styleFrom(
              minimumSize: Size(double.infinity, 50.h),
              foregroundColor: const Color(0xFFEF4444),
              side: const BorderSide(color: Color(0xFFEF4444)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTreatmentInfo() {
    return Column(
      children: [
        _buildPatientSummaryCard(),
        hGap24,
        _buildTreatmentDurationCard(),
        hGap24,
        _buildVitalInstructionsCard(),
        hGap24,
        _buildVitalsButton(),
        hGap16,
        _buildMedicationAdminButton(),
        hGap16,
        _buildSoapNoteButton(),
        hGap16,
        _buildReportButton(),
        hGap16,
        _buildLocationVerifiedBadge(),
      ],
    );
  }



  Widget _buildPatientSummaryCard() {
    final patient = visitDetails?.patient;
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30.r,
            backgroundColor: const Color(0xFFE2E8F0),
            child: Icon(
              Icons.person,
              color: const Color(0xFF64748B),
              size: 30.sp,
            ),
          ),
          wGap16,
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
                  "${patient?.age ?? ''} ${context.tr.yrs_label} • ${patient?.gender ?? ''}",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF64748B),
                  ),
                ),
                hGap8,
                Row(
                  children: [
                    _buildIconLabel(Icons.phone, context.tr.call_action),
                    wGap16,
                    _buildIconLabel(
                      Icons.chat_bubble,
                      context.tr.message_action,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconLabel(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 14, color: const Color(0xFF13354E)),
        wGap4,
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
      ],
    );
  }

  Widget _buildTreatmentDurationCard() {
    final service = visitDetails?.service;
    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Text(
            context.tr.estimated_duration,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF64748B),
              letterSpacing: 1,
            ),
          ),
          hGap8,
          Text(
            "${service?.durationMinutes ?? '--'} ${context.tr.min_label}",
            style: TextStyle(
              fontSize: 32.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF13354E),
            ),
          ),
          hGap8,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isTreatmentStarted
                      ? const Color(0xFF10B981)
                      : const Color(0xFF94A3B8),
                  shape: BoxShape.circle,
                ),
              ),
              wGap8,
              Text(
                isTreatmentStarted
                    ? context.tr.treatment_in_progress
                    : context.tr.awaiting_start,
                style: const TextStyle(color: Color(0xFF64748B)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVitalInstructionsCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFFEF3C7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: Color(0xFFD97706)),
              wGap8,
              Expanded(
                child: Text(
                  context.tr.clinical_notes,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFFB45309),
                  ),
                ),
              ),
            ],
          ),
          hGap12,
          Text(
            visitDetails?.notes ?? context.tr.no_clinical_notes,
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFFB45309),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportButton() {
    return InkWell(
      onTap: () {
        context.pushNamed(
          visitReportPageRoute,
          arguments: widget.visitId,
        );
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: const Icon(
                Icons.assignment_outlined,
                color: Color(0xFF13354E),
              ),
            ),
            wGap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr.visit_report_btn,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF13354E),
                    ),
                  ),
                  Text(
                    context.tr.visit_report_desc,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFFE2E8F0)),
          ],
        ),
      ),
    );
  }

  Widget _buildVitalsButton() {
    return InkWell(
      onTap: () {
        context.pushNamed(
          vitalSignsEntryPageRoute,
          arguments: widget.visitId,
        );
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: const Icon(
                Icons.assignment_outlined,
                color: Color(0xFF13354E),
              ),
            ),
            wGap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr.vital_signs_btn,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF13354E),
                    ),
                  ),
                  Text(
                    context.tr.vital_signs_desc,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.monitor_heart_rounded, color: Color(0xFFE2E8F0)),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicationAdminButton() {
    return InkWell(
      onTap: () {
        context.pushNamed(
          medicationAdministrationPageRoute,
          arguments: widget.visitId,
        );
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: const Icon(
                Icons.medication_outlined,
                color: Color(0xFF13354E),
              ),
            ),
            wGap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr.medication_administration,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF13354E),
                    ),
                  ),
                  Text(
                    context.tr.log_medication_desc,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFF94A3B8),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFFE2E8F0)),
          ],
        ),
      ),
    );
  }

  Widget _buildSoapNoteButton() {
    return InkWell(
      onTap: () {
        context.pushNamed(
          soapNoteViewPageRoute,
          arguments: {
            'visitId': widget.visitId,
            'patientName': visitDetails?.patient?.fullName ?? context.tr.patient,
          },
        );
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: const Icon(
                Icons.auto_awesome_outlined,
                color: Color(0xFF13354E),
              ),
            ),
            wGap16,
            Expanded(
              child: Text(
                context.tr.soap_note_draft,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF13354E),
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFFE2E8F0)),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationVerifiedBadge() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Color(0xFF94A3B8)),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.location_status,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF13354E),
                  ),
                ),
                Text(
                  isArrived
                      ? context.tr.arrived_at_location
                      : context.tr.distance_tracking_active,
                  style: TextStyle(
                    fontSize: 12.sp,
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

  Widget _buildBottomButton() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: SafeArea(
        child: ElevatedButton(
          onPressed: () {
            if (isArrived) {
              context.pushNamed(
                patientDocumentationPageRoute,
                arguments: widget.visitId,
              );
            } else {
              context.pushNamed(
                visitTrackingPageRoute,
                arguments: widget.visitId,
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF13354E),
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 60.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
            elevation: 0,
          ),
          child: Text(
            isArrived
                ? context.tr.start_assessment
                : context.tr.continue_to_assessment,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
