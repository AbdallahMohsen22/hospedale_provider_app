import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/data/models/health_feed_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/logic/health_feed_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/logic/health_feed_state.dart';

class HealthFeedView extends StatefulWidget {
  const HealthFeedView({required this.patientId, super.key});
  final int patientId;

  @override
  State<HealthFeedView> createState() => _HealthFeedViewState();
}

class _HealthFeedViewState extends State<HealthFeedView> {
  @override
  void initState() {
    super.initState();
    context.read<HealthFeedCubit>().getHealthFeed(widget.patientId);
  }

  (IconData, Color) _iconFor(HealthFeedType type) {
    return switch (type) {
      HealthFeedType.lab => (Icons.biotech_outlined, const Color(0xFFDC2626)),
      HealthFeedType.medication => (Icons.medication_outlined, const Color(0xFF2563EB)),
      HealthFeedType.imaging => (Icons.image_outlined, const Color(0xFF13354E)),
      HealthFeedType.followUp => (Icons.favorite_border, const Color(0xFF16A34A)),
      HealthFeedType.hospitalization => (Icons.local_hospital_outlined, const Color(0xFF7C3AED)),
    };
  }

  String _labelFor(BuildContext context, HealthFeedType type) {
    return switch (type) {
      HealthFeedType.lab => context.tr.critical_lab_result,
      HealthFeedType.medication => context.tr.medication_update,
      HealthFeedType.imaging => context.tr.imaging_label,
      HealthFeedType.followUp => context.tr.follow_up_visit,
      HealthFeedType.hospitalization => context.tr.hospitalization_label,
    };
  }

  @override
  Widget build(BuildContext context) {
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
          context.tr.unified_health_feed,
          style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E)),
        ),
      ),
      body: BlocBuilder<HealthFeedCubit, HealthFeedState>(
        builder: (context, state) {
          if (state.isLoading && state.events.isEmpty) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF13354E)));
          }
          final groups = <String, List<HealthFeedEvent>>{};
          for (final e in state.events) {
            groups.putIfAbsent(e.monthGroup, () => []).add(e);
          }
          return ResponsiveScaffoldBody(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                Text(
                  context.tr.chronological_journey,
                  style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B)),
                ),
                hGap16,
                for (final entry in groups.entries) ...[
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      entry.key.toUpperCase(),
                      style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w800, color: const Color(0xFF64748B)),
                    ),
                  ),
                  hGap12,
                  ...entry.value.map(_buildEventCard),
                  hGap12,
                ],
                hGap40,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildEventCard(HealthFeedEvent event) {
    final (icon, color) = _iconFor(event.type);
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
                child: Icon(icon, color: color, size: 18),
              ),
              wGap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _labelFor(context, event.type).toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        color: event.isCritical ? const Color(0xFFDC2626) : color,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      event.title,
                      style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E)),
                    ),
                  ],
                ),
              ),
              Text(event.date, style: TextStyle(fontSize: 11.sp, color: const Color(0xFF94A3B8))),
            ],
          ),
          if (event.detailLines.isNotEmpty) ...[
            hGap12,
            ...event.detailLines.map(
              (l) => Container(
                margin: EdgeInsets.only(bottom: 6.h),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: l.contains('↗') ? const Color(0xFFFEF2F2) : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  l,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: l.contains('↗') ? const Color(0xFFDC2626) : const Color(0xFF13354E),
                  ),
                ),
              ),
            ),
          ],
          if (event.subtitle != null) ...[
            hGap8,
            Text(
              event.subtitle!,
              style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B), height: 1.4),
            ),
          ],
        ],
      ),
    );
  }
}
