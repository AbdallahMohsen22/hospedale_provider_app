import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/vitals_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/vitals_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/vitals_state.dart';
import 'package:intl/intl.dart';

class VitalDetailsView extends StatefulWidget {
  const VitalDetailsView({required this.vitalId, super.key});
  final int vitalId;

  @override
  State<VitalDetailsView> createState() => _VitalDetailsViewState();
}

class _VitalDetailsViewState extends State<VitalDetailsView> {
  @override
  void initState() {
    super.initState();
    context.read<VitalsCubit>().getVitalDetails(widget.vitalId);
  }

  String _formatDate(String? raw) {
    if (raw == null) return '--';
    try {
      final dt = DateTime.parse(raw).toLocal();
      return DateFormat('EEEE, dd MMMM yyyy\nHH:mm').format(dt);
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

  void _confirmDelete(BuildContext ctx, VitalSignModel vital) {
    showDialog(
      context: ctx,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Color(0xFFEF4444)),
            wGap8,
            Text(
              context.tr.delete,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF13354E),
              ),
            ),
          ],
        ),
        content: Text(
          context.tr.delete_vital_confirm,
          style: TextStyle(fontSize: 14.sp, color: const Color(0xFF64748B)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              context.tr.cancel,
              style: const TextStyle(color: Color(0xFF64748B)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<VitalsCubit>().deleteVital(vital.id!);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(
              context.tr.delete,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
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
          context.tr.vital_details,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
      ),
      body: BlocConsumer<VitalsCubit, VitalsState>(
        listener: (context, state) {
          state.maybeWhen(
            deleteVitalSuccess: (_) {
              AppHelper.showToast(context.tr.vital_deleted_success);
              Navigator.pop(context);
            },
            deleteVitalError: (msg) => AppHelper.showToast(msg, isError: true),
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            getVitalDetailsLoading: () => const Center(
              child: CircularProgressIndicator(color: Color(0xFF13354E)),
            ),
            getVitalDetailsError: (msg) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 56,
                    color: Color(0xFFEF4444),
                  ),
                  hGap12,
                  Text(
                    msg,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  hGap16,
                  ElevatedButton(
                    onPressed: () => context
                        .read<VitalsCubit>()
                        .getVitalDetails(widget.vitalId),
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
            ),
            getVitalDetailsSuccess: (vital) => _buildContent(vital),
            deleteVitalLoading: () => const Center(
              child: CircularProgressIndicator(color: Color(0xFFEF4444)),
            ),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildContent(VitalSignModel vital) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top banner ──
          Container(
            width: double.infinity,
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
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(14.r),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.monitor_heart,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                hGap12,
                Text(
                  context.tr.vital_details,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                hGap4,
                Text(
                  _formatDate(vital.recordedAt),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.white.withOpacity(0.75),
                  ),
                ),
              ],
            ),
          ),
          hGap20,

          // ── Metrics grid ──
          _SectionTitle(title: context.tr.vital_signs),
          hGap12,
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
            childAspectRatio: 1.55,
            children: [
              if (vital.temperature != null)
                _MetricCard(
                  icon: Icons.thermostat,
                  label: context.tr.temperature,
                  value: '${vital.temperature}°C',
                  iconBg: const Color(0xFFFEF3C7),
                  iconColor: const Color(0xFFD97706),
                ),
              if (vital.bloodPressure != null)
                _MetricCard(
                  icon: Icons.favorite,
                  label: context.tr.blood_pressure,
                  value: vital.bloodPressure!,
                  iconBg: const Color(0xFFFFE4E6),
                  iconColor: const Color(0xFFE11D48),
                ),
              if (vital.heartRate != null)
                _MetricCard(
                  icon: Icons.monitor_heart,
                  label: context.tr.heart_rate_label,
                  value: '${vital.heartRate} bpm',
                  iconBg: const Color(0xFFFCE7F3),
                  iconColor: const Color(0xFFDB2777),
                ),
              if (vital.spo2 != null)
                _MetricCard(
                  icon: Icons.air,
                  label: context.tr.spo2_label,
                  value: '${vital.spo2}%',
                  iconBg: const Color(0xFFE0F2FE),
                  iconColor: const Color(0xFF0284C7),
                ),
              if (vital.weight != null)
                _MetricCard(
                  icon: Icons.monitor_weight,
                  label: context.tr.weight_label,
                  value: '${vital.weight} kg',
                  iconBg: const Color(0xFFF0FDF4),
                  iconColor: const Color(0xFF16A34A),
                ),
              if (vital.bloodGlucose != null)
                _MetricCard(
                  icon: Icons.bloodtype,
                  label: context.tr.blood_glucose,
                  value: '${vital.bloodGlucose} mg/dL',
                  iconBg: const Color(0xFFFFF7ED),
                  iconColor: const Color(0xFFEA580C),
                ),
              if (vital.respiratoryRate != null)
                _MetricCard(
                  icon: Icons.wind_power,
                  label: context.tr.respiratory_rate,
                  value: '${vital.respiratoryRate}/min',
                  iconBg: const Color(0xFFF0F9FF),
                  iconColor: const Color(0xFF0369A1),
                ),
            ],
          ),

          // ── Pain ──
          if (vital.painScore != null) ...[
            hGap20,
            _SectionTitle(title: context.tr.pain_label),
            hGap12,
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(
                          color: _getPainColor(
                            vital.painScore,
                          ).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Icon(
                          Icons.mood_bad,
                          color: _getPainColor(vital.painScore),
                          size: 20,
                        ),
                      ),
                      wGap12,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${vital.painScore} / 10',
                              style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w900,
                                color: _getPainColor(vital.painScore),
                              ),
                            ),
                            if (vital.painLabel != null)
                              Text(
                                vital.painLabel!,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  hGap12,
                  // Pain bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4.r),
                    child: LinearProgressIndicator(
                      value: ((vital.painScore as num?)?.toDouble() ?? 0) / 10,
                      minHeight: 8,
                      backgroundColor: const Color(0xFFE2E8F0),
                      valueColor: AlwaysStoppedAnimation(
                        _getPainColor(vital.painScore),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          // ── Notes ──
          if (vital.notes != null && vital.notes!.isNotEmpty) ...[
            hGap20,
            _SectionTitle(title: context.tr.clinical_notes),
            hGap12,
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: const Color(0xFFE2E8F0)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.notes, color: Color(0xFF94A3B8), size: 20),
                  wGap10,
                  Expanded(
                    child: Text(
                      vital.notes!,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF334155),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          hGap32,

          // ── Delete button ──
          SizedBox(
            width: double.infinity,
            height: 52.h,
            child: OutlinedButton.icon(
              onPressed: () => _confirmDelete(context, vital),
              icon: const Icon(Icons.delete_outline, color: Color(0xFFEF4444)),
              label: Text(
                context.tr.delete,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFEF4444),
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFEF4444)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
            ),
          ),
          hGap24,
        ],
      ),
    );
  }
}

// ─── Section Title ─────────────────────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3.w,
          height: 16.h,
          decoration: BoxDecoration(
            color: const Color(0xFF13354E),
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        wGap8,
        Text(
          title,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
      ],
    );
  }
}

// ─── Metric Card ───────────────────────────────────────────────────────────────
class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.iconBg,
    required this.iconColor,
  });
  final IconData icon;
  final String label;
  final String value;
  final Color iconBg;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(7.r),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF13354E),
            ),
          ),
          hGap2,
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              color: const Color(0xFF94A3B8),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
