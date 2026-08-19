import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/logic/service_request_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/logic/service_request_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/ui/views/request_submitted_view.dart';

class LabTestRequestView extends StatefulWidget {
  const LabTestRequestView({
    required this.visitId,
    required this.patientName,
    super.key,
  });
  final int visitId;
  final String patientName;

  @override
  State<LabTestRequestView> createState() => _LabTestRequestViewState();
}

class _LabTestRequestViewState extends State<LabTestRequestView> {
  final Set<String> _selectedTests = {};
  String _priority = 'routine';
  final _notesController = TextEditingController();

  static const _tests = ['CBC', 'CMP', 'Lipid Profile', 'HbA1c', 'TSH'];
  static const _testSubtitles = {
    'CBC': 'FULL BLOOD COUNT',
    'CMP': 'METABOLIC PANEL',
    'Lipid Profile': 'CHOLESTEROL',
    'HbA1c': 'GLUCOSE AVG',
    'TSH': 'THYROID STIM',
  };
  static const _testIcons = {
    'CBC': Icons.opacity,
    'CMP': Icons.science_outlined,
    'Lipid Profile': Icons.water_drop_outlined,
    'HbA1c': Icons.show_chart,
    'TSH': Icons.medical_information_outlined,
  };

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ServiceRequestCubit, ServiceRequestState>(
      listenWhen: (p, c) => p.result != c.result && c.result != null,
      listener: (context, state) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => RequestSubmittedView(result: state.result!),
          ),
        );
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: context.customColors.scaffoldBackground,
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
              context.tr.request_lab_test,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ),
          body: ResponsiveScaffoldBody(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                Container(
                  padding: EdgeInsets.all(14.r),
                  decoration: BoxDecoration(
                    color: context.customColors.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: context.customColors.border),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20.r,
                        backgroundColor: context.customColors.surfaceMuted,
                        child: Icon(
                          Icons.person,
                          color: context.customColors.textMuted,
                        ),
                      ),
                      wGap12,
                      Text(
                        widget.patientName,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                hGap20,
                Row(
                  children: [
                    Icon(
                      Icons.biotech_outlined,
                      color: context.customColors.textPrimary,
                      size: 18,
                    ),
                    wGap8,
                    Text(
                      context.tr.select_lab_tests,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                hGap12,
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                  childAspectRatio: 1.5,
                  children: _tests.map(_buildTestCard).toList(),
                ),
                hGap20,
                Row(
                  children: [
                    Icon(
                      Icons.priority_high,
                      color: context.customColors.warning,
                      size: 18,
                    ),
                    wGap8,
                    Text(
                      context.tr.order_priority,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                hGap12,
                Row(
                  children: [
                    Expanded(
                      child: _priorityChip(
                        'routine',
                        context.tr.routine_label,
                        context.tr.hours_24_48,
                      ),
                    ),
                    wGap12,
                    Expanded(
                      child: _priorityChip(
                        'urgent',
                        context.tr.urgent_label,
                        context.tr.hours_4_6,
                      ),
                    ),
                  ],
                ),
                hGap12,
                _priorityChip(
                  'stat',
                  context.tr.stat_label,
                  context.tr.immediate_label,
                  fullWidth: true,
                  isDanger: true,
                ),
                hGap20,
                Text(
                  context.tr.clinical_notes,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                hGap8,
                TextField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: context.tr.indicate_symptoms_hint,
                    filled: true,
                    fillColor: context.customColors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color: context.customColors.borderStrong,
                      ),
                    ),
                  ),
                ),
                hGap20,
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: context.customColors.brandPrimary,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.tr.selected_tests,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.white.withValues(alpha: 0.7),
                            ),
                          ),
                          Text(
                            '${_selectedTests.length}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      hGap12,
                      ElevatedButton(
                        onPressed: _selectedTests.isEmpty || state.isSubmitting
                            ? null
                            : () => context
                                  .read<ServiceRequestCubit>()
                                  .submitLabRequest(
                                    visitId: widget.visitId,
                                    tests: _selectedTests.toList(),
                                    priority: _priority,
                                    notes: _notesController.text,
                                  ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.customColors.accentBlue,
                          disabledBackgroundColor: context
                              .customColors
                              .accentBlue
                              .withValues(alpha: 0.4),
                          foregroundColor: Colors.white,
                          minimumSize: Size(double.infinity, 52.h),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: state.isSubmitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                context.tr.submit_request,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      ),
                    ],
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

  Widget _buildTestCard(String test) {
    final selected = _selectedTests.contains(test);
    return GestureDetector(
      onTap: () => setState(
        () => selected ? _selectedTests.remove(test) : _selectedTests.add(test),
      ),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: selected
                ? context.customColors.textPrimary
                : context.customColors.borderStrong,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  _testIcons[test],
                  color: context.customColors.textPrimary,
                  size: 20,
                ),
                Icon(
                  selected ? Icons.check_box : Icons.check_box_outline_blank,
                  color: selected
                      ? context.customColors.textPrimary
                      : context.customColors.hintDisabled,
                  size: 18,
                ),
              ],
            ),
            const Spacer(),
            Text(
              test,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            Text(
              _testSubtitles[test] ?? '',
              style: TextStyle(
                fontSize: 9.sp,
                color: context.customColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _priorityChip(
    String value,
    String label,
    String subtitle, {
    bool fullWidth = false,
    bool isDanger = false,
  }) {
    final selected = _priority == value;
    final color = isDanger
        ? context.customColors.dangerStrong
        : context.customColors.textPrimary;
    return GestureDetector(
      onTap: () => setState(() => _priority = value),
      child: Container(
        width: fullWidth ? double.infinity : null,
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: selected
              ? (isDanger
                    ? context.customColors.dangerBg
                    : context.customColors.accentBlueBg)
              : context.customColors.surface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: selected ? color : context.customColors.borderStrong,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 10.sp,
                color: context.customColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
