import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';

class VitalSignsEntryView extends StatefulWidget {
  const VitalSignsEntryView({required this.visitId, super.key});
  final int visitId;

  @override
  State<VitalSignsEntryView> createState() => _VitalSignsEntryViewState();
}

class _VitalSignsEntryViewState extends State<VitalSignsEntryView> {
  final _formKey = GlobalKey<FormState>();

  final _tempController = TextEditingController();
  final _systolicController = TextEditingController();
  final _diastolicController = TextEditingController();
  final _heartRateController = TextEditingController();
  final _spo2Controller = TextEditingController();
  final _weightController = TextEditingController();
  final _glucoseController = TextEditingController();
  int? _painScore;
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _tempController.dispose();
    _systolicController.dispose();
    _diastolicController.dispose();
    _heartRateController.dispose();
    _spo2Controller.dispose();
    _weightController.dispose();
    _glucoseController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_painScore == null) {
      AppHelper.showToast(context.tr.pain_score_required, isError: true);
      return;
    }
    if (_formKey.currentState!.validate()) {
      context.read<AssignmentsCubit>().recordVitals(
        widget.visitId,
        {
          'temp_c': _tempController.text,
          'bp_systolic': _systolicController.text,
          'bp_diastolic': _diastolicController.text,
          'heart_rate': _heartRateController.text,
          'spo2': _spo2Controller.text,
          'weight_kg': _weightController.text,
          'glucose_mgdl': _glucoseController.text,
          'pain_score': _painScore.toString(),
          'clinical_notes': _notesController.text,
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AssignmentsCubit, AssignmentsState>(
      listener: (context, state) {
        state.maybeWhen(
          recordVitalsSuccess: (data) {
            AppHelper.showToast(context.tr.vitals_recorded_success);
            Navigator.pop(context);
          },
          recordVitalsError: (msg) => AppHelper.showToast(msg, isError: true),
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          recordVitalsLoading: () => true,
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
              context.tr.record_vitals,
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
                    context.tr.patient_vitals,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  hGap8,
                  Text(
                    context.tr.vitals_description,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: context.customColors.textSecondary,
                    ),
                  ),
                  hGap24,
                  _buildSectionTitle(context.tr.temp_bp),
                  hGap12,
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          controller: _tempController,
                          label: context.tr.temp_celsius_label,
                          hint: "37.0",
                          icon: Icons.thermostat_outlined,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  hGap16,
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          controller: _systolicController,
                          label: context.tr.systolic_label,
                          hint: "120",
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      wGap16,
                      Expanded(
                        child: _buildTextField(
                          controller: _diastolicController,
                          label: context.tr.diastolic_label,
                          hint: "80",
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  hGap24,
                  _buildSectionTitle(context.tr.heart_oxygen),
                  hGap12,
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          controller: _heartRateController,
                          label: context.tr.heart_rate_bpm_label,
                          hint: "75",
                          icon: Icons.favorite_border,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      wGap16,
                      Expanded(
                        child: _buildTextField(
                          controller: _spo2Controller,
                          label: context.tr.spo2_label,
                          hint: "98",
                          icon: Icons.air_outlined,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  hGap24,
                  _buildSectionTitle(context.tr.weight_glucose),
                  hGap12,
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          controller: _weightController,
                          label: context.tr.weight_kg_label,
                          hint: "70",
                          icon: Icons.monitor_weight_outlined,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      wGap16,
                      Expanded(
                        child: _buildTextField(
                          controller: _glucoseController,
                          label: context.tr.glucose_mgdl_label,
                          hint: "90",
                          icon: Icons.bloodtype_outlined,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  hGap24,
                  _buildSectionTitle(context.tr.other_observations),
                  hGap12,
                  _buildPainScorePicker(),
                  hGap16,
                  _buildTextField(
                    controller: _notesController,
                    label: context.tr.clinical_notes,
                    hint: context.tr.additional_notes_hint,
                    //icon: Icons.notes_outlined,
                    maxLines: 4,
                  ),
                  hGap32,
                  ElevatedButton(
                    onPressed: isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 56.h),
                      backgroundColor: context.customColors.brandPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            context.tr.save_vitals,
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

  (Color bg, Color fg) _painScoreColors(int score) {
    if (score <= 3) {
      return (context.customColors.successBg, context.customColors.success);
    }
    if (score <= 6) {
      return (context.customColors.warningBg, context.customColors.warning);
    }
    return (context.customColors.dangerBg, context.customColors.danger);
  }

  Widget _buildPainScorePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.sentiment_dissatisfied_outlined,
              size: 20.sp,
              color: context.customColors.textPrimary,
            ),
            wGap8,
            Text(
              context.tr.pain_score_label,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
        ),
        hGap12,
        // Row 1 (1-7) spans edge-to-edge; row 2 only has the three
        // "anchor" scores (8, 9, 10) spread the same way, so their
        // horizontal positions line up with the NO PAIN / MODERATE /
        // WORST PAIN legend directly beneath them.
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var score = 1; score <= 7; score++) _buildPainChip(score),
          ],
        ),
        hGap10,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildPainChip(8),
            _buildPainChip(9),
            _buildPainChip(10),
          ],
        ),
        hGap8,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.tr.no_pain_label,
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.success,
                letterSpacing: 0.5,
              ),
            ),
            Text(
              context.tr.moderate_pain_label,
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.warning,
                letterSpacing: 0.5,
              ),
            ),
            Text(
              context.tr.worst_pain_label,
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.danger,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPainChip(int score) {
    final isSelected = _painScore == score;
    final (bg, fg) = _painScoreColors(score);
    return GestureDetector(
      onTap: () => setState(() => _painScore = score),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: isSelected ? fg : bg,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: fg, width: isSelected ? 2 : 1),
        ),
        alignment: Alignment.center,
        child: Text(
          '$score',
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w800,
            color: isSelected ? Colors.white : fg,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w800,
        color: context.customColors.textMuted,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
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
          keyboardType: keyboardType,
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
}
