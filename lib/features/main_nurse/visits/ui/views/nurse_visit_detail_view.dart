import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/models/nurse_visit_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_state.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

/// The nurse's per-visit workflow hub - status transitions, task checklist,
/// vitals recording, and completion, all against the real
/// GET/PATCH /nurse/visits/{id}* endpoints. Reached by tapping a card on
/// either the Routes or Visits tab.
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
        return AlertDialog(
          title: Text(context.tr.cannot_proceed_label),
          content: StatefulBuilder(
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
                    onChanged: (v) =>
                        setDialogState(() => reasonCode = v ?? reasonCode),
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
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.tr.no),
            ),
            TextButton(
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
              child: Text(context.tr.yes),
            ),
          ],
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

  Widget _buildBody(BuildContext context, NurseVisitListItem visit) {
    DateTime? scheduledAt;
    if (visit.scheduledAt != null) {
      scheduledAt = DateTime.tryParse(visit.scheduledAt!);
    }
    final next = _nextStatus(visit.status);
    final isCompleted = visit.status?.toLowerCase() == 'completed';

    return ResponsiveScaffoldBody(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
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
                      Expanded(
                        child: Text(
                          visit.patientName ?? context.tr.patient,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w800,
                            color: context.customColors.textPrimary,
                          ),
                        ),
                      ),
                      if (visit.status != null)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: context.customColors.accentBlueBg,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            visit.status!.toUpperCase(),
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w800,
                              color: context.customColors.accentBlue,
                            ),
                          ),
                        ),
                    ],
                  ),
                  hGap12,
                  _infoRow(
                    Icons.medical_services_outlined,
                    visit.serviceName ?? context.tr.service_label,
                  ),
                  hGap8,
                  _infoRow(
                    Icons.access_time_filled_rounded,
                    scheduledAt != null
                        ? DateFormat('EEE, MMM d • h:mm a').format(scheduledAt)
                        : context.tr.not_scheduled,
                  ),
                  if (visit.addressText != null) ...[
                    hGap8,
                    _infoRow(Icons.location_on_outlined, visit.addressText!),
                  ],
                  hGap16,
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: visit.patientPhone != null
                              ? () => _call(visit.patientPhone)
                              : null,
                          icon: Icon(Icons.call_outlined, size: 15.sp),
                          label: Text(context.tr.call_label),
                        ),
                      ),
                      wGap8,
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed:
                              visit.latitudeText != null &&
                                  visit.longitudeText != null
                              ? () => _launchMap(
                                  visit.latitudeText!,
                                  visit.longitudeText!,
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
            ),
            hGap16,
            if (!isCompleted)
              Row(
                children: [
                  if (next != null)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _advanceStatus(next),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.customColors.brandPrimary,
                          padding: EdgeInsets.symmetric(vertical: 14.h),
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
                    icon: Icon(Icons.monitor_heart_outlined, size: 16.sp),
                    label: Text(context.tr.record_vitals_label),
                  ),
                ),
                if (!isCompleted) ...[
                  wGap8,
                  Expanded(
                    child: BlocBuilder<NurseVisitsCubit, NurseVisitsState>(
                      builder: (context, state) {
                        final loading = state.maybeWhen(
                          completeVisitLoading: () => true,
                          orElse: () => false,
                        );
                        return ElevatedButton(
                          onPressed: loading ? null : _completeVisit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.customColors.success,
                            padding: EdgeInsets.symmetric(vertical: 14.h),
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
            hGap20,
            _buildTasksSection(context),
            hGap100,
          ],
        ),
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

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16.sp, color: context.customColors.textMuted),
        wGap8,
        Expanded(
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
                  Text(
                    context.tr.tasks_label,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  hGap8,
                  ...tasks.map(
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
                  ),
                ],
              ),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
