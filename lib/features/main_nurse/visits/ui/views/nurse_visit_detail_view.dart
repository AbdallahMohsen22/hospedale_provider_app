import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/models/nurse_visit_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_state.dart';
import 'package:hospedale_provider_app/features/shared/call/ui/views/video_call_view.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

/// The nurse's per-visit workflow hub - status transitions, the full
/// patient clinical picture (allergies, chronic conditions, care package,
/// latest vitals, prescribed medications), task checklist, vitals
/// recording, and completion, all against the real GET/PATCH
/// /nurse/visits/{id}* "Visit Details 360" endpoints. Reached by tapping a
/// card on either the Routes or Visits tab.
class NurseVisitDetailView extends StatefulWidget {
  const NurseVisitDetailView({required this.visitId, super.key});
  final int visitId;

  @override
  State<NurseVisitDetailView> createState() => _NurseVisitDetailViewState();
}

class _NurseVisitDetailViewState extends State<NurseVisitDetailView> {
  static const _statusFlow = [
    'scheduled',
    'en_route',
    'arrived',
    'in_progress',
    'completed',
  ];

  @override
  void initState() {
    super.initState();
    context.read<NurseVisitsCubit>().getVisitDetail(widget.visitId);
    context.read<NurseVisitsCubit>().getVisitTasks(widget.visitId);
  }

  Future<void> _call(String? phone) async {
    if (phone == null || phone.isEmpty) return;
    final url = Uri(scheme: 'tel', path: phone);
    if (!await launchUrl(url)) {
      if (mounted) {
        AppHelper.showToast(context.tr.could_not_launch_maps, isError: true);
      }
    }
  }

  Future<void> _launchMap(String lat, String lng) async {
    final url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        AppHelper.showToast(context.tr.could_not_launch_maps, isError: true);
      }
    }
  }

  String? _nextStatus(String? current) {
    final index = _statusFlow.indexOf(current?.toLowerCase() ?? '');
    if (index == -1 || index >= _statusFlow.length - 1) return null;
    return _statusFlow[index + 1];
  }

  void _advanceStatus(String next) {
    context.read<NurseVisitsCubit>().updateVisitStatus(
      widget.visitId,
      status: next,
    );
  }

  void _showVitalsSheet() {
    final controllers = {
      'blood_pressure': TextEditingController(),
      'heart_rate': TextEditingController(),
      'temperature': TextEditingController(),
      'oxygen_saturation': TextEditingController(),
      'notes': TextEditingController(),
    };
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) {
        return BlocProvider.value(
          value: context.read<NurseVisitsCubit>(),
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
              left: 20.w,
              right: 20.w,
              top: 20.h,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.record_vitals_label,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                hGap16,
                _vitalsField(
                  controllers['blood_pressure']!,
                  context.tr.blood_pressure_label,
                  'e.g. 120/80',
                ),
                hGap12,
                _vitalsField(
                  controllers['heart_rate']!,
                  context.tr.heart_rate_label,
                  'bpm',
                ),
                hGap12,
                _vitalsField(
                  controllers['temperature']!,
                  context.tr.temperature_label,
                  '°C',
                ),
                hGap12,
                _vitalsField(
                  controllers['oxygen_saturation']!,
                  context.tr.oxygen_saturation_label,
                  '%',
                ),
                hGap12,
                _vitalsField(
                  controllers['notes']!,
                  context.tr.home_visit_notes_label,
                  null,
                  lines: 2,
                ),
                hGap20,
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    label: context.tr.save_label,
                    backgroundColor: context.customColors.brandPrimary,
                    foregroundColor: context.customColors.onBrandPrimary,
                    onPressed: () {
                      final body = <String, dynamic>{};
                      controllers.forEach((key, controller) {
                        if (controller.text.trim().isNotEmpty) {
                          body[key] = controller.text.trim();
                        }
                      });
                      context.read<NurseVisitsCubit>().recordVitals(
                        widget.visitId,
                        body,
                      );
                      Navigator.pop(sheetContext);
                    },
                  ),
                ),
                hGap16,
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _vitalsField(
    TextEditingController controller,
    String label,
    String? hint, {
    int lines = 1,
  }) {
    return CustomFormField(
      controller: controller,
      label: label,
      hint: hint,
      maxLines: lines,
    );
  }

  void _showCannotProceedDialog() {
    context.read<NurseVisitsCubit>().getCancellationReasons();
    final notesController = TextEditingController();
    var reasonCode = 'patient_absent';
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 380.w),
              child: Container(
                padding: EdgeInsets.all(24.r),
                decoration: BoxDecoration(
                  color: context.customColors.surface,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: context.customColors.border),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr.cannot_proceed_label,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    hGap16,
                    StatefulBuilder(
                      builder: (context, setDialogState) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DropdownButtonFormField<String>(
                              initialValue: reasonCode,
                              items: const [
                                DropdownMenuItem(
                                  value: 'patient_absent',
                                  child: Text('Patient absent'),
                                ),
                                DropdownMenuItem(
                                  value: 'access_denied',
                                  child: Text('Access denied'),
                                ),
                                DropdownMenuItem(
                                  value: 'other',
                                  child: Text('Other'),
                                ),
                              ],
                              onChanged: (v) => setDialogState(
                                () => reasonCode = v ?? reasonCode,
                              ),
                            ),
                            hGap12,
                            TextField(
                              controller: notesController,
                              maxLines: 3,
                              decoration: InputDecoration(
                                hintText: context.tr.home_visit_notes_label,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    hGap24,
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            style: OutlinedButton.styleFrom(
                              minimumSize: Size(double.infinity, 48.h),
                              side: BorderSide(
                                color: context.customColors.textSecondary,
                              ),
                              foregroundColor:
                                  context.customColors.textSecondary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            child: Text(
                              context.tr.no,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: context.customColors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                        wGap12,
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              context.read<NurseVisitsCubit>().cannotProceed(
                                widget.visitId,
                                reasonCode: reasonCode,
                                notes: notesController.text.trim().isEmpty
                                    ? null
                                    : notesController.text.trim(),
                              );
                              Navigator.pop(dialogContext);
                            },
                            style: OutlinedButton.styleFrom(
                              minimumSize: Size(double.infinity, 48.h),
                              side: BorderSide(
                                color: context.customColors.danger,
                                width: 1.4,
                              ),
                              foregroundColor: context.customColors.danger,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            child: Text(
                              context.tr.yes,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: context.customColors.danger,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _completeVisit() {
    context.read<NurseVisitsCubit>().completeVisit(widget.visitId, {
      'tasks': const [],
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NurseVisitsCubit, NurseVisitsState>(
      listener: (context, state) {
        state.maybeWhen(
          updateStatusSuccess: AppHelper.showToast,
          updateStatusError: (m) => AppHelper.showToast(m, isError: true),
          recordVitalsSuccess: AppHelper.showToast,
          recordVitalsError: (m) => AppHelper.showToast(m, isError: true),
          cannotProceedSuccess: (m) {
            AppHelper.showToast(m);
            Navigator.pop(context, true);
          },
          cannotProceedError: (m) => AppHelper.showToast(m, isError: true),
          completeVisitSuccess: (m) {
            AppHelper.showToast(m);
            Navigator.pop(context, true);
          },
          completeVisitError: (m) => AppHelper.showToast(m, isError: true),
          updateTaskError: (m) => AppHelper.showToast(m, isError: true),
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: context.customColors.scaffoldBackground,
        appBar: AppBar(
          backgroundColor: context.customColors.surface,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: context.customColors.textPrimary,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr.view_details_label,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
        ),
        body: BlocBuilder<NurseVisitsCubit, NurseVisitsState>(
          buildWhen: (previous, current) => current.maybeMap(
            visitDetailLoading: (_) => true,
            visitDetailSuccess: (_) => true,
            visitDetailNotFound: (_) => true,
            visitDetailError: (_) => true,
            orElse: () => false,
          ),
          builder: (context, state) {
            return state.maybeWhen(
              visitDetailLoading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              visitDetailNotFound: () => _buildStatusView(
                context,
                icon: Icons.event_busy_rounded,
                title: context.tr.visit_not_found_title,
                subtitle: context.tr.visit_not_found_subtitle,
                actionLabel: context.tr.back_label,
                onAction: () => Navigator.pop(context),
              ),
              visitDetailError: (message) => _buildStatusView(
                context,
                icon: Icons.error_outline_rounded,
                title: context.tr.something_went_wrong_label,
                subtitle: message,
                actionLabel: context.tr.retry,
                onAction: () => context.read<NurseVisitsCubit>().getVisitDetail(
                  widget.visitId,
                ),
              ),
              visitDetailSuccess: (visit) => _buildBody(context, visit),
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }

  (Color, Color) _statusColors(BuildContext context, String? status) {
    switch (status?.toLowerCase()) {
      case 'completed':
        return (context.customColors.success, context.customColors.successBg);
      case 'cancelled':
      case 'canceled':
        return (context.customColors.danger, context.customColors.dangerBg);
      case 'in_progress':
        return (context.customColors.warning, context.customColors.warningBg);
      default:
        return (
          context.customColors.accentBlue,
          context.customColors.accentBlueBg,
        );
    }
  }

  Widget _buildBody(BuildContext context, NurseVisitDetailData visit) {
    DateTime? scheduledAt;
    if (visit.scheduledDate != null) {
      scheduledAt = DateTime.tryParse(
        '${visit.scheduledDate}T${visit.scheduledTime ?? '00:00:00'}',
      );
    }
    final patient = visit.patient;
    final next = _nextStatus(visit.status);
    final isCompleted = visit.status?.toLowerCase() == 'completed';
    final isCancelled =
        visit.status?.toLowerCase() == 'cancelled' ||
        visit.status?.toLowerCase() == 'canceled';
    final statusColors = _statusColors(context, visit.status);

    return ResponsiveScaffoldBody(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroCard(
              context,
              visit: visit,
              patient: patient,
              scheduledAt: scheduledAt,
              statusColors: statusColors,
            ),
            if (visit.isOnlineConsultation && !isCompleted && !isCancelled) ...[
              hGap16,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: visit.id == null
                      ? null
                      : () => context.pushNamed(
                          videoCallPageRoute,
                          arguments: VideoCallRouteArgs(
                            bookingId: visit.id!,
                            otherPartyName: patient?.fullName,
                          ),
                        ),
                  icon: const Icon(Icons.video_call_rounded),
                  label: Text(context.tr.join_consultation_action),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.customColors.success,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
              ),
            ],
            if (patient != null) ...[
              hGap16,
              _buildPatientInfoCard(context, patient),
            ],
            if (patient?.allergies != null) ...[
              hGap16,
              _buildAllergiesCard(context, patient!.allergies!),
            ],
            if ((patient?.chronicConditions ?? []).isNotEmpty) ...[
              hGap16,
              _buildConditionsCard(context, patient!.chronicConditions!),
            ],
            if (patient?.activePackage != null) ...[
              hGap16,
              _buildPackageCard(context, patient!.activePackage!),
            ],
            if (visit.latestVitals != null) ...[
              hGap16,
              _buildVitalsCard(context, visit.latestVitals!),
            ],
            if ((visit.prescribedMedications ?? []).isNotEmpty) ...[
              hGap16,
              _buildMedicationsCard(context, visit.prescribedMedications!),
            ],
            hGap16,
            if (!isCompleted && !isCancelled)
              Row(
                children: [
                  if (next != null)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _advanceStatus(next),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.customColors.brandPrimary,
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: Text(
                          next == 'completed'
                              ? context.tr.complete_visit_label
                              : "${context.tr.start_visit_label} (${next.replaceAll('_', ' ')})",
                          style: TextStyle(
                            color: context.customColors.onBrandPrimary,
                          ),
                        ),
                      ),
                    ),
                  wGap8,
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _showCannotProceedDialog,
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(context.tr.cannot_proceed_label),
                    ),
                  ),
                ],
              ),
            hGap16,
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _showVitalsSheet,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    icon: Icon(Icons.monitor_heart_outlined, size: 16.sp),
                    label: Text(context.tr.record_vitals_label),
                  ),
                ),
                if (!isCompleted && !isCancelled) ...[
                  wGap8,
                  Expanded(
                    child: BlocBuilder<NurseVisitsCubit, NurseVisitsState>(
                      builder: (context, state) {
                        final loading = state.maybeWhen(
                          completeVisitLoading: () => true,
                          orElse: () => false,
                        );
                        return OutlinedButton(
                          onPressed: loading ? null : _completeVisit,
                          style: OutlinedButton.styleFrom(
                            backgroundColor: context.customColors.success,
                            padding: EdgeInsets.symmetric(vertical: 14.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          child: Text(
                            context.tr.complete_visit_label,
                            style: const TextStyle(color: Colors.white),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
            hGap16,
            _buildTasksSection(context),
            hGap100,
          ],
        ),
      ),
    );
  }

  Widget _buildHeroCard(
    BuildContext context, {
    required NurseVisitDetailData visit,
    required NurseVisitPatient? patient,
    required DateTime? scheduledAt,
    required (Color, Color) statusColors,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24.r,
                backgroundColor: context.customColors.accentBlueBg,
                child: Text(
                  (patient?.fullName ?? '?').characters.first.toUpperCase(),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.accentBlue,
                  ),
                ),
              ),
              wGap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patient?.fullName ?? context.tr.patient,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (visit.visitCode != null)
                      Text(
                        visit.visitCode!,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.customColors.textMuted,
                        ),
                      ),
                  ],
                ),
              ),
              if (visit.status != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: statusColors.$2,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    visit.status!.replaceAll('_', ' ').toUpperCase(),
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w800,
                      color: statusColors.$1,
                    ),
                  ),
                ),
            ],
          ),
          hGap12,
          _infoRow(
            context,
            Icons.medical_services_outlined,
            visit.serviceName ?? context.tr.service_label,
          ),
          hGap8,
          _infoRow(
            context,
            Icons.access_time_filled_rounded,
            scheduledAt != null
                ? DateFormat('EEE, MMM d • h:mm a').format(scheduledAt)
                : context.tr.not_scheduled,
          ),
          if (patient?.addressText != null) ...[
            hGap8,
            _infoRow(
              context,
              Icons.location_on_outlined,
              patient!.addressText!,
            ),
          ],
          hGap16,
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: patient?.phone != null
                      ? () => _call(patient!.phone)
                      : null,
                  icon: Icon(Icons.call_outlined, size: 15.sp),
                  label: Text(context.tr.call_label),
                ),
              ),
              wGap8,
              Expanded(
                child: OutlinedButton.icon(
                  onPressed:
                      patient?.latitudeText != null &&
                          patient?.longitudeText != null
                      ? () => _launchMap(
                          patient!.latitudeText!,
                          patient.longitudeText!,
                        )
                      : null,
                  icon: Icon(Icons.navigation_outlined, size: 15.sp),
                  label: Text(context.tr.navigate_label),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPatientInfoCard(
    BuildContext context,
    NurseVisitPatient patient,
  ) {
    final details = <(IconData, String)>[
      if (patient.age != null && patient.age! > 0)
        (
          Icons.cake_outlined,
          "${patient.age!.round()} ${context.tr.age_label}",
        ),
      if ((patient.gender ?? '').isNotEmpty)
        (Icons.wc_outlined, patient.gender!.toUpperCase()),
      if ((patient.bloodType ?? '').isNotEmpty)
        (Icons.bloodtype_outlined, patient.bloodType!),
      if ((patient.idNumber ?? patient.nationalId) != null)
        (
          Icons.badge_outlined,
          "${context.tr.id_number}: ${patient.idNumber ?? patient.nationalId}",
        ),
      if ((patient.phone ?? '').isNotEmpty)
        (Icons.call_outlined, patient.phone!),
    ];
    return _sectionCard(
      context,
      icon: Icons.person_outline_rounded,
      title: context.tr.patient_info_label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 16.w,
            runSpacing: 8.h,
            children: details
                .map((d) => _infoRow(context, d.$1, d.$2))
                .toList(),
          ),
          if ((patient.emergencyPhone ?? '').isNotEmpty) ...[
            hGap12,
            Divider(height: 1, color: context.customColors.border),
            hGap12,
            Row(
              children: [
                Expanded(
                  child: _infoRow(
                    context,
                    Icons.contact_emergency_outlined,
                    "${context.tr.emergency_contact_label}: ${patient.emergencyPhone}",
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.call_outlined,
                    color: context.customColors.brandPrimary,
                    size: 18.sp,
                  ),
                  onPressed: () => _call(patient.emergencyPhone),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAllergiesCard(
    BuildContext context,
    List<NurseVisitAllergy> allergies,
  ) {
    return _sectionCard(
      context,
      icon: Icons.warning_amber_rounded,
      title: context.tr.allergies_label,
      iconColor: allergies.isNotEmpty ? context.customColors.danger : null,
      child: allergies.isEmpty
          ? Text(
              context.tr.no_allergies_recorded,
              style: TextStyle(
                fontSize: 13.sp,
                color: context.customColors.textMuted,
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: allergies
                  .map((a) => _buildAllergyRow(context, a))
                  .toList(),
            ),
    );
  }

  Widget _buildAllergyRow(BuildContext context, NurseVisitAllergy allergy) {
    final (color, bg) = switch (allergy.severity?.toLowerCase()) {
      'severe' => (context.customColors.danger, context.customColors.dangerBg),
      'moderate' => (
        context.customColors.warning,
        context.customColors.warningBg,
      ),
      _ => (context.customColors.accentBlue, context.customColors.accentBlueBg),
    };
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Text(
              (allergy.severity ?? '').toUpperCase(),
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ),
          wGap8,
          Expanded(
            child: Text.rich(
              TextSpan(
                text: allergy.allergen ?? '',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.textPrimary,
                ),
                children: [
                  if ((allergy.reaction ?? '').isNotEmpty)
                    TextSpan(
                      text: " — ${allergy.reaction}",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: context.customColors.textSecondary,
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

  Widget _buildConditionsCard(
    BuildContext context,
    List<NurseVisitChronicCondition> conditions,
  ) {
    return _sectionCard(
      context,
      icon: Icons.medical_information_outlined,
      title: context.tr.chronic_conditions_label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: conditions
            .map(
              (c) => Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 6.sp,
                      color: context.customColors.textMuted,
                    ),
                    wGap8,
                    Expanded(
                      child: Text(
                        [
                          c.name,
                          if ((c.icdCode ?? '').isNotEmpty) "(${c.icdCode})",
                        ].where((e) => e != null).join(' '),
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: context.customColors.textPrimary,
                        ),
                      ),
                    ),
                    if ((c.status ?? '').isNotEmpty)
                      Text(
                        c.status!.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                          color: context.customColors.textMuted,
                        ),
                      ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildPackageCard(
    BuildContext context,
    NurseVisitActivePackage package,
  ) {
    final total = package.totalVisits ?? 0;
    final completed = package.completedVisits ?? 0;
    final progress = total > 0 ? (completed / total).clamp(0.0, 1.0) : 0.0;
    return _sectionCard(
      context,
      icon: Icons.card_membership_outlined,
      title: context.tr.care_package_label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            package.name ?? '',
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: context.customColors.textPrimary,
            ),
          ),
          if ((package.policyNumber ?? '').isNotEmpty) ...[
            SizedBox(height: 2.h),
            Text(
              "${context.tr.policy_number_label}: ${package.policyNumber}",
              style: TextStyle(
                fontSize: 11.sp,
                color: context.customColors.textMuted,
              ),
            ),
          ],
          hGap12,
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8.h,
              backgroundColor: context.customColors.surfaceMuted,
              color: context.customColors.brandPrimary,
            ),
          ),
          hGap8,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$completed/${total == 0 ? '—' : total} ${context.tr.completed_visits_label}",
                style: TextStyle(
                  fontSize: 11.sp,
                  color: context.customColors.textSecondary,
                ),
              ),
              if (package.remainingVisits != null)
                Text(
                  "${package.remainingVisits} ${context.tr.remaining_visits_label}",
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.brandPrimary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVitalsCard(BuildContext context, NurseVisitVitals vitals) {
    final tiles = <(IconData, String, String?)>[
      if (vitals.bloodPressure != null)
        (
          Icons.favorite_border_rounded,
          context.tr.blood_pressure_label,
          vitals.bloodPressure,
        ),
      if (vitals.heartRate != null)
        (
          Icons.monitor_heart_outlined,
          context.tr.heart_rate_label,
          "${vitals.heartRate} bpm",
        ),
      if (vitals.temperature != null)
        (
          Icons.thermostat_outlined,
          context.tr.temperature_label,
          "${vitals.temperature}°C",
        ),
      if (vitals.oxygenSaturation != null)
        (
          Icons.air_outlined,
          context.tr.oxygen_saturation_label,
          "${vitals.oxygenSaturation}%",
        ),
      if (vitals.bloodGlucose != null)
        (
          Icons.water_drop_outlined,
          context.tr.blood_glucose,
          "${vitals.bloodGlucose}",
        ),
      if (vitals.respiratoryRate != null)
        (
          Icons.air_rounded,
          context.tr.respiratory_rate,
          "${vitals.respiratoryRate}",
        ),
      if (vitals.painLevel != null)
        (
          Icons.sentiment_dissatisfied_outlined,
          context.tr.pain_level_label,
          vitals.painLevel,
        ),
    ];
    return _sectionCard(
      context,
      icon: Icons.show_chart_rounded,
      title: context.tr.latest_vitals_label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: tiles
                .map(
                  (t) => SizedBox(
                    width: (1.sw - 32.w - 32.w - 10.w) / 2,
                    child: _vitalTile(context, t.$1, t.$2, t.$3 ?? '—'),
                  ),
                )
                .toList(),
          ),
          if (vitals.recordedAt != null) ...[
            hGap8,
            Text(
              "${context.tr.recorded_label}: ${vitals.recordedAt}",
              style: TextStyle(
                fontSize: 10.sp,
                color: context.customColors.textMuted,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _vitalTile(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: context.customColors.surfaceMuted,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16.sp, color: context.customColors.brandPrimary),
          wGap8,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 9.sp,
                    color: context.customColors.textMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationsCard(
    BuildContext context,
    List<NurseVisitMedication> medications,
  ) {
    return _sectionCard(
      context,
      icon: Icons.medication_outlined,
      title: context.tr.prescribed_medications_label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: medications
            .map((m) => _buildMedicationRow(context, m))
            .toList(),
      ),
    );
  }

  Widget _buildMedicationRow(BuildContext context, NurseVisitMedication med) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: context.customColors.surfaceMuted,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  med.name ?? '',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),
              if ((med.status ?? '').isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: context.customColors.accentBlueBg,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    med.status!.toUpperCase(),
                    style: TextStyle(
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.accentBlue,
                    ),
                  ),
                ),
            ],
          ),
          hGap6,
          Wrap(
            spacing: 12.w,
            runSpacing: 4.h,
            children: [
              if ((med.dose ?? '').isNotEmpty)
                _miniDetail(context, context.tr.dose_label, med.dose!),
              if ((med.route ?? '').isNotEmpty)
                _miniDetail(context, context.tr.route_label, med.route!),
              if ((med.scheduledTime ?? '').isNotEmpty)
                _miniDetail(context, context.tr.time_label, med.scheduledTime!),
            ],
          ),
          if ((med.allergyWarning ?? '').isNotEmpty) ...[
            hGap8,
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: context.customColors.warningBg,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    size: 14.sp,
                    color: context.customColors.warning,
                  ),
                  wGap5,
                  Expanded(
                    child: Text(
                      med.allergyWarning!,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: context.customColors.warning,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _miniDetail(BuildContext context, String label, String value) {
    return Text.rich(
      TextSpan(
        text: "$label: ",
        style: TextStyle(
          fontSize: 11.sp,
          color: context.customColors.textMuted,
        ),
        children: [
          TextSpan(
            text: value,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: context.customColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget child,
    Color? iconColor,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 16.sp,
                color: iconColor ?? context.customColors.textPrimary,
              ),
              wGap8,
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
            ],
          ),
          hGap12,
          Divider(height: 1, color: context.customColors.border),
          hGap12,
          child,
        ],
      ),
    );
  }

  Widget _buildStatusView(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String actionLabel,
    required VoidCallback onAction,
  }) {
    return ResponsiveScaffoldBody(
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72.w,
                height: 72.w,
                decoration: BoxDecoration(
                  color: context.customColors.surfaceMuted,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 34.sp,
                  color: context.customColors.textMuted,
                ),
              ),
              hGap20,
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              hGap8,
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: context.customColors.textSecondary,
                  height: 1.4,
                ),
              ),
              hGap24,
              SizedBox(
                width: 200.w,
                child: OutlinedButton(
                  onPressed: onAction,
                  child: Text(actionLabel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(BuildContext context, IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16.sp, color: context.customColors.textMuted),
        wGap8,
        Flexible(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13.sp,
              color: context.customColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTasksSection(BuildContext context) {
    return BlocBuilder<NurseVisitsCubit, NurseVisitsState>(
      buildWhen: (previous, current) => current.maybeMap(
        tasksLoading: (_) => true,
        tasksSuccess: (_) => true,
        tasksError: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return state.maybeWhen(
          tasksLoading: () => const Center(child: CircularProgressIndicator()),
          tasksError: (_) => const SizedBox.shrink(),
          tasksSuccess: (tasks) {
            if (tasks.isEmpty) return const SizedBox.shrink();
            final completedCount = tasks
                .where((t) => t.isCompleted ?? false)
                .length;
            return _sectionCard(
              context,
              icon: Icons.checklist_rounded,
              title:
                  "${context.tr.tasks_label} ($completedCount/${tasks.length})",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: tasks
                    .map(
                      (task) => CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        value: task.isCompleted ?? false,
                        title: Text(
                          task.title ?? '',
                          style: TextStyle(fontSize: 13.sp),
                        ),
                        onChanged: (value) {
                          context.read<NurseVisitsCubit>().updateVisitTask(
                            widget.visitId,
                            task.idText,
                            isCompleted: value ?? false,
                          );
                        },
                      ),
                    )
                    .toList(),
              ),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
