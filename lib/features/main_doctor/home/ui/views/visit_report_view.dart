import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';
import 'package:signature/signature.dart';

class VisitReportView extends StatefulWidget {
  const VisitReportView({required this.visitId, super.key});
  final int visitId;

  @override
  State<VisitReportView> createState() => _VisitReportViewState();
}

class _VisitReportViewState extends State<VisitReportView> {
  final _formKey = GlobalKey<FormState>();

  final _chiefComplaintController = TextEditingController();
  final _historyController = TextEditingController();
  final _physicalExamController = TextEditingController();
  final _findingsController = TextEditingController();
  final _assessmentController = TextEditingController();
  final _treatmentGivenController = TextEditingController();
  final _followUpNeededController = TextEditingController();
  late SignatureController _signatureController;
  bool _signatureMissing = false;
  bool _signatureThemeApplied = false;

  @override
  void initState() {
    super.initState();
    // penColor needs context.customColors (Theme.of), which isn't available
    // yet in initState - construct with a placeholder and re-create with the
    // real theme-aware color in didChangeDependencies below.
    _signatureController = SignatureController(penStrokeWidth: 3);
    _attachSignatureListener();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_signatureThemeApplied) {
      _signatureThemeApplied = true;
      final placeholder = _signatureController;
      _signatureController = SignatureController(
        penStrokeWidth: 3,
        penColor: context.customColors.textPrimary,
      );
      _attachSignatureListener();
      placeholder.dispose();
    }
  }

  // Repaint the pad's empty-state hint and clear any validation error as
  // soon as the doctor starts/stops drawing.
  void _attachSignatureListener() {
    _signatureController.addListener(() {
      if (_signatureMissing && _signatureController.isNotEmpty) {
        setState(() => _signatureMissing = false);
      } else {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _chiefComplaintController.dispose();
    _historyController.dispose();
    _physicalExamController.dispose();
    _findingsController.dispose();
    _assessmentController.dispose();
    _treatmentGivenController.dispose();
    _followUpNeededController.dispose();
    _signatureController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final formValid = _formKey.currentState!.validate();
    final hasSignature = _signatureController.isNotEmpty;
    setState(() => _signatureMissing = !hasSignature);
    if (!formValid || !hasSignature) return;

    final pngBytes = await _signatureController.toPngBytes();
    if (!mounted) return;

    context.read<AssignmentsCubit>().submitReport(
      widget.visitId,
      {
        'chief_complaint': _chiefComplaintController.text,
        'history': _historyController.text,
        'physical_exam': _physicalExamController.text,
        'findings': _findingsController.text,
        'assessment': _assessmentController.text,
        'treatment_given': _treatmentGivenController.text,
        'follow_up_needed': _followUpNeededController.text,
        'signature': pngBytes != null ? base64Encode(pngBytes) : '',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AssignmentsCubit, AssignmentsState>(
      listener: (context, state) {
        state.maybeWhen(
          submitReportSuccess: (data) {
            AppHelper.showToast(context.tr.report_submitted_success);
            Navigator.pop(context);
          },
          submitReportError: (msg) => AppHelper.showToast(msg, isError: true),
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          submitReportLoading: () => true,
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
              context.tr.clinical_report,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(24.r),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr.patient_assessment,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  hGap8,
                  Text(
                    context.tr.report_description,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: context.customColors.textSecondary,
                    ),
                  ),
                  hGap24,
                  _buildTextField(
                    controller: _chiefComplaintController,
                    label: context.tr.chief_complaint,
                    hint: context.tr.chief_complaint_hint,
                    icon: Icons.personal_injury_outlined,
                  ),
                  hGap16,
                  _buildTextField(
                    controller: _historyController,
                    label: context.tr.history_present_illness,
                    hint: context.tr.history_present_illness_hint,
                    icon: Icons.history_outlined,
                    maxLines: 3,
                  ),
                  hGap16,
                  _buildTextField(
                    controller: _physicalExamController,
                    label: context.tr.physical_examination,
                    hint: context.tr.physical_examination_hint,
                    icon: Icons.badge_outlined,
                    maxLines: 3,
                  ),
                  hGap16,
                  _buildTextField(
                    controller: _findingsController,
                    label: context.tr.clinical_findings,
                    hint: context.tr.clinical_findings_hint,
                    icon: Icons.remove_red_eye_outlined,
                    maxLines: 2,
                  ),
                  hGap16,
                  _buildTextField(
                    controller: _assessmentController,
                    label: context.tr.assessment_diagnosis,
                    hint: context.tr.assessment_diagnosis_hint,
                    icon: Icons.analytics_outlined,
                  ),
                  hGap16,
                  _buildTextField(
                    controller: _treatmentGivenController,
                    label: context.tr.treatment_given,
                    hint: context.tr.treatment_given_hint,
                    icon: Icons.medication_outlined,
                    maxLines: 2,
                  ),
                  hGap16,
                  _buildTextField(
                    controller: _followUpNeededController,
                    label: context.tr.follow_up_needed,
                    hint: context.tr.follow_up_needed_hint,
                    icon: Icons.event_repeat_outlined,
                  ),
                  hGap24,
                  const Divider(),
                  hGap24,
                  _buildSignaturePad(),
                  hGap32,
                  ElevatedButton(
                    onPressed: isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 56.h),
                      backgroundColor: context.customColors.success,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            context.tr.submit_report,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                  ),
                  hGap40,
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: context.customColors.textPrimary,
          ),
        ),
        hGap8,
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          style: TextStyle(
            fontSize: 14.sp,
            color: context.customColors.textPrimary,
          ),
          validator:
              validator ??
              (value) {
                if (value == null || value.isEmpty) {
                  return context.tr.field_is_required;
                }
                return null;
              },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: context.customColors.textMuted,
              fontSize: 14.sp,
            ),
            prefixIcon: icon != null
                ? Icon(icon, color: context.customColors.textMuted, size: 20)
                : null,
            filled: true,
            fillColor: context.customColors.scaffoldBackground,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSignaturePad() {
    final isEmpty = _signatureController.isEmpty;
    final borderColor = _signatureMissing
        ? context.customColors.danger
        : (isEmpty
              ? context.customColors.borderStrong
              : context.customColors.brandPrimary);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.draw_outlined,
                  size: 16.sp,
                  color: context.customColors.textPrimary,
                ),
                wGap5,
                Text(
                  context.tr.doctor_signature,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ],
            ),
            AnimatedOpacity(
              opacity: isEmpty ? 0 : 1,
              duration: const Duration(milliseconds: 150),
              child: TextButton.icon(
                onPressed: isEmpty
                    ? null
                    : () => setState(_signatureController.clear),
                icon: const Icon(Icons.replay_outlined, size: 16),
                label: Text(
                  context.tr.clear_pad,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: TextButton.styleFrom(
                  foregroundColor: context.customColors.accentBlue,
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ),
          ],
        ),
        hGap8,
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 180.h,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                context.customColors.surface,
                context.customColors.scaffoldBackground,
              ],
            ),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: borderColor, width: isEmpty ? 1 : 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Guide baseline, like a physical signature line.
                Positioned(
                  left: 20.w,
                  right: 20.w,
                  bottom: 36.h,
                  child: Container(
                    height: 1,
                    color: context.customColors.borderStrong,
                  ),
                ),
                Positioned(
                  left: 16.w,
                  bottom: 14.h,
                  child: Icon(
                    Icons.close,
                    size: 14.sp,
                    color: context.customColors.hintDisabled,
                  ),
                ),
                IgnorePointer(
                  ignoring: true,
                  child: AnimatedOpacity(
                    opacity: isEmpty ? 1 : 0,
                    duration: const Duration(milliseconds: 150),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.gesture,
                          size: 28.sp,
                          color: context.customColors.hintDisabled,
                        ),
                        hGap6,
                        Text(
                          context.tr.sign_here_hint,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: context.customColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Signature(
                  controller: _signatureController,
                  backgroundColor: Colors.transparent,
                ),
              ],
            ),
          ),
        ),
        hGap6,
        if (_signatureMissing)
          Text(
            context.tr.signature_is_required,
            style: TextStyle(
              fontSize: 11.sp,
              color: context.customColors.danger,
            ),
          )
        else
          Text(
            context.tr.doctor_signature_hint,
            style: TextStyle(
              fontSize: 11.sp,
              color: context.customColors.textMuted,
            ),
          ),
      ],
    );
  }
}
