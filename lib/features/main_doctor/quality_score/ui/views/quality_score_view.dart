import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/data/models/quality_score_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/logic/quality_score_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/logic/quality_score_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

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
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.provider_quality_score,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<QualityScoreCubit, QualityScoreState>(
        builder: (context, state) {
          final data = state.data;
          if (state.isLoading && data == null) {
            return _buildQualityScoreSkeleton();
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
                    color: context.customColors.successBg,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    children: [
                      Text(
                        context.tr.provider_status_caps,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.success,
                          letterSpacing: 0.5,
                        ),
                      ),
                      hGap4,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.workspace_premium,
                            color: context.customColors.success,
                            size: 18,
                          ),
                          wGap8,
                          Text(
                            data.statusLabel,
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w800,
                              color: context.customColors.success,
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
                  iconColor: context.customColors.accentBlue,
                  label: context.tr.acceptance_rate,
                  value: '${data.acceptanceRate.toStringAsFixed(1)}%',
                  progress: data.acceptanceRate / 100,
                ),
                hGap12,
                _statCard(
                  icon: Icons.task_alt,
                  iconColor: context.customColors.success,
                  label: context.tr.completion_rate,
                  value: '${data.completionRate.toStringAsFixed(0)}%',
                  progress: data.completionRate / 100,
                  progressColor: context.customColors.success,
                ),
                hGap12,
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: context.customColors.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border(
                      left: BorderSide(
                        color: context.customColors.danger,
                        width: 4,
                      ),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 8,
                      ),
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
                                Icon(
                                  Icons.schedule,
                                  color: context.customColors.textSecondary,
                                  size: 16,
                                ),
                                wGap8,
                                Text(
                                  context.tr.late_visits_30d,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: context.customColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            hGap4,
                            Text(
                              '${data.lateVisits30d}',
                              style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w800,
                                color: context.customColors.textPrimary,
                              ),
                            ),
                            Text(
                              '↘ ${context.tr.down_from} ${data.lateVisitsPrevious} ${context.tr.last_month}',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: context.customColors.success,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 5.h,
                        ),
                        decoration: BoxDecoration(
                          color: context.customColors.successBg,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          context.tr.low_risk,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: context.customColors.success,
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
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    Text(
                      context.tr.adjust_goals,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: context.customColors.accentBlue,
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
                    color: context.customColors.textPrimary,
                  ),
                ),
                hGap12,
                ...data.feedback.map(_buildFeedbackCard),
                hGap12,
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(double.infinity, 48.h),
                    side: BorderSide(color: context.customColors.borderStrong),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    context.tr.view_all_reviews,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      color: context.customColors.textPrimary,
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

  Widget _buildQualityScoreSkeleton() {
    return AppSkeletonizer(
      enabled: true,
      child: ResponsiveScaffoldBody(
        child: ListView(
          padding: EdgeInsets.all(16.r),
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                color: context.customColors.successBg,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                children: [
                  const Bone.text(width: 90),
                  hGap4,
                  const Bone.text(width: 120, fontSize: 15),
                ],
              ),
            ),
            hGap16,
            _skeletonStatCard(),
            hGap12,
            _skeletonStatCard(hasProgress: true),
            hGap12,
            _skeletonStatCard(hasProgress: true),
            hGap12,
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: context.customColors.surface,
                borderRadius: BorderRadius.circular(16.r),
                border: Border(
                  left: BorderSide(
                    color: context.customColors.danger,
                    width: 4,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Bone.text(width: 110),
                        hGap4,
                        const Bone.text(width: 40, fontSize: 22),
                        const Bone.text(width: 140),
                      ],
                    ),
                  ),
                  const Bone.button(width: 70, height: 24),
                ],
              ),
            ),
            hGap20,
            const Bone.text(width: 110, fontSize: 14),
            hGap12,
            _skeletonGoalRow(),
            _skeletonGoalRow(),
            hGap20,
            const Bone.text(width: 120, fontSize: 14),
            hGap12,
            _skeletonFeedbackCard(),
            hGap20,
            Container(
              width: double.infinity,
              height: 180.h,
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Bone.text(width: 160),
                  hGap16,
                  const Expanded(child: Bone(width: double.infinity)),
                ],
              ),
            ),
            hGap40,
          ],
        ),
      ),
    );
  }

  Widget _skeletonStatCard({bool hasProgress = false}) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Bone.circle(size: 20.r),
          hGap8,
          const Bone.text(width: 90),
          hGap4,
          const Bone.text(width: 60, fontSize: 20),
          if (hasProgress) ...[
            hGap8,
            Bone(
              height: 6.h,
              width: double.infinity,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ],
        ],
      ),
    );
  }

  Widget _skeletonGoalRow() {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Bone.text(width: 100),
              Bone.text(width: 50),
            ],
          ),
          hGap8,
          Bone(
            height: 6.h,
            width: double.infinity,
            borderRadius: BorderRadius.circular(10.r),
          ),
          hGap6,
          const Bone.text(width: 130),
        ],
      ),
    );
  }

  Widget _skeletonFeedbackCard() {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Bone.text(width: 90),
              Bone.text(width: 80),
            ],
          ),
          hGap4,
          const Bone.text(width: double.infinity),
          hGap6,
          const Bone.text(width: 60),
        ],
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
    Color? progressColor,
  }) {
    return Container(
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: iconColor, size: 20),
              if (badge != null)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: context.customColors.successBg,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    badge,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.success,
                    ),
                  ),
                ),
            ],
          ),
          hGap8,
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: context.customColors.textSecondary,
            ),
          ),
          hGap4,
          Text(
            value,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          if (progress != null) ...[
            hGap8,
            ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6.h,
                backgroundColor: context.customColors.borderStrong,
                color: progressColor ?? context.customColors.brandPrimary,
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
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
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
                  color: context.customColors.textPrimary,
                ),
              ),
              Text(
                '${goal.current} / ${goal.target}',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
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
              backgroundColor: context.customColors.borderStrong,
              color: context.customColors.brandPrimary,
            ),
          ),
          hGap6,
          Text(
            goal.note,
            style: TextStyle(
              fontSize: 11.sp,
              color: context.customColors.textMuted,
            ),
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
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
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
                  color: context.customColors.textPrimary,
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    Icons.star,
                    size: 14,
                    color: i < fb.rating
                        ? Colors.amber
                        : context.customColors.borderStrong,
                  ),
                ),
              ),
            ],
          ),
          hGap4,
          Text(
            '"${fb.comment}"',
            style: TextStyle(
              fontSize: 12.sp,
              color: context.customColors.textSecondary,
              height: 1.4,
            ),
          ),
          hGap6,
          Text(
            fb.timeAgo.toUpperCase(),
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w700,
              color: context.customColors.textMuted,
            ),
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
        color: context.customColors.surfaceMuted,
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
                  color: context.customColors.textPrimary,
                ),
              ),
              Text(
                context.tr.quarterly_caps,
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textSecondary,
                ),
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
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final i = value.toInt();
                        if (i < 0 || i >= trend.length)
                          return const SizedBox.shrink();
                        final isLast = i == trend.length - 1;
                        return Padding(
                          padding: EdgeInsets.only(top: 8.h),
                          child: Text(
                            trend[i].label,
                            style: TextStyle(
                              fontSize: 9.sp,
                              fontWeight: isLast
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                              color: isLast
                                  ? context.customColors.textPrimary
                                  : context.customColors.textMuted,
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
                              ? context.customColors.brandPrimary
                              : context.customColors.hintDisabled,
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
