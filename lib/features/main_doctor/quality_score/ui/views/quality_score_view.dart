import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/data/models/quality_score_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/logic/quality_score_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/logic/quality_score_state.dart';

class QualityScoreView extends StatefulWidget {
  const QualityScoreView({super.key});

  @override
  State<QualityScoreView> createState() => _QualityScoreViewState();
}

class _QualityScoreViewState extends State<QualityScoreView> {
  @override
  void initState() {
    super.initState();
    context.read<QualityScoreCubit>().getQualityScore();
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
          context.tr.provider_quality_score,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
      ),
      body: BlocBuilder<QualityScoreCubit, QualityScoreState>(
        builder: (context, state) {
          final data = state.data;
          if (state.isLoading && data == null) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF13354E)),
            );
          }
          if (data == null) return const SizedBox.shrink();
          return ResponsiveScaffoldBody(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCFCE7),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    children: [
                      Text(
                        context.tr.provider_status_caps,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF15803D),
                          letterSpacing: 0.5,
                        ),
                      ),
                      hGap4,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.workspace_premium, color: Color(0xFF15803D), size: 18),
                          wGap8,
                          Text(
                            data.statusLabel,
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF14532D),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                hGap16,
                _statCard(
                  icon: Icons.star,
                  iconColor: Colors.amber,
                  label: context.tr.average_rating,
                  value: data.averageRating.toStringAsFixed(2),
                  badge: '+${data.ratingChangePercent.toStringAsFixed(1)}%',
                ),
                hGap12,
                _statCard(
                  icon: Icons.check_circle_outline,
                  iconColor: const Color(0xFF2563EB),
                  label: context.tr.acceptance_rate,
                  value: '${data.acceptanceRate.toStringAsFixed(1)}%',
                  progress: data.acceptanceRate / 100,
                ),
                hGap12,
                _statCard(
                  icon: Icons.task_alt,
                  iconColor: const Color(0xFF16A34A),
                  label: context.tr.completion_rate,
                  value: '${data.completionRate.toStringAsFixed(0)}%',
                  progress: data.completionRate / 100,
                  progressColor: const Color(0xFF16A34A),
                ),
                hGap12,
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: const Border(left: BorderSide(color: Color(0xFFEF4444), width: 4)),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.schedule, color: Color(0xFF64748B), size: 16),
                                wGap8,
                                Text(
                                  context.tr.late_visits_30d,
                                  style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B)),
                                ),
                              ],
                            ),
                            hGap4,
                            Text(
                              '${data.lateVisits30d}',
                              style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF13354E),
                              ),
                            ),
                            Text(
                              '↘ ${context.tr.down_from} ${data.lateVisitsPrevious} ${context.tr.last_month}',
                              style: TextStyle(fontSize: 11.sp, color: const Color(0xFF16A34A)),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          context.tr.low_risk,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF15803D),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                hGap20,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.tr.weekly_goals,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF13354E),
                      ),
                    ),
                    Text(
                      context.tr.adjust_goals,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF2563EB),
                      ),
                    ),
                  ],
                ),
                hGap12,
                ...data.weeklyGoals.map(_buildGoalRow),
                hGap20,
                Text(
                  context.tr.patient_feedback,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF13354E),
                  ),
                ),
                hGap12,
                ...data.feedback.map(_buildFeedbackCard),
                hGap12,
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(double.infinity, 48.h),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                  ),
                  child: Text(
                    context.tr.view_all_reviews,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF13354E),
                    ),
                  ),
                ),
                hGap20,
                _buildTrendCard(data.trend),
                hGap40,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    String? badge,
    double? progress,
    Color progressColor = const Color(0xFF13354E),
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: iconColor, size: 20),
              if (badge != null)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCFCE7),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    badge,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF15803D),
                    ),
                  ),
                ),
            ],
          ),
          hGap8,
          Text(label, style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B))),
          hGap4,
          Text(
            value,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF13354E),
            ),
          ),
          if (progress != null) ...[
            hGap8,
            ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6.h,
                backgroundColor: const Color(0xFFE2E8F0),
                color: progressColor,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildGoalRow(WeeklyGoal goal) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                goal.label,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                ),
              ),
              Text(
                '${goal.current} / ${goal.target}',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                ),
              ),
            ],
          ),
          hGap8,
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: LinearProgressIndicator(
              value: goal.progress,
              minHeight: 6.h,
              backgroundColor: const Color(0xFFE2E8F0),
              color: const Color(0xFF13354E),
            ),
          ),
          hGap6,
          Text(
            goal.note,
            style: TextStyle(fontSize: 11.sp, color: const Color(0xFF94A3B8)),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackCard(PatientFeedback fb) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                fb.name,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    Icons.star,
                    size: 14,
                    color: i < fb.rating ? Colors.amber : const Color(0xFFE2E8F0),
                  ),
                ),
              ),
            ],
          ),
          hGap4,
          Text(
            '"${fb.comment}"',
            style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B), height: 1.4),
          ),
          hGap6,
          Text(
            fb.timeAgo.toUpperCase(),
            style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w700, color: const Color(0xFF94A3B8)),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendCard(List<MonthlyTrendPoint> trend) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.service_performance_trend,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                ),
              ),
              Text(
                context.tr.quarterly_caps,
                style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w800, color: const Color(0xFF64748B)),
              ),
            ],
          ),
          hGap16,
          SizedBox(
            height: 120.h,
            child: BarChart(
              BarChartData(
                maxY: 1.1,
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final i = value.toInt();
                        if (i < 0 || i >= trend.length) return const SizedBox.shrink();
                        final isLast = i == trend.length - 1;
                        return Padding(
                          padding: EdgeInsets.only(top: 8.h),
                          child: Text(
                            trend[i].label,
                            style: TextStyle(
                              fontSize: 9.sp,
                              fontWeight: isLast ? FontWeight.w800 : FontWeight.w600,
                              color: isLast ? const Color(0xFF13354E) : const Color(0xFF94A3B8),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: [
                  for (var i = 0; i < trend.length; i++)
                    BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: trend[i].value,
                          width: 22.w,
                          borderRadius: BorderRadius.circular(6.r),
                          color: i == trend.length - 1
                              ? const Color(0xFF13354E)
                              : const Color(0xFFB9C7D4),
                        ),
                      ],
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
