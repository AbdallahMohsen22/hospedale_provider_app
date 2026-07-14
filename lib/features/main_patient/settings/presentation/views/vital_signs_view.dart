import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/vitals_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/vitals_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/vitals_state.dart';
import 'package:intl/intl.dart';

class VitalSignsView extends StatefulWidget {
  const VitalSignsView({super.key});

  @override
  State<VitalSignsView> createState() => _VitalSignsViewState();
}

class _VitalSignsViewState extends State<VitalSignsView> {
  final ScrollController _scrollController = ScrollController();
  bool _isFetchingMore = false;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<VitalsCubit>();
    cubit.getVitals();
    cubit.getLatestVitals();

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() async {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100 &&
        !_isFetchingMore) {
      setState(() => _isFetchingMore = true);
      final isDone = await context.read<VitalsCubit>().loadMoreVitals();
      if (mounted) setState(() => _isFetchingMore = false);
      if (isDone) {
        _scrollController.removeListener(_onScroll);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  String _formatDate(String? raw) {
    if (raw == null) return '--';
    try {
      final dt = DateTime.parse(raw).toLocal();
      return DateFormat('dd MMM yyyy, HH:mm').format(dt);
    } catch (_) {
      return raw;
    }
  }

  Color _getPainColor(dynamic score) {
    final s = (score as num?)?.toInt() ?? 0;
    if (s <= 3) return const Color(0xFF10B981);
    if (s <= 6) return const Color(0xFFF59E0B);
    return const Color(0xFFEF4444);
  }

  void _showRecordDialog(BuildContext ctx) {
    showDialog(
      context: ctx,
      barrierDismissible: false,
      builder: (_) => BlocProvider.value(
        value: ctx.read<VitalsCubit>(),
        child: const _RecordVitalsDialog(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.vital_signs,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
        /*actions: [
          Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: TextButton.icon(
              onPressed: () => _showRecordDialog(context),
              icon: const Icon(Icons.add_circle_outline, size: 18),
              label: Text(
                context.tr.record_vitals,
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w700),
              ),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF13354E),
                backgroundColor: const Color(0xFF13354E).withOpacity(0.07),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
              ),
            ),
          ),
        ],*/
      ),
      body: BlocConsumer<VitalsCubit, VitalsState>(
        listener: (context, state) {
          state.maybeWhen(
            addVitalSuccess: (_) {
              AppHelper.showToast(context.tr.vital_recorded_success);
            },
            // addVitalError is handled inside the dialog's own BlocConsumer listener
            // to avoid showing a duplicate snackbar.
            deleteVitalSuccess: (_) {
              AppHelper.showToast(context.tr.vital_deleted_success);
            },
            deleteVitalError: (msg) => AppHelper.showToast(msg, isError: true),
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            getVitalsLoading: () => const Center(
              child: CircularProgressIndicator(color: Color(0xFF13354E)),
            ),
            getVitalsError: (msg) => _ErrorView(
              message: msg,
              onRetry: () => context.read<VitalsCubit>().getVitals(),
            ),
            orElse: () {
              final cubit = context.read<VitalsCubit>();
              final vitals = cubit.allVitals;
              return RefreshIndicator(
                color: const Color(0xFF13354E),
                onRefresh: () async {
                  await cubit.getVitals();
                  cubit.getLatestVitals();
                },
                child: CustomScrollView(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    // ── Latest Measurement Card ──
                    SliverToBoxAdapter(
                      child: _LatestVitalCard(
                        formatDate: _formatDate,
                        getPainColor: _getPainColor,
                      ),
                    ),
                    // ── History header ──
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 12.h),
                        child: Text(
                          context.tr.vital_signs_history,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF13354E),
                          ),
                        ),
                      ),
                    ),
                    // ── List ──
                    if (vitals.isEmpty)
                      SliverFillRemaining(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.monitor_heart_outlined,
                                size: 64.sp,
                                color: const Color(0xFFCBD5E1),
                              ),
                              hGap16,
                              Text(
                                context.tr.no_vitals_found,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: const Color(0xFF94A3B8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (ctx, i) => _VitalCard(
                              vital: vitals[i],
                              formatDate: _formatDate,
                              getPainColor: _getPainColor,
                            ),
                            childCount: vitals.length,
                          ),
                        ),
                      ),
                    // ── Load-more indicator ──
                    if (_isFetchingMore)
                      const SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: Color(0xFF13354E),
                            ),
                          ),
                        ),
                      ),
                    SliverToBoxAdapter(child: hGap32),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showRecordDialog(context),
        backgroundColor: const Color(0xFF13354E),
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          context.tr.record_vitals,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

// ─── Latest Vital Card ────────────────────────────────────────────────────────

class _LatestVitalCard extends StatelessWidget {
  const _LatestVitalCard({
    required this.formatDate,
    required this.getPainColor,
  });
  final String Function(String?) formatDate;
  final Color Function(dynamic) getPainColor;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VitalsCubit, VitalsState>(
      buildWhen: (prev, curr) => curr.maybeWhen(
        getLatestVitalsLoading: () => true,
        getLatestVitalsSuccess: (_) => true,
        getLatestVitalsError: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return state.maybeWhen(
          getLatestVitalsLoading: () => _cardShell(
            context,
            child: const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          ),
          getLatestVitalsError: (_) => const SizedBox.shrink(),
          getLatestVitalsSuccess: (vital) => _cardShell(
            context,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: const Icon(
                        Icons.monitor_heart,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    wGap12,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.tr.latest_measurement,
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: Colors.white.withOpacity(0.8),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            formatDate(vital.recordedAt),
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.white.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                hGap16,
                Wrap(
                  spacing: 12.w,
                  runSpacing: 10.h,
                  children: [
                    if (vital.temperature != null)
                      _LatestChip(
                        icon: Icons.thermostat,
                        label: '${vital.temperature}°C',
                      ),
                    if (vital.bloodPressure != null)
                      _LatestChip(
                        icon: Icons.favorite,
                        label: vital.bloodPressure!,
                      ),
                    if (vital.heartRate != null)
                      _LatestChip(
                        icon: Icons.monitor_heart,
                        label: '${vital.heartRate} bpm',
                      ),
                    if (vital.spo2 != null)
                      _LatestChip(
                        icon: Icons.air,
                        label: '${vital.spo2}% SpO₂',
                      ),
                    if (vital.weight != null)
                      _LatestChip(
                        icon: Icons.monitor_weight,
                        label: '${vital.weight} kg',
                      ),
                    if (vital.bloodGlucose != null)
                      _LatestChip(
                        icon: Icons.bloodtype,
                        label: '${vital.bloodGlucose} mg/dL',
                      ),
                  ],
                ),
                if (vital.painScore != null) ...[
                  hGap12,
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: getPainColor(vital.painScore).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: getPainColor(vital.painScore).withOpacity(0.5),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.mood_bad,
                          size: 14,
                          color: getPainColor(vital.painScore),
                        ),
                        wGap4,
                        Text(
                          '${context.tr.pain_label}: ${vital.painScore}'
                          '${vital.painLabel != null ? " (${vital.painLabel})" : ""}',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _cardShell(BuildContext context, {required Widget child}) {
    return Container(
      margin: EdgeInsets.all(16.r),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF13354E), Color(0xFF1E5F74)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF13354E).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _LatestChip extends StatelessWidget {
  const _LatestChip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: Colors.white.withOpacity(0.85)),
          wGap4,
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Vital History Card ───────────────────────────────────────────────────────

class _VitalCard extends StatelessWidget {
  const _VitalCard({
    required this.vital,
    required this.formatDate,
    required this.getPainColor,
  });
  final VitalSignModel vital;
  final String Function(String?) formatDate;
  final Color Function(dynamic) getPainColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        vitalDetailsPageRoute,
        arguments: vital.id,
      ),
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: const Icon(
                    Icons.favorite_border,
                    color: Color(0xFF3B82F6),
                    size: 18,
                  ),
                ),
                wGap12,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        formatDate(vital.recordedAt),
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF13354E),
                        ),
                      ),
                      if (vital.notes != null && vital.notes!.isNotEmpty)
                        Text(
                          vital.notes!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFFCBD5E1),
                  size: 20,
                ),
              ],
            ),
            hGap12,
            // Metrics row
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                if (vital.temperature != null)
                  _MetricChip(
                    label: '${vital.temperature}°C',
                    color: const Color(0xFFFEF3C7),
                    textColor: const Color(0xFFD97706),
                    icon: Icons.thermostat,
                  ),
                if (vital.bloodPressure != null)
                  _MetricChip(
                    label: vital.bloodPressure!,
                    color: const Color(0xFFFFE4E6),
                    textColor: const Color(0xFFE11D48),
                    icon: Icons.favorite,
                  ),
                if (vital.heartRate != null)
                  _MetricChip(
                    label: '${vital.heartRate} bpm',
                    color: const Color(0xFFFCE7F3),
                    textColor: const Color(0xFFDB2777),
                    icon: Icons.monitor_heart,
                  ),
                if (vital.spo2 != null)
                  _MetricChip(
                    label: '${vital.spo2}%',
                    color: const Color(0xFFE0F2FE),
                    textColor: const Color(0xFF0284C7),
                    icon: Icons.air,
                  ),
                if (vital.weight != null)
                  _MetricChip(
                    label: '${vital.weight} kg',
                    color: const Color(0xFFF0FDF4),
                    textColor: const Color(0xFF16A34A),
                    icon: Icons.monitor_weight,
                  ),
                if (vital.bloodGlucose != null)
                  _MetricChip(
                    label: '${vital.bloodGlucose} mg/dL',
                    color: const Color(0xFFFFF7ED),
                    textColor: const Color(0xFFEA580C),
                    icon: Icons.bloodtype,
                  ),
              ],
            ),
            if (vital.painScore != null) ...[
              hGap8,
              Row(
                children: [
                  Container(
                    width: 8.w,
                    height: 8.w,
                    decoration: BoxDecoration(
                      color: getPainColor(vital.painScore),
                      shape: BoxShape.circle,
                    ),
                  ),
                  wGap4,
                  Text(
                    '${context.tr.pain_label}: ${vital.painScore}'
                    '${vital.painLabel != null ? " · ${vital.painLabel}" : ""}',
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: const Color(0xFF64748B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({
    required this.label,
    required this.color,
    required this.textColor,
    required this.icon,
  });
  final String label;
  final Color color;
  final Color textColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          wGap4,
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Error widget ─────────────────────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 56, color: Color(0xFFEF4444)),
          hGap12,
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.sp, color: const Color(0xFF64748B)),
          ),
          hGap16,
          ElevatedButton(
            onPressed: onRetry,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF13354E),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(
              context.tr.retry,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Record Vitals Dialog ─────────────────────────────────────────────────────

class _RecordVitalsDialog extends StatefulWidget {
  const _RecordVitalsDialog();

  @override
  State<_RecordVitalsDialog> createState() => _RecordVitalsDialogState();
}

class _RecordVitalsDialogState extends State<_RecordVitalsDialog> {
  final _formKey = GlobalKey<FormState>();
  final _tempCtrl = TextEditingController();
  final _systolicCtrl = TextEditingController();
  final _diastolicCtrl = TextEditingController();
  final _hrCtrl = TextEditingController();
  final _spo2Ctrl = TextEditingController();
  final _weightCtrl = TextEditingController();
  final _glucoseCtrl = TextEditingController();
  final _painCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  @override
  void dispose() {
    _tempCtrl.dispose();
    _systolicCtrl.dispose();
    _diastolicCtrl.dispose();
    _hrCtrl.dispose();
    _spo2Ctrl.dispose();
    _weightCtrl.dispose();
    _glucoseCtrl.dispose();
    _painCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<VitalsCubit>().addVital(
      tempC: double.parse(_tempCtrl.text.trim()),
      bpSystolic: _systolicCtrl.text.trim().isNotEmpty
          ? int.tryParse(_systolicCtrl.text.trim())
          : null,
      bpDiastolic: _diastolicCtrl.text.trim().isNotEmpty
          ? int.tryParse(_diastolicCtrl.text.trim())
          : null,
      heartRate: _hrCtrl.text.trim().isNotEmpty
          ? int.tryParse(_hrCtrl.text.trim())
          : null,
      spo2: _spo2Ctrl.text.trim().isNotEmpty
          ? int.tryParse(_spo2Ctrl.text.trim())
          : null,
      weightKg: _weightCtrl.text.trim().isNotEmpty
          ? double.tryParse(_weightCtrl.text.trim())
          : null,
      glucoseMgdl: _glucoseCtrl.text.trim().isNotEmpty
          ? int.tryParse(_glucoseCtrl.text.trim())
          : null,
      painScore: _painCtrl.text.trim().isNotEmpty
          ? int.tryParse(_painCtrl.text.trim())
          : null,
      clinicalNotes: _notesCtrl.text.trim().isNotEmpty
          ? _notesCtrl.text.trim()
          : null,
    );
    // NOTE: do NOT pop here — wait for addVitalSuccess / addVitalError in the listener below.
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VitalsCubit, VitalsState>(
      listener: (context, state) {
        state.maybeWhen(
          addVitalSuccess: (_) {
            Navigator.pop(context);
          },
          addVitalError: (msg) => AppHelper.showToast(msg, isError: true),
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          addVitalLoading: () => true,
          orElse: () => false,
        );

        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
          child: Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 24.h,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 40,
                    offset: const Offset(0, 16),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ── Dialog Header ──
                  Container(
                    padding: EdgeInsets.all(20.r),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF13354E), Color(0xFF1E5F74)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24.r),
                        topRight: Radius.circular(24.r),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8.r),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: const Icon(
                            Icons.monitor_heart,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                        wGap12,
                        Expanded(
                          child: Text(
                            context.tr.record_vitals,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                  // ── Form Body ──
                  Flexible(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(20.r),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Temperature – required
                            _buildField(
                              controller: _tempCtrl,
                              label: context.tr.temperature,
                              //hint: context.tr.temp_hint,
                              hint: "",
                              icon: Icons.thermostat_outlined,
                              suffix: '°C',
                              required: true,
                              isDecimal: true,
                            ),
                            hGap16,
                            // Blood Pressure
                            _sectionLabel(context.tr.blood_pressure),
                            hGap8,
                            Row(
                              children: [
                                Expanded(
                                  child: _buildField(
                                    controller: _systolicCtrl,
                                    label: context.tr.systolic,
                                    //hint: context.tr.bp_systolic_hint,
                                    hint: "",
                                    required: false,
                                    isDecimal: false,
                                  ),
                                ),
                                wGap12,
                                Expanded(
                                  child: _buildField(
                                    controller: _diastolicCtrl,
                                    label: context.tr.diastolic,
                                    //hint: context.tr.bp_diastolic_hint,
                                    hint: "",
                                    required: false,
                                    isDecimal: false,
                                  ),
                                ),
                              ],
                            ),
                            hGap16,
                            Row(
                              children: [
                                Expanded(
                                  child: _buildField(
                                    controller: _hrCtrl,
                                    label: context.tr.heart_rate_label,
                                    //hint: context.tr.heart_rate_hint,
                                    hint: "",
                                    icon: Icons.favorite_border,
                                    suffix: 'bpm',
                                    required: false,
                                    isDecimal: false,
                                  ),
                                ),
                                wGap12,
                                Expanded(
                                  child: _buildField(
                                    controller: _spo2Ctrl,
                                    label: context.tr.spo2_label,
                                    //hint: context.tr.spo2_hint,
                                    hint: "",
                                    icon: Icons.air_outlined,
                                    suffix: '%',
                                    required: false,
                                    isDecimal: false,
                                  ),
                                ),
                              ],
                            ),
                            hGap16,
                            Row(
                              children: [
                                Expanded(
                                  child: _buildField(
                                    controller: _weightCtrl,
                                    label: context.tr.weight_label,
                                    //hint: context.tr.weight_hint,
                                    hint: "",
                                    icon: Icons.monitor_weight_outlined,
                                    suffix: 'kg',
                                    required: false,
                                    isDecimal: true,
                                  ),
                                ),
                                wGap12,
                                Expanded(
                                  child: _buildField(
                                    controller: _glucoseCtrl,
                                    label: context.tr.blood_glucose,
                                    //hint: context.tr.glucose_hint,
                                    hint: "",
                                    icon: Icons.bloodtype_outlined,
                                    suffix: 'mg/dL',
                                    required: false,
                                    isDecimal: false,
                                  ),
                                ),
                              ],
                            ),
                            hGap16,
                            _buildField(
                              controller: _painCtrl,
                              label: context.tr.pain_score_label,
                              hint: context.tr.pain_hint,
                              icon: Icons.mood_bad_outlined,
                              required: false,
                              isDecimal: false,
                              validator: (v) {
                                if (v == null || v.isEmpty) return null;
                                final n = int.tryParse(v);
                                if (n == null || n < 0 || n > 10) {
                                  return '0–10';
                                }
                                return null;
                              },
                            ),
                            hGap16,
                            _buildField(
                              controller: _notesCtrl,
                              label: context.tr.clinical_notes,
                              hint: context.tr.notes_hint,
                              icon: Icons.notes_outlined,
                              required: false,
                              isDecimal: false,
                              keyboardType: TextInputType.text,
                              maxLines: 3,
                            ),
                            hGap24,
                            // ── Actions ──
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () => Navigator.pop(context),
                                    style: OutlinedButton.styleFrom(
                                      minimumSize: Size(0, 52.h),
                                      side: const BorderSide(
                                        color: Color(0xFFCBD5E1),
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          14.r,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      context.tr.cancel,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF64748B),
                                      ),
                                    ),
                                  ),
                                ),
                                wGap12,
                                Expanded(
                                  //flex: 2,
                                  child: ElevatedButton(
                                    onPressed: isLoading ? null : _submit,
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: Size(0, 52.h),
                                      backgroundColor: const Color(0xFF13354E),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          14.r,
                                        ),
                                      ),
                                    ),
                                    child: isLoading
                                        ? const SizedBox(
                                            height: 22,
                                            width: 22,
                                            child: CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 2.5,
                                            ),
                                          )
                                        : Text(
                                            context.tr.submit,
                                            style: TextStyle(
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                            ),
                                          ),
                                  ),
                                ),
                              ],
                            ),
                            hGap8,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _sectionLabel(String text) => Text(
    text,
    style: TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w700,
      color: const Color(0xFF94A3B8),
      letterSpacing: 0.4,
    ),
  );

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required bool required,
    required bool isDecimal,
    IconData? icon,
    String? suffix,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF13354E),
              ),
            ),
            if (required)
              Text(
                ' *',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: const Color(0xFFEF4444),
                ),
              ),
          ],
        ),
        hGap5,
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType:
              keyboardType ??
              (isDecimal
                  ? const TextInputType.numberWithOptions(decimal: true)
                  : TextInputType.number),
          inputFormatters: maxLines > 1
              ? null
              : [
                  isDecimal
                      ? FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))
                      : FilteringTextInputFormatter.digitsOnly,
                ],
          style: TextStyle(fontSize: 14.sp, color: const Color(0xFF13354E)),
          validator:
              validator ??
              (v) {
                if (required && (v == null || v.trim().isEmpty)) {
                  return context.tr.field_is_required;
                }
                return null;
              },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: const Color(0xFFCBD5E1),
              fontSize: 13.sp,
            ),
            prefixIcon: icon != null
                ? Icon(icon, color: const Color(0xFF94A3B8), size: 18)
                : null,
            suffixText: suffix,
            suffixStyle: TextStyle(
              color: const Color(0xFF94A3B8),
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(
                color: Color(0xFF13354E),
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFEF4444)),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 13.h,
            ),
          ),
        ),
      ],
    );
  }
}
