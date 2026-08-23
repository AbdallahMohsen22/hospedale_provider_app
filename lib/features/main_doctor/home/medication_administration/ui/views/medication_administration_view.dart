import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/data/models/medication_admin_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/logic/medication_admin_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/logic/medication_admin_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MedicationAdministrationView extends StatefulWidget {
  const MedicationAdministrationView({required this.visitId, super.key});
  final int visitId;

  @override
  State<MedicationAdministrationView> createState() =>
      _MedicationAdministrationViewState();
}

class _MedicationAdministrationViewState
    extends State<MedicationAdministrationView> {
  String? _selectedRoute;
  final _medicationController = TextEditingController();
  final _doseController = TextEditingController();
  final _notesController = TextEditingController();
  final Set<String> _reactions = {};
  final _formKey = GlobalKey<FormState>();

  // Stable values sent to the backend - never translated, so the request
  // payload stays the same regardless of the app's display language.
  static const _reactionKeys = [
    'No reaction',
    'Dizziness',
    'Nausea',
    'Itching',
  ];

  List<String> get _reactionLabels => [
    context.tr.no_reaction_option,
    context.tr.dizziness_option,
    context.tr.nausea_option,
    context.tr.itching_option,
  ];

  @override
  void initState() {
    super.initState();
    context.read<MedicationAdminCubit>().getContext(widget.visitId);
  }

  @override
  void dispose() {
    _medicationController.dispose();
    _doseController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MedicationAdminCubit, MedicationAdminState>(
      listenWhen: (p, c) => !p.submitted && c.submitted,
      listener: (context, state) {
        AppHelper.showToast(context.tr.medication_confirmed);
        Navigator.pop(context);
      },
      builder: (context, state) {
        final ctx = state.context;
        if (state.isLoading && ctx == null) {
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
                context.tr.medication_administration,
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
                children: [_buildLoadingSkeleton(context)],
              ),
            ),
          );
        }
        if (ctx == null) return const SizedBox.shrink();
        if (_selectedRoute == null && ctx.routeOptions.isNotEmpty) {
          _selectedRoute = ctx.routeOptions.first;
        }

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
              context.tr.medication_administration,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ),
          body: ResponsiveScaffoldBody(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: EdgeInsets.all(16.r),
                children: [
                  Text(
                    context.tr.log_medication_desc,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: context.customColors.textSecondary,
                    ),
                  ),
                  hGap20,
                  _buildFormCard(context, state),
                  hGap16,
                  _buildPatientCard(ctx),
                  hGap16,
                  _buildHistoryCard(context, ctx.recentHistory),
                  hGap40,
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _submit(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) {
      AppHelper.showToast(
        context.tr.please_fill_required_fields,
        isError: true,
      );
      return;
    }
    context.read<MedicationAdminCubit>().confirmAdministration(
      visitId: widget.visitId,
      medication: _medicationController.text,
      dose: _doseController.text,
      route: _selectedRoute!,
      reactions: _reactions.toList(),
      notes: _notesController.text,
    );
  }

  Widget _buildLoadingSkeleton(BuildContext context) {
    return AppSkeletonizer(
      enabled: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Bone.text(words: 6),
          hGap20,
          // Form card skeleton
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: context.customColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Bone.circle(size: 20.r),
                    wGap8,
                    const Bone.text(width: 140),
                  ],
                ),
                const Divider(height: 24),
                const Bone.text(width: 100),
                hGap8,
                Bone(
                  width: double.infinity,
                  height: 44.h,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                hGap16,
                const Bone.text(width: 100),
                hGap8,
                Bone(
                  width: double.infinity,
                  height: 44.h,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                hGap16,
                const Bone.text(width: 100),
                hGap8,
                Bone(
                  width: double.infinity,
                  height: 44.h,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                hGap16,
                const Bone.text(width: 100),
                hGap8,
                Bone(
                  width: double.infinity,
                  height: 70.h,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                hGap20,
                const Bone.button(width: double.infinity),
              ],
            ),
          ),
          hGap16,
          // Patient card skeleton
          Container(
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: context.customColors.border),
            ),
            child: Column(
              children: [
                Container(
                  height: 60.h,
                  decoration: BoxDecoration(
                    color: context.customColors.surfaceMuted,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Bone.text(width: 140, fontSize: 16),
                      hGap8,
                      const Bone.text(width: 200),
                    ],
                  ),
                ),
              ],
            ),
          ),
          hGap16,
          // History card skeleton
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: context.customColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Bone.circle(size: 18.r),
                    wGap8,
                    const Bone.text(width: 120),
                  ],
                ),
                hGap12,
                const Bone.text(words: 3),
                hGap8,
                const Bone.text(words: 2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormCard(BuildContext context, MedicationAdminState state) {
    final ctx = state.context!;
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.medication_outlined,
                color: context.customColors.textPrimary,
              ),
              wGap8,
              Text(
                context.tr.administration_details,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          _label(context.tr.medication_name),
          TextFormField(
            controller: _medicationController,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (v) => (v == null || v.trim().isEmpty)
                ? context.tr.required_field
                : null,
            decoration: _inputDecoration(context.tr.medication_name_hint),
          ),
          hGap16,
          _label(context.tr.dose_administered),
          TextFormField(
            controller: _doseController,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (v) => (v == null || v.trim().isEmpty)
                ? context.tr.required_field
                : null,
            decoration: _inputDecoration(context.tr.dose_hint),
          ),
          hGap16,
          _label(context.tr.route_label),
          _dropdown(
            _selectedRoute,
            ctx.routeOptions,
            (v) => setState(() => _selectedRoute = v),
          ),
          hGap16,
          _label(context.tr.patient_reaction_log),
          hGap8,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: List.generate(_reactionKeys.length, (i) {
              final key = _reactionKeys[i];
              final label = _reactionLabels[i];
              final selected = _reactions.contains(key);
              return GestureDetector(
                onTap: () => setState(
                  () => selected ? _reactions.remove(key) : _reactions.add(key),
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? context.customColors.brandPrimary
                        : context.customColors.scaffoldBackground,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: selected
                          ? context.customColors.brandPrimary
                          : context.customColors.borderStrong,
                    ),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: selected
                          ? Colors.white
                          : context.customColors.textSecondary,
                    ),
                  ),
                ),
              );
            }),
          ),
          hGap16,
          TextFormField(
            controller: _notesController,
            maxLines: 3,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (v) => (v == null || v.trim().isEmpty)
                ? context.tr.required_field
                : null,
            decoration: _inputDecoration(context.tr.additional_clinical_notes),
          ),
          hGap20,
          ElevatedButton.icon(
            onPressed: (state.isSubmitting || _selectedRoute == null)
                ? null
                : () => _submit(context),
            icon: state.isSubmitting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(Icons.check_circle_outline),
            label: Text(context.tr.confirm_administration),
            style: ElevatedButton.styleFrom(
              backgroundColor: context.customColors.brandPrimary,
              foregroundColor: Colors.white,
              minimumSize: Size(double.infinity, 52.h),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
          hGap10,
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              minimumSize: Size(double.infinity, 48.h),
              foregroundColor: context.customColors.textSecondary,
              side: BorderSide(color: context.customColors.borderStrong),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(context.tr.cancel),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: EdgeInsets.only(bottom: 8.h),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w700,
        color: context.customColors.textPrimary,
      ),
    ),
  );

  InputDecoration _inputDecoration(String hint) => InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: context.customColors.scaffoldBackground,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide.none,
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: context.customColors.dangerStrong),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(
        color: context.customColors.dangerStrong,
        width: 1.4,
      ),
    ),
    contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
  );

  Widget _dropdown(
    String? value,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    if (options.isEmpty) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: context.customColors.scaffoldBackground,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Text(
          context.tr.no_options_available,
          style: TextStyle(
            fontSize: 13.sp,
            color: context.customColors.textMuted,
          ),
        ),
      );
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: context.customColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: options
              .map(
                (o) => DropdownMenuItem(
                  value: o,
                  child: Text(o, style: TextStyle(fontSize: 13.sp)),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildPatientCard(MedicationAdminContext ctx) {
    return Container(
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        children: [
          Container(
            height: 60.h,
            decoration: BoxDecoration(
              color: context.customColors.brandPrimary,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ctx.patientName,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                hGap8,
                Row(
                  children: [
                    _pill(
                      ctx.allergyLabel,
                      context.customColors.dangerBg,
                      context.customColors.dangerStrong,
                    ),
                    if (ctx.isFallRisk) ...[
                      wGap8,
                      _pill(
                        context.tr.fall_risk_caps,
                        context.customColors.accentBlueBg,
                        context.customColors.accentBlue,
                      ),
                    ],
                  ],
                ),
                hGap12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _vitalStat(
                      context.tr.heart_rate_label,
                      '${ctx.heartRate} ${context.tr.bpm_unit}',
                    ),
                    _vitalStat(
                      context.tr.blood_pressure_label,
                      ctx.bloodPressure,
                    ),
                    _vitalStat(
                      context.tr.oxygen_sat_label,
                      '${ctx.oxygenSat}%',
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

  Widget _pill(String text, Color bg, Color fg) => Container(
    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(20.r),
    ),
    child: Text(
      text,
      style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w800, color: fg),
    ),
  );

  Widget _vitalStat(String label, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: 10.sp,
          color: context.customColors.textMuted,
        ),
      ),
      Text(
        value,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w800,
          color: context.customColors.textPrimary,
        ),
      ),
    ],
  );

  Widget _buildHistoryCard(
    BuildContext context,
    List<MedicationHistoryEntry> history,
  ) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.history,
                size: 18,
                color: context.customColors.textPrimary,
              ),
              wGap8,
              Text(
                context.tr.recent_history,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
            ],
          ),
          hGap12,
          ...history.map(
            (h) => Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 5.h),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: context.customColors.accentBlue,
                      shape: BoxShape.circle,
                    ),
                  ),
                  wGap12,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          h.name,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w800,
                            color: context.customColors.textPrimary,
                          ),
                        ),
                        Text(
                          h.doseAndTime,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: context.customColors.textMuted,
                          ),
                        ),
                        if (h.loggedBy != null)
                          Text(
                            '${context.tr.logged_by} ${h.loggedBy}',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: context.customColors.success,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
