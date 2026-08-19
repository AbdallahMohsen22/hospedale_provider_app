import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/logic/service_request_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/logic/service_request_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/ui/views/request_submitted_view.dart';

class RadiologyRequestView extends StatefulWidget {
  const RadiologyRequestView({
    required this.visitId,
    required this.patientName,
    super.key,
  });
  final int visitId;
  final String patientName;

  @override
  State<RadiologyRequestView> createState() => _RadiologyRequestViewState();
}

class _RadiologyRequestViewState extends State<RadiologyRequestView> {
  String? _scanType;
  String? _region;
  String _priority = 'normal';
  final _notesController = TextEditingController();

  static const _scanTypes = {
    'X-Ray': Icons.grid_on,
    'MRI': Icons.blur_circular,
    'CT Scan': Icons.threed_rotation,
    'Ultrasound': Icons.waves,
  };
  static const _regions = [
    'Chest',
    'Abdomen',
    'Spine',
    'Head',
    'Extremities',
    'Pelvis',
  ];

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
        final canSubmit = _scanType != null && _region != null;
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
              context.tr.request_radiology,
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
                    color: context.customColors.scaffoldBackground,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: context.customColors.border),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20.r,
                        backgroundColor: context.customColors.borderStrong,
                        child: Icon(
                          Icons.person,
                          color: context.customColors.textMuted,
                        ),
                      ),
                      wGap12,
                      Expanded(
                        child: Text(
                          widget.patientName,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w800,
                            color: context.customColors.textPrimary,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: context.customColors.successBg,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          context.tr.verified_patient,
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            color: context.customColors.success,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                hGap20,
                Text(
                  '1. ${context.tr.select_scan_type}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textMuted,
                  ),
                ),
                hGap12,
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                  childAspectRatio: 2.2,
                  children: _scanTypes.entries.map((e) {
                    final selected = _scanType == e.key;
                    return GestureDetector(
                      onTap: () => setState(() => _scanType = e.key),
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.customColors.surface,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: selected
                                ? context.customColors.textPrimary
                                : context.customColors.borderStrong,
                            width: selected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              e.value,
                              size: 18,
                              color: context.customColors.textPrimary,
                            ),
                            wGap8,
                            Text(
                              e.key,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700,
                                color: context.customColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                hGap20,
                Text(
                  '2. ${context.tr.select_specific_area}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textMuted,
                  ),
                ),
                hGap12,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  decoration: BoxDecoration(
                    color: context.customColors.scaffoldBackground,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _region,
                      isExpanded: true,
                      hint: Text(
                        context.tr.select_anatomical_region,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: context.customColors.textMuted,
                        ),
                      ),
                      items: _regions
                          .map(
                            (r) => DropdownMenuItem(value: r, child: Text(r)),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _region = v),
                    ),
                  ),
                ),
                hGap20,
                Text(
                  context.tr.priority_level_caps,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textMuted,
                  ),
                ),
                hGap12,
                Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: BoxDecoration(
                    color: context.customColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _segButton('normal', context.tr.normal_label),
                      ),
                      Expanded(
                        child: _segButton('urgent', context.tr.urgent_label),
                      ),
                    ],
                  ),
                ),
                hGap20,
                Text(
                  context.tr.reason_for_scan,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textMuted,
                  ),
                ),
                hGap8,
                TextField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: context.tr.enter_clinical_indications,
                    filled: true,
                    fillColor: context.customColors.scaffoldBackground,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                hGap24,
                Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: context.customColors.textMuted,
                    ),
                    wGap8,
                    Expanded(
                      child: Text(
                        context.tr.radiology_consent_note,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.customColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
                hGap20,
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size(0, 52.h),
                          foregroundColor: context.customColors.textPrimary,
                          side: BorderSide(
                            color: context.customColors.borderStrong,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: Text(context.tr.save_draft),
                      ),
                    ),
                    wGap12,
                    Expanded(
                      child: ElevatedButton(
                        onPressed: !canSubmit || state.isSubmitting
                            ? null
                            : () => context
                                  .read<ServiceRequestCubit>()
                                  .submitRadiologyRequest(
                                    visitId: widget.visitId,
                                    scanType: _scanType!,
                                    region: _region!,
                                    priority: _priority,
                                    notes: _notesController.text,
                                  ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.customColors.brandPrimary,
                          disabledBackgroundColor:
                              context.customColors.hintDisabled,
                          foregroundColor: Colors.white,
                          minimumSize: Size(0, 52.h),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: state.isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(context.tr.submit_order),
                      ),
                    ),
                  ],
                ),
                hGap40,
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _segButton(String value, String label) {
    final selected = _priority == value;
    return GestureDetector(
      onTap: () => setState(() => _priority = value),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: selected
              ? context.customColors.brandPrimary
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: selected
                  ? Colors.white
                  : context.customColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
