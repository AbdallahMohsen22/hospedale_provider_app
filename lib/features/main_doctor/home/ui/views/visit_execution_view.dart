import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_details_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class VisitExecutionView extends StatefulWidget {
  const VisitExecutionView({required this.visitId, super.key});
  final int visitId;

  @override
  State<VisitExecutionView> createState() => _VisitExecutionViewState();
}

class _VisitExecutionViewState extends State<VisitExecutionView> {
  bool isArrived = false;
  bool isTreatmentStarted = false;
  bool _patientVerified = false;
  bool _consentConfirmed = true;
  int? _selectedCancellationReasonId;
  List<Map<String, dynamic>> _cancellationReasons = [];
  VisitDetailsData? visitDetails;
  // Tracked separately from the cubit's `getVisitDetailsLoading` state:
  // initState() fires getVisitDetails() and getCancellationReasons() back
  // to back on the same shared AssignmentsCubit, and the latter's loading
  // state overwrites the former's almost immediately (both emit
  // synchronously before either network call resolves) - so relying on
  // `state.maybeWhen(getVisitDetailsLoading: ...)` made the skeleton
  // disappear and briefly show "no_visit_details" before the real response
  // arrived.
  bool _visitDetailsLoading = true;
  final _imagePicker = ImagePicker();
  File? _idPhoto;
  bool _idPhotoUploaded = false;

  @override
  void initState() {
    super.initState();
    context.read<AssignmentsCubit>().getVisitDetails(widget.visitId);
    context.read<AssignmentsCubit>().getCancellationReasons();
  }

  Future<void> _scanIdPhoto(ImageSource source) async {
    final image = await _imagePicker.pickImage(
      source: source,
      // A full-resolution camera photo (often 3000x4000px+) can be several
      // MB even at 85% JPEG quality, which the backend rejects with a 413.
      // Capping the longer edge keeps the ID legible while staying well
      // under any reasonable upload limit.
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 70,
    );
    if (image == null || !mounted) return;
    setState(() {
      _idPhoto = File(image.path);
      _idPhotoUploaded = false;
    });
    context.read<AssignmentsCubit>().uploadIdPhoto(widget.visitId, _idPhoto!);
  }

  Future<void> _showIdScanSheet() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            hGap12,
            Text(
              context.tr.scan_patient_id,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            hGap8,
            ListTile(
              leading: Icon(
                Icons.qr_code_scanner,
                color: context.customColors.textPrimary,
              ),
              title: Text(context.tr.scan_id_with_camera),
              onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
            ),
            ListTile(
              leading: Icon(
                Icons.photo_library_outlined,
                color: context.customColors.textPrimary,
              ),
              title: Text(context.tr.choose_from_gallery),
              onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
            ),
            hGap12,
          ],
        ),
      ),
    );
    if (source != null) await _scanIdPhoto(source);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AssignmentsCubit, AssignmentsState>(
      listener: (context, state) {
        state.maybeWhen(
          getVisitDetailsSuccess: (details) {
            setState(() {
              visitDetails = details;
              _visitDetailsLoading = false;
              isArrived =
                  details.status == 'arrived' ||
                  details.status == 'in_treatment' ||
                  details.status == 'completed';
              isTreatmentStarted =
                  details.status == 'in_treatment' ||
                  details.status == 'completed';
              // A visit already past "arrived" server-side was verified in
              // an earlier session (or verification isn't required by the
              // backend for this visit) - don't re-block on it.
              if (isTreatmentStarted) _patientVerified = true;
            });
          },
          getVisitDetailsError: (message) {
            setState(() => _visitDetailsLoading = false);
            AppHelper.showToast(message, isError: true);
          },
          getCancellationReasonsSuccess: (reasons) {
            setState(() => _cancellationReasons = reasons);
          },
          uploadIdPhotoSuccess: () {
            setState(() => _idPhotoUploaded = true);
            AppHelper.showToast(context.tr.id_photo_captured);
          },
          uploadIdPhotoError: (message) {
            setState(() => _idPhotoUploaded = false);
            AppHelper.showToast(message, isError: true);
          },
          verifyPatientSuccess: () {
            setState(() => _patientVerified = true);
            AppHelper.showToast(context.tr.patient_verified_success);
          },
          verifyPatientError: (message) =>
              AppHelper.showToast(message, isError: true),
          startTreatmentSuccess: (_) {
            setState(() => isTreatmentStarted = true);
            AppHelper.showToast(context.tr.treatment_started);
          },
          startTreatmentError: (message) =>
              AppHelper.showToast(message, isError: true),
          completeTreatmentSuccess: (_) {
            AppHelper.showToast(context.tr.treatment_completed);
            Navigator.pushReplacementNamed(
              context,
              visitCompletionPageRoute,
              arguments: widget.visitId,
            );
          },
          completeTreatmentError: (message) =>
              AppHelper.showToast(message, isError: true),
          cannotProceedSuccess: (message) {
            AppHelper.showToast(message);
            Navigator.pop(context);
          },
          cannotProceedError: (message) =>
              AppHelper.showToast(message, isError: true),
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isBusy = state.maybeWhen(
          verifyPatientLoading: () => true,
          startTreatmentLoading: () => true,
          completeTreatmentLoading: () => true,
          cannotProceedLoading: () => true,
          orElse: () => false,
        );
        final isUploadingId = state.maybeWhen(
          uploadIdPhotoLoading: () => true,
          orElse: () => false,
        );
        return Scaffold(
          backgroundColor: context.customColors.surface,
          appBar: AppBar(
            backgroundColor: context.customColors.surface,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: context.customColors.textPrimary,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              context.tr.visit_execution_title,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ),
          body: _visitDetailsLoading
              ? _buildVisitDetailsSkeleton()
              : visitDetails == null
              ? Center(child: Text(context.tr.no_visit_details))
              : SingleChildScrollView(
                  padding: EdgeInsets.all(24.w),
                  child: Column(
                    children: [
                      _buildStatusHeader(isBusy),
                      hGap24,
                      if (!_patientVerified) ...[
                        _buildPatientVerification(isBusy, isUploadingId),
                      ] else ...[
                        _buildTreatmentInfo(isBusy),
                      ],
                    ],
                  ),
                ),
          bottomNavigationBar: visitDetails != null
              ? _buildBottomButton(isBusy)
              : null,
        );
      },
    );
  }

  Widget _buildVisitDetailsSkeleton() {
    return AppSkeletonizer(
      enabled: true,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: context.customColors.borderStrong),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Bone.text(width: 70),
                        hGap8,
                        const Bone.text(width: 160, fontSize: 18),
                      ],
                    ),
                  ),
                  wGap16,
                  SizedBox(
                    width: 120.w,
                    height: 48.h,
                    child: const Bone.button(width: double.infinity),
                  ),
                ],
              ),
            ),
            hGap24,
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: context.customColors.scaffoldBackground,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: context.customColors.border),
              ),
              child: Row(
                children: [
                  Bone.circle(size: 60.r),
                  wGap16,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Bone.text(width: 140, fontSize: 20),
                        hGap8,
                        const Bone.text(width: 100),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            hGap24,
            Container(
              padding: EdgeInsets.all(24.r),
              decoration: BoxDecoration(
                color: context.customColors.scaffoldBackground,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Column(
                children: [
                  const Bone.text(width: 140),
                  hGap8,
                  const Bone.text(width: 90, fontSize: 32),
                  hGap8,
                  const Bone.text(width: 140),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusHeader(bool isBusy) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.surfaceMuted,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.borderStrong),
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
                    color: context.customColors.textSecondary,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  isTreatmentStarted
                      ? context.tr.visit_in_progress
                      : (_patientVerified
                            ? context.tr.ready_for_check_in
                            : context.tr.awaiting_check_in),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          if (!_patientVerified) ...[
            wGap16,
            SizedBox(
              width: 120.w,
              child: ElevatedButton.icon(
                onPressed: isBusy ? null : _attemptVerifyPatient,
                icon: Icon(Icons.location_on, size: 20.sp),
                label: Text(
                  context.tr.arrived_label,
                  style: TextStyle(fontSize: 14.sp),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.customColors.brandPrimary,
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

  bool get _idVerificationReady => _idPhoto != null && _idPhotoUploaded;

  void _attemptVerifyPatient() {
    if (!_idVerificationReady) {
      AppHelper.showToast(context.tr.scan_id_required, isError: true);
      return;
    }
    if (!_consentConfirmed) {
      AppHelper.showToast(context.tr.consent_required, isError: true);
      return;
    }
    context.read<AssignmentsCubit>().verifyPatient(
      widget.visitId,
      consentConfirmed: _consentConfirmed,
    );
  }

  Widget _buildPatientVerification(bool isBusy, bool isUploadingId) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.patient_verification,
          style: TextStyle(
            fontSize: 22.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
        hGap16,
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: context.customColors.scaffoldBackground,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: _idVerificationReady
                  ? context.customColors.success
                  : context.customColors.border,
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16.r),
                child: InkWell(
                  onTap: isUploadingId ? null : _showIdScanSheet,
                  borderRadius: BorderRadius.circular(12.r),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: SizedBox(
                      height: 200.h,
                      width: double.infinity,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          if (_idPhoto != null)
                            Image.file(_idPhoto!, fit: BoxFit.cover)
                          else
                            Container(
                              color: context.customColors.borderStrong,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.badge_outlined,
                                    size: 48.sp,
                                    color: context.customColors.textSecondary,
                                  ),
                                  hGap8,
                                  Text(
                                    context.tr.tap_to_scan_id,
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w700,
                                      color: context.customColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (isUploadingId)
                            Container(
                              color: Colors.black.withValues(alpha: 0.4),
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              ),
                            )
                          else if (_idPhoto != null)
                            Positioned(
                              top: 10.h,
                              right: 10.w,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: _idPhotoUploaded
                                      ? context.customColors.success
                                      : context.customColors.danger,
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _idPhotoUploaded
                                          ? Icons.check_circle
                                          : Icons.error_outline,
                                      size: 12.sp,
                                      color: Colors.white,
                                    ),
                                    wGap4,
                                    Text(
                                      _idPhotoUploaded
                                          ? context.tr.id_verified_caps
                                          : context.tr.upload_failed_caps,
                                      style: TextStyle(
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          if (_idPhoto != null && !isUploadingId)
                            Positioned(
                              bottom: 10.h,
                              right: 10.w,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 6.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.55),
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.replay,
                                      size: 12,
                                      color: Colors.white,
                                    ),
                                    wGap4,
                                    Text(
                                      context.tr.retake_label,
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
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
                              color: context.customColors.textPrimary,
                            ),
                          ),
                          hGap4,
                          Text(
                            context.tr.photo_id_check_desc,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: context.customColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    wGap16,
                    InkWell(
                      onTap: isUploadingId ? null : _showIdScanSheet,
                      borderRadius: BorderRadius.circular(12.r),
                      child: Container(
                        padding: EdgeInsets.all(12.r),
                        decoration: BoxDecoration(
                          color: context.customColors.brandPrimary,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(
                          _idVerificationReady
                              ? Icons.check
                              : Icons.qr_code_scanner,
                          color: Colors.white,
                        ),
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
              child: Checkbox(
                value: _consentConfirmed,
                onChanged: (v) =>
                    setState(() => _consentConfirmed = v ?? false),
              ),
            ),
            wGap8,
            Expanded(
              child: Text(
                context.tr.consent_confirmed,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: context.customColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        hGap32,
        _buildExceptionSection(isBusy),
      ],
    );
  }

  Widget _buildExceptionSection(bool isBusy) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.dangerBg,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.dangerBg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.error_outline,
                color: context.customColors.danger,
              ),
              wGap8,
              Text(
                context.tr.exceptions_label,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.danger,
                ),
              ),
            ],
          ),
          hGap12,
          Text(
            context.tr.exceptions_desc,
            style: TextStyle(
              fontSize: 14.sp,
              color: context.customColors.danger.withValues(alpha: 0.8),
            ),
          ),
          hGap16,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: context.customColors.dangerBg),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                isExpanded: true,
                value: _selectedCancellationReasonId,
                hint: Text(context.tr.select_cancel_reason),
                items: _cancellationReasons.isNotEmpty
                    ? _cancellationReasons
                          .map(
                            (r) => DropdownMenuItem<int>(
                              value: (r['id'] as num?)?.toInt(),
                              child: Text(
                                (r['reason'] ?? r['name'] ?? r['label'] ?? '')
                                    .toString(),
                              ),
                            ),
                          )
                          .toList()
                    : [
                        DropdownMenuItem(
                          value: 1,
                          child: Text(context.tr.reason_patient_not_home),
                        ),
                        DropdownMenuItem(
                          value: 2,
                          child: Text(context.tr.reason_safety_concern),
                        ),
                        DropdownMenuItem(
                          value: 3,
                          child: Text(context.tr.reason_medical_emergency),
                        ),
                      ],
                onChanged: (v) =>
                    setState(() => _selectedCancellationReasonId = v),
              ),
            ),
          ),
          hGap16,
          OutlinedButton.icon(
            onPressed: isBusy ? null : () => _handleCannotProceed(),
            icon: Icon(
              Icons.cancel_outlined,
              color: context.customColors.danger,
            ),
            label: Text(context.tr.cannot_proceed),
            style: OutlinedButton.styleFrom(
              minimumSize: Size(double.infinity, 50.h),
              foregroundColor: context.customColors.danger,
              side: BorderSide(color: context.customColors.danger),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleCannotProceed() {
    if (_selectedCancellationReasonId == null) {
      AppHelper.showToast(context.tr.select_cancel_reason, isError: true);
      return;
    }
    context.read<AssignmentsCubit>().cannotProceedWithVisit(
      widget.visitId,
      reasonId: _selectedCancellationReasonId!,
    );
  }

  Widget _buildTreatmentInfo(bool isBusy) {
    return Column(
      children: [
        _buildPatientSummaryCard(),
        hGap24,
        _buildTreatmentDurationCard(),
        hGap24,
        _buildVitalInstructionsCard(),
        hGap24,
        if (!isTreatmentStarted) ...[
          //_buildStartTreatmentPrompt(isBusy),
          const SizedBox.shrink(),
        ] else ...[
          _buildViewDetialsButton(),
          hGap16,
          _buildVitalsButton(),
          hGap16,
          _buildMedicationAdminButton(),
          hGap16,
          _buildSoapNoteButton(),
          hGap16,
          _buildIvReportButton(),
          hGap16,
          _buildReportButton(),
          hGap16,
          _buildCompleteVisitButton(isBusy),
        ],
        hGap16,
        _buildLocationVerifiedBadge(),
      ],
    );
  }

  Widget _buildStartTreatmentPrompt(bool isBusy) {
    return ElevatedButton.icon(
      onPressed: isBusy
          ? null
          : () => context.read<AssignmentsCubit>().startTreatment(
              widget.visitId,
            ),
      icon: isBusy
          ? SizedBox(
              width: 20.w,
              height: 20.h,
              child: const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : const Icon(Icons.play_circle_outline),
      label: Text(context.tr.start_treatment),
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 56.h),
        backgroundColor: context.customColors.success,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        elevation: 0,
      ),
    );
  }

  Widget _buildCompleteVisitButton(bool isBusy) {
    return ElevatedButton.icon(
      onPressed: isBusy
          ? null
          : () => context.read<AssignmentsCubit>().completeTreatment(
              widget.visitId,
            ),
      icon: isBusy
          ? SizedBox(
              width: 20.w,
              height: 20.h,
              child: const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : const Icon(Icons.check_circle_outline),
      label: Text(context.tr.complete_visit_btn),
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 56.h),
        backgroundColor: context.customColors.brandPrimary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        elevation: 0,
      ),
    );
  }

  Widget _buildPatientSummaryCard() {
    final patient = visitDetails?.patient;
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30.r,
            backgroundColor: context.customColors.borderStrong,
            child: Icon(
              Icons.person,
              color: context.customColors.textSecondary,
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
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  "${patient?.age ?? ''} ${context.tr.yrs_label} • ${patient?.gender ?? ''}",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: context.customColors.textSecondary,
                  ),
                ),
                hGap8,
                /*Row(
                  children: [
                    _buildIconLabel(Icons.phone, context.tr.call_action),
                    wGap16,
                    _buildIconLabel(
                      Icons.chat_bubble,
                      context.tr.message_action,
                    ),
                  ],
                ),*/
              ],
            ),
          ),
          /*wGap8,
          IconButton(
            onPressed: () => context.pushNamed(
              nurseVisitDetailPageRoute,
              arguments: widget.visitId,
            ),
            icon: Icon(
              Icons.visibility_outlined,
              color: context.customColors.brandPrimary,
            ),
            tooltip: context.tr.view_details_label,
          ),*/
        ],
      ),
    );
  }

  Widget _buildIconLabel(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 14, color: context.customColors.textPrimary),
        wGap4,
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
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
        color: context.customColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Text(
            context.tr.estimated_duration,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textSecondary,
              letterSpacing: 1,
            ),
          ),
          hGap8,
          Text(
            "${service?.durationMinutes ?? '--'} ${context.tr.min_label}",
            style: TextStyle(
              fontSize: 32.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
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
                      ? context.customColors.success
                      : context.customColors.textMuted,
                  shape: BoxShape.circle,
                ),
              ),
              wGap8,
              Text(
                isTreatmentStarted
                    ? context.tr.treatment_in_progress
                    : context.tr.awaiting_start,
                style: TextStyle(color: context.customColors.textSecondary),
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
        color: context.customColors.warningBg,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.warningBg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: context.customColors.warning,
              ),
              wGap8,
              Expanded(
                child: Text(
                  context.tr.clinical_notes,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.warning,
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
              color: context.customColors.warning,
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
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.assignment_outlined,
                color: context.customColors.textPrimary,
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
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  Text(
                    context.tr.visit_report_desc,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: context.customColors.borderStrong,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildViewDetialsButton() {
    return InkWell(
      onTap: () => context.pushNamed(
        nurseVisitDetailPageRoute,
        arguments: widget.visitId,
      ),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.visibility_outlined,
                color: context.customColors.textPrimary,
              ),
            ),
            wGap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr.view_details_label,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  Text(
                    context.tr.view_visit_details_desc,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: context.customColors.borderStrong,
            ),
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
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.monitor_heart_rounded,
                color: context.customColors.textPrimary,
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
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  Text(
                    context.tr.vital_signs_desc,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: context.customColors.borderStrong,
            ),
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
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.medication_outlined,
                color: context.customColors.textPrimary,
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
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  Text(
                    context.tr.log_medication_desc,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textMuted,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: context.customColors.borderStrong,
            ),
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
            'patientName':
                visitDetails?.patient?.fullName ?? context.tr.patient,
          },
        );
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.auto_awesome_outlined,
                color: context.customColors.textPrimary,
              ),
            ),
            wGap16,
            Expanded(
              child: Text(
                context.tr.soap_note_draft,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.textPrimary,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: context.customColors.borderStrong,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIvReportButton() {
    return InkWell(
      onTap: () {
        context.pushNamed(
          ivTreatmentReportPageRoute,
          arguments: widget.visitId,
        );
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.opacity_outlined,
                color: context.customColors.textPrimary,
              ),
            ),
            wGap16,
            Expanded(
              child: Text(
                context.tr.iv_treatment_report_link,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.textPrimary,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: context.customColors.borderStrong,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationVerifiedBadge() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surfaceMuted,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Icon(Icons.location_on, color: context.customColors.textMuted),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.location_status,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  isArrived
                      ? context.tr.arrived_at_location
                      : context.tr.distance_tracking_active,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.customColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton(bool isBusy) {
    String label;
    VoidCallback? onPressed;
    if (!_patientVerified) {
      label = context.tr.continue_to_assessment;
      onPressed = isBusy ? null : _attemptVerifyPatient;
    } else if (!isTreatmentStarted) {
      label = context.tr.start_treatment;
      onPressed = isBusy
          ? null
          : () => context.read<AssignmentsCubit>().startTreatment(
              widget.visitId,
            );
    } else {
      label = context.tr.patient_documentation;
      onPressed = () {
        context.pushNamed(
          patientDocumentationPageRoute,
          arguments: widget.visitId,
        );
      };
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: context.customColors.borderStrong),
        ),
      ),
      child: SafeArea(
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: context.customColors.brandPrimary,
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 60.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
            elevation: 0,
          ),
          child: isBusy
              ? SizedBox(
                  width: 24.w,
                  height: 24.h,
                  child: const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : Text(
                  label,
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
