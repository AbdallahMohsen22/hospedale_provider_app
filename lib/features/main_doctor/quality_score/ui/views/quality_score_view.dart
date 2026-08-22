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
                _buildStatusBanner(data),
                hGap16,
                _buildRatingCard(data),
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
                if (data.feedback.isEmpty)
                  _buildEmptyFeedbackNote()
                else
                  ...data.feedback.map(_buildFeedbackCard),
                if (data.trend.isNotEmpty) ...[
                  hGap20,
                  _buildTrendCard(data.trend),
                ],
                hGap40,
              ],
            ),
          );
        },
      ),
    );
  }

  (Color, Color, IconData) _tierColors(QualityTier tier) {
    switch (tier) {
      case QualityTier.excellent:
      case QualityTier.great:
        return (
          context.customColors.success,
          context.customColors.successBg,
          Icons.workspace_premium,
        );
      case QualityTier.good:
        return (
          context.customColors.accentBlue,
          context.customColors.accentBlueBg,
          Icons.verified_outlined,
        );
      case QualityTier.standard:
        return (
          context.customColors.textSecondary,
          context.customColors.surfaceMuted,
          Icons.person_outline,
        );
    }
  }

  String _tierLabel(QualityTier tier) {
    switch (tier) {
      case QualityTier.excellent:
        return context.tr.excellent_provider;
      case QualityTier.great:
        return context.tr.great_provider;
      case QualityTier.good:
        return context.tr.good_provider;
      case QualityTier.standard:
        return context.tr.provider;
    }
  }

  Widget _buildStatusBanner(QualityScoreData data) {
    final (color, bgColor, icon) = _tierColors(data.tier);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              wGap8,
              Text(
                context.tr.provider_status_caps,
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w800,
                  color: color,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          hGap6,
          Text(
            _tierLabel(data.tier),
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingCard(QualityScoreData data) {
    final changePercent = data.ratingChangePercent;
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 20),
              if (changePercent != null && changePercent != 0)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: changePercent > 0
                        ? context.customColors.successBg
                        : context.customColors.dangerBg,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    '${changePercent > 0 ? '+' : ''}${changePercent.toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: changePercent > 0
                          ? context.customColors.success
                          : context.customColors.danger,
                    ),
                  ),
                ),
            ],
          ),
          hGap8,
          Text(
            context.tr.average_rating,
            style: TextStyle(
              fontSize: 12.sp,
              color: context.customColors.textSecondary,
            ),
          ),
          hGap4,
          Row(
            children: [
              Text(
                data.averageRating.toStringAsFixed(2),
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              wGap8,
              _buildStarRow(data.averageRating),
            ],
          ),
          if (data.ratingCount > 0) ...[
            hGap4,
            Text(
              context.tr.ratings_count(data.ratingCount),
              style: TextStyle(
                fontSize: 11.sp,
                color: context.customColors.textMuted,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStarRow(double rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final threshold = i + 1;
        IconData icon;
        if (rating >= threshold) {
          icon = Icons.star;
        } else if (rating >= threshold - 0.5) {
          icon = Icons.star_half;
        } else {
          icon = Icons.star_border;
        }
        return Icon(icon, size: 14, color: Colors.amber);
      }),
    );
  }

  Widget _buildEmptyFeedbackNote() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.h),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Center(
        child: Text(
          context.tr.no_reviews_yet,
          style: TextStyle(
            fontSize: 13.sp,
            color: context.customColors.textMuted,
          ),
        ),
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

  Widget _skeletonStatCard() {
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
          const Bone.text(width: 60, fontSize: 24),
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

  Widget _buildFeedbackCard(PatientFeedback fb) {
    final timeAgoStr = fb.createdAt != null
        ? fb.createdAt!.stringFormat(DateFormatType.timeAgo)
        : '';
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
          if (fb.comment.isNotEmpty) ...[
            hGap4,
            Text(
              '"${fb.comment}"',
              style: TextStyle(
                fontSize: 12.sp,
                color: context.customColors.textSecondary,
                height: 1.4,
              ),
            ),
          ],
          if (timeAgoStr.isNotEmpty) ...[
            hGap6,
            Text(
              timeAgoStr.toUpperCase(),
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textMuted,
              ),
            ),
          ],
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
          Text(
            context.tr.service_performance_trend,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          hGap16,
          SizedBox(
            height: 120.h,
            child: BarChart(
              BarChartData(
                // Ratings are out of 5, not a 0-1 fraction.
                maxY: 5,
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(),
                  rightTitles: const AxisTitles(),
                  topTitles: const AxisTitles(),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final i = value.toInt();
                        if (i < 0 || i >= trend.length) {
                          return const SizedBox.shrink();
                        }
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
                      showingTooltipIndicators: [0],
                    ),
                ],
                barTouchData: BarTouchData(
                  enabled: false,
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => Colors.transparent,
                    tooltipPadding: EdgeInsets.zero,
                    tooltipMargin: 4,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) =>
                        BarTooltipItem(
                          rod.toY.toStringAsFixed(1),
                          TextStyle(
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w800,
                            color: groupIndex == trend.length - 1
                                ? context.customColors.brandPrimary
                                : context.customColors.textMuted,
                          ),
                        ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
