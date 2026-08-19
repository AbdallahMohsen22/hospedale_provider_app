import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/data/models/medication_admin_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/logic/medication_admin_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/logic/medication_admin_state.dart';

class MedicationAdministrationView extends StatefulWidget {
  const MedicationAdministrationView({required this.visitId, super.key});
  final int visitId;

  @override
  State<MedicationAdministrationView> createState() =>
      _MedicationAdministrationViewState();
}

class _MedicationAdministrationViewState
    extends State<MedicationAdministrationView> {
  String? _selectedMedication;
  String? _selectedRoute;
  final _doseController = TextEditingController();
  final _notesController = TextEditingController();
  final Set<String> _reactions = {};

  static const _reactionOptions = [
    'No reaction',
    'Dizziness',
    'Nausea',
    'Itching',
  ];

  @override
  void initState() {
    super.initState();
    context.read<MedicationAdminCubit>().getContext(widget.visitId);
  }

  @override
  void dispose() {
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
          return const Scaffold(
            backgroundColor: Color(0xFFF8FAFC),
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF13354E)),
            ),
          );
        }
        if (ctx == null) return const SizedBox.shrink();
        if (_selectedMedication == null && ctx.medicationOptions.isNotEmpty) {
          _selectedMedication = ctx.medicationOptions.first;
        }
        if (_selectedRoute == null && ctx.routeOptions.isNotEmpty) {
          _selectedRoute = ctx.routeOptions.first;
        }

        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              context.tr.medication_administration,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF13354E),
              ),
            ),
          ),
          body: ResponsiveScaffoldBody(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                Text(
                  context.tr.log_medication_desc,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: const Color(0xFF64748B),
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
        );
      },
    );
  }

  Widget _buildFormCard(BuildContext context, MedicationAdminState state) {
    final ctx = state.context!;
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.medication_outlined, color: Color(0xFF13354E)),
              wGap8,
              Text(
                context.tr.administration_details,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          _label(context.tr.medication_name),
          _dropdown(
            _selectedMedication,
            ctx.medicationOptions,
            (v) => setState(() => _selectedMedication = v),
          ),
          hGap16,
          _label(context.tr.dose_administered),
          TextField(
            controller: _doseController,
            decoration: _inputDecoration('e.g. 40mg'),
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
            children: _reactionOptions.map((r) {
              final selected = _reactions.contains(r);
              return GestureDetector(
                onTap: () => setState(
                  () => selected ? _reactions.remove(r) : _reactions.add(r),
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFF13354E)
                        : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: selected
                          ? const Color(0xFF13354E)
                          : const Color(0xFFE2E8F0),
                    ),
                  ),
                  child: Text(
                    r,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : const Color(0xFF64748B),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          hGap16,
          TextField(
            controller: _notesController,
            maxLines: 3,
            decoration: _inputDecoration(context.tr.additional_clinical_notes),
          ),
          hGap20,
          ElevatedButton.icon(
            onPressed:
                (state.isSubmitting ||
                    _selectedMedication == null ||
                    _selectedRoute == null)
                ? null
                : () => context
                      .read<MedicationAdminCubit>()
                      .confirmAdministration(
                        visitId: widget.visitId,
                        medication: _selectedMedication!,
                        dose: _doseController.text,
                        route: _selectedRoute!,
                        reactions: _reactions.toList(),
                        notes: _notesController.text,
                      ),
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
              backgroundColor: const Color(0xFF13354E),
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
              foregroundColor: const Color(0xFF64748B),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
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
        color: const Color(0xFF13354E),
      ),
    ),
  );

  InputDecoration _inputDecoration(String hint) => InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: const Color(0xFFF8FAFC),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide.none,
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
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Text(
          context.tr.no_options_available,
          style: TextStyle(fontSize: 13.sp, color: const Color(0xFF94A3B8)),
        ),
      );
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        children: [
          Container(
            height: 60.h,
            decoration: const BoxDecoration(
              color: Color(0xFF13354E),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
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
                    color: const Color(0xFF13354E),
                  ),
                ),
                hGap8,
                Row(
                  children: [
                    _pill(
                      ctx.allergyLabel,
                      const Color(0xFFFEE2E2),
                      const Color(0xFFDC2626),
                    ),
                    if (ctx.isFallRisk) ...[
                      wGap8,
                      _pill(
                        context.tr.fall_risk_caps,
                        const Color(0xFFEFF6FF),
                        const Color(0xFF2563EB),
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
                      '${ctx.heartRate} BPM',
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
        style: TextStyle(fontSize: 10.sp, color: const Color(0xFF94A3B8)),
      ),
      Text(
        value,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w800,
          color: const Color(0xFF13354E),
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.history, size: 18, color: Color(0xFF13354E)),
              wGap8,
              Text(
                context.tr.recent_history,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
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
                      color: const Color(0xFF2563EB),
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
                            color: const Color(0xFF13354E),
                          ),
                        ),
                        Text(
                          h.doseAndTime,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                        if (h.loggedBy != null)
                          Text(
                            '${context.tr.logged_by} ${h.loggedBy}',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: const Color(0xFF16A34A),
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
