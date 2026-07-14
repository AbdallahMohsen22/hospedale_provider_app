import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';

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
  final _signatureController = TextEditingController();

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

  void _submit() {
    if (_formKey.currentState!.validate()) {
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
          'signature': _signatureController.text,
        },
      );
    }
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
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              context.tr.clinical_report,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF13354E),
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
                      color: const Color(0xFF13354E),
                    ),
                  ),
                  hGap8,
                  Text(
                    context.tr.report_description,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF64748B),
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
                  _buildTextField(
                    controller: _signatureController,
                    label: context.tr.doctor_signature,
                    hint: context.tr.doctor_signature_hint,
                    icon: Icons.draw_outlined,
                    validator: (v) => v?.isEmpty ?? true ? context.tr.signature_is_required : null,
                  ),
                  hGap32,
                  ElevatedButton(
                    onPressed: isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 56.h),
                      backgroundColor: const Color(0xFF10B981),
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
            color: const Color(0xFF13354E),
          ),
        ),
        hGap8,
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          style: TextStyle(fontSize: 14.sp, color: const Color(0xFF13354E)),
          validator: validator ?? (value) {
            if (value == null || value.isEmpty) {
              return context.tr.field_is_required;
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: const Color(0xFF94A3B8), fontSize: 14.sp),
            prefixIcon: icon != null ? Icon(icon, color: const Color(0xFF94A3B8), size: 20) : null,
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          ),
        ),
      ],
    );
  }
}
