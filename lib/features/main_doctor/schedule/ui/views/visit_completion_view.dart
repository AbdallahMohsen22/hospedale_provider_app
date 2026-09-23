import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';

class VisitCompletionView extends StatefulWidget {
  const VisitCompletionView({required this.visitId, super.key});
  final int visitId;

  @override
  State<VisitCompletionView> createState() => _VisitCompletionViewState();
}

class _VisitCompletionViewState extends State<VisitCompletionView> {
  bool _isComplete = true;
  bool _escalationRequired = false;
  bool _medicationReconciled = true;
  bool _carePlanUpdated = false;
  int? _selectedReasonId;
  List<Map<String, dynamic>> _reasons = [];
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<AssignmentsCubit>().getVisitOutcomeReasons();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<AssignmentsCubit>().submitCompletionReport(widget.visitId, {
      'outcome': _isComplete ? 'complete' : 'incomplete',
      if (_selectedReasonId != null) 'reason_id': _selectedReasonId,
      if (_notesController.text.isNotEmpty) 'notes': _notesController.text,
      'escalation_required': _escalationRequired,
      'status': 'final',
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AssignmentsCubit, AssignmentsState>(
      listener: (context, state) {
        state.maybeWhen(
          getOutcomeReasonsSuccess: (reasons) =>
              setState(() => _reasons = reasons),
          submitCompletionSuccess: (data) {
            AppHelper.showToast(context.tr.visit_completion_submitted);
            Navigator.pushReplacementNamed(
              context,
              visitSummaryPageRoute,
              arguments: {
                'visitId': widget.visitId,
                ...data,
              },
            );
          },
          submitCompletionError: (message) =>
              AppHelper.showToast(message, isError: true),
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isSubmitting = state.maybeWhen(
          submitCompletionLoading: () => true,
          orElse: () => false,
        );
        return Scaffold(
          backgroundColor: context.customColors.scaffoldBackground,
          appBar: AppBar(
            backgroundColor: context.customColors.surface,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.close, color: context.customColors.textPrimary),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              context.tr.visit_completion_title,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildOutcomeSection(),
                hGap24,

                _buildReasonDropdown(),
                hGap24,

                Text(
                  context.tr.notes_label,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textSecondary,
                  ),
                ),
                hGap8,
                TextField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: context.customColors.surface,
                    hintText: context.tr.visit_completion_notes_hint,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color: context.customColors.borderStrong,
                      ),
                    ),
                  ),
                ),
                hGap24,
                Text(
                  context.tr.priority_actions,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                hGap16,
                _buildPriorityItem(
                  Icons.warning_amber_rounded,
                  context.tr.escalation_required_label,
                  context.tr.escalation_required_desc,
                  context.customColors.dangerBg,
                  context.customColors.danger,
                  isSwitch: true,
                  switchValue: _escalationRequired,
                  onSwitchChanged: (v) =>
                      setState(() => _escalationRequired = v),
                ),
                hGap12,
                _buildPriorityItem(
                  Icons.medication_outlined,
                  context.tr.medication_reconciliation,
                  context.tr.medication_reconciliation_desc,
                  context.customColors.scaffoldBackground,
                  context.customColors.textPrimary,
                  isChecked: _medicationReconciled,
                  onCheckedTap: () => setState(
                    () => _medicationReconciled = !_medicationReconciled,
                  ),
                ),
                hGap12,
                _buildPriorityItem(
                  Icons.assignment_outlined,
                  context.tr.plan_of_care_update,
                  context.tr.plan_of_care_update_desc,
                  context.customColors.scaffoldBackground,
                  context.customColors.textPrimary,
                  isChecked: _carePlanUpdated,
                  onCheckedTap: () =>
                      setState(() => _carePlanUpdated = !_carePlanUpdated),
                ),
                hGap32,
                ElevatedButton.icon(
                  onPressed: isSubmitting ? null : _submit,
                  icon: isSubmitting
                      ? SizedBox(
                          width: 18.w,
                          height: 18.h,
                          child: const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.edit_note),
                  label: Text(context.tr.sign_and_submit),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.customColors.brandPrimary,
                    foregroundColor: context.customColors.onBrandPrimary,
                    minimumSize: Size(double.infinity, 60.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                  ),
                ),
                hGap20,
                Center(
                  child: Text(
                    context.tr.sign_confirm_desc,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textMuted,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                hGap40,
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOutcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.visit_outcome,
          style: TextStyle(
            fontSize: 22.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
        hGap16,
        Row(
          children: [
            Expanded(
              child: _buildChoiceChip(context.tr.outcome_complete, true),
            ),
            wGap12,
            Expanded(
              child: _buildChoiceChip(context.tr.outcome_incomplete, false),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildChoiceChip(String label, bool value) {
    final isSelected = _isComplete == value;
    return GestureDetector(
      onTap: () => setState(() => _isComplete = value),
      child: Container(
        height: 56.h,
        decoration: BoxDecoration(
          color: isSelected
              ? context.customColors.brandPrimary
              : context.customColors.surfaceMuted,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: isSelected
                  ? context.customColors.onBrandPrimary
                  : context.customColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  /// GET /doctor/visit-outcome-reasons sends `name_en`/`name_ar`/`name_he`
  /// alongside a bare `name` (the backend-default/English copy) - picks the
  /// variant matching the app's current language, falling back to `name`
  /// when that specific translation is missing.
  String _localizedReasonName(BuildContext context, Map<String, dynamic> r) {
    final languageCode = Localizations.localeOf(context).languageCode;
    final localized = switch (languageCode) {
      'ar' => r['name_ar'],
      'he' => r['name_he'],
      _ => r['name_en'],
    }?.toString();
    if (localized != null && localized.isNotEmpty) return localized;
    return (r['name'] ?? r['reason'] ?? r['label'] ?? '').toString();
  }

  Widget _buildReasonDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.primary_reason_for_outcome,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: context.customColors.textSecondary,
          ),
        ),
        hGap8,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: context.customColors.surface,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: context.customColors.borderStrong),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              isExpanded: true,
              value: _selectedReasonId,
              hint: Text(context.tr.select_reason),
              items: _reasons
                  .map(
                    (r) => DropdownMenuItem<int>(
                      value: (r['id'] as num?)?.toInt(),
                      child: Text(_localizedReasonName(context, r)),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _selectedReasonId = v),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriorityItem(
    IconData icon,
    String title,
    String subtitle,
    Color bgColor,
    Color iconColor, {
    bool isSwitch = false,
    bool switchValue = false,
    ValueChanged<bool>? onSwitchChanged,
    bool? isChecked,
    VoidCallback? onCheckedTap,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          wGap16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: iconColor.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (isSwitch)
            Switch(
              value: switchValue,
              onChanged: onSwitchChanged,
              activeThumbColor: context.customColors.brandPrimary,
            ),
          if (isChecked != null)
            GestureDetector(
              onTap: onCheckedTap,
              child: Icon(
                isChecked ? Icons.check_circle : Icons.circle_outlined,
                color: isChecked
                    ? context.customColors.brandPrimary
                    : context.customColors.hintDisabled,
                size: 24,
              ),
            ),
        ],
      ),
    );
  }
}
