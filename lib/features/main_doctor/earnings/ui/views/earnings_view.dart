import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/data/models/earnings_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/logic/earnings_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/logic/earnings_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/ui/views/request_payout_view.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EarningsView extends StatefulWidget {
  const EarningsView({super.key});

  @override
  State<EarningsView> createState() => _EarningsViewState();
}

class _EarningsViewState extends State<EarningsView> {
  bool _showRecentPayouts = true;

  @override
  void initState() {
    super.initState();
    context.read<EarningsCubit>().getEarningsSummary();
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
          context.tr.earnings_title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<EarningsCubit, EarningsState>(
        builder: (context, state) {
          if (state.isLoading && state.summary == null) {
            return _buildEarningsSkeleton(context);
          }
          final summary = state.summary;
          if (summary == null) return const SizedBox.shrink();
          return ResponsiveScaffoldBody(
            child: RefreshIndicator(
              color: context.customColors.brandPrimary,
              onRefresh: () =>
                  context.read<EarningsCubit>().getEarningsSummary(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(16.r),
                children: [
                  _buildBalanceCard(summary),
                  hGap16,
                  _buildWeeklyPerformanceCard(summary.weeklyPerformance),
                  hGap16,
                  _buildTabs(),
                  hGap12,
                  if (_showRecentPayouts)
                    if (summary.recentPayouts.isEmpty)
                      _buildEmptyListNote(context.tr.no_recent_payouts)
                    else
                      ...summary.recentPayouts.map(
                        (p) => _buildPayoutItem(p, summary.currency),
                      )
                  else if (summary.recentVisits.isEmpty)
                    _buildEmptyListNote(context.tr.no_recent_visits)
                  else
                    ...summary.recentVisits.map(
                      (v) => _buildVisitItem(v, summary.currency),
                    ),
                  hGap24,
                  ElevatedButton.icon(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: context.read<EarningsCubit>(),
                            child: RequestPayoutView(
                              availableBalance: summary.availableForPayout,
                              methods: summary.payoutMethods,
                            ),
                          ),
                        ),
                      );
                      if (mounted) {
                        context.read<EarningsCubit>().getEarningsSummary();
                      }
                    },
                    icon: const Icon(Icons.account_balance_wallet_outlined),
                    label: Text(context.tr.request_payout),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.customColors.brandPrimary,
                      foregroundColor: context.customColors.onBrandPrimary,
                      minimumSize: Size(double.infinity, 56.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      elevation: 0,
                    ),
                  ),
                  hGap40,
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEarningsSkeleton(BuildContext context) {
    return ResponsiveScaffoldBody(
      child: ListView(
        padding: EdgeInsets.all(16.r),
        children: [
          AppSkeletonizer(
            enabled: true,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: context.customColors.brandPrimary,
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Bone.text(width: 130),
                      Bone.circle(size: 32.r),
                    ],
                  ),
                  hGap8,
                  const Bone.text(width: 160, fontSize: 32),
                  hGap16,
                  Container(
                    height: 1,
                    color: Colors.white.withValues(alpha: 0.1),
                  ),
                  hGap16,
                  Row(
                    children: [
                      const Bone.text(width: 90),
                      wGap8,
                      const Bone.text(width: 70),
                    ],
                  ),
                ],
              ),
            ),
          ),
          hGap16,
          AppSkeletonizer(
            enabled: true,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: context.customColors.surface,
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(color: context.customColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Bone.text(width: 140),
                  hGap20,
                  Bone(
                    width: double.infinity,
                    height: 140.h,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ],
              ),
            ),
          ),
          hGap16,
          AppSkeletonCard(height: 90, margin: EdgeInsets.only(bottom: 12.h)),
          AppSkeletonCard(height: 90, margin: EdgeInsets.only(bottom: 12.h)),
          AppSkeletonCard(height: 90, margin: EdgeInsets.only(bottom: 12.h)),
          hGap12,
          AppSkeletonizer(
            enabled: true,
            child: Bone.button(width: double.infinity, height: 56.h),
          ),
          hGap40,
        ],
      ),
    );
  }

  Widget _buildBalanceCard(EarningsSummary summary) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.brandPrimary,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.available_for_payout_caps,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  color: Colors.white.withValues(alpha: 0.6),
                  letterSpacing: 0.5,
                ),
              ),
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ],
          ),
          hGap8,
          Text(
            '${summary.currency}${summary.availableForPayout.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 32.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          if (summary.pendingPayout > 0) ...[
            hGap4,
            Text(
              '${context.tr.pending_payout_label}: ${summary.currency}${summary.pendingPayout.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 11.sp,
                color: Colors.white.withValues(alpha: 0.6),
              ),
            ),
          ],
          hGap16,
          Container(height: 1, color: Colors.white.withValues(alpha: 0.1)),
          hGap16,
          Row(
            children: [
              Text(
                context.tr.total_earnings_mtd,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
              wGap8,
              Text(
                '${summary.currency}${summary.totalEarningsMtd.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              if (summary.mtdChangePercent != 0)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 3.h,
                  ),
                  decoration: BoxDecoration(
                    color: context.customColors.success.withValues(
                      alpha: 0.2,
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    '${summary.mtdChangePercent > 0 ? '+' : ''}${summary.mtdChangePercent.toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.success,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyPerformanceCard(List<DayEarning> data) {
    final maxY = data
        .map((e) => e.amount)
        .fold<double>(0, (a, b) => a > b ? a : b);
    final highlightIndex = data.indexWhere((e) => e.amount == maxY);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.weekly_performance,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          hGap20,
          // The backend only returns rolled-up totals so far, not a
          // day-by-day breakdown - show an honest placeholder instead of a
          // fabricated chart until that data exists.
          if (data.isEmpty)
            SizedBox(
              height: 140.h,
              child: Center(
                child: Text(
                  context.tr.no_daily_breakdown_yet,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              ),
            )
          else
            SizedBox(
              height: 140.h,
              child: BarChart(
                BarChartData(
                  maxY: (maxY <= 0 ? 100 : maxY) * 1.3,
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
                          if (i < 0 || i >= data.length)
                            return const SizedBox.shrink();
                          return Padding(
                            padding: EdgeInsets.only(top: 8.h),
                            child: Text(
                              data[i].label,
                              style: TextStyle(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w700,
                                color: context.customColors.textMuted,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups: [
                    for (var i = 0; i < data.length; i++)
                      BarChartGroupData(
                        x: i,
                        barRods: [
                          BarChartRodData(
                            toY: data[i].amount,
                            width: 20.w,
                            borderRadius: BorderRadius.circular(6.r),
                            color: i == highlightIndex
                                ? context.customColors.brandPrimary
                                : context.customColors.borderStrong,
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

  Widget _buildTabs() {
    return Row(
      children: [
        _tabChip(context.tr.recent_payouts, _showRecentPayouts, () {
          setState(() => _showRecentPayouts = true);
        }),
        wGap8,
        _tabChip(context.tr.visit_history, !_showRecentPayouts, () {
          setState(() => _showRecentPayouts = false);
        }),
      ],
    );
  }

  Widget _tabChip(String label, bool selected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: selected
                ? context.customColors.brandPrimary
                : context.customColors.surface,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: selected
                  ? context.customColors.brandPrimary
                  : context.customColors.borderStrong,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: selected
                    ? context.customColors.onBrandPrimary
                    : context.customColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyListNote(String message) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Center(
        child: Text(
          message,
          style: TextStyle(
            fontSize: 13.sp,
            color: context.customColors.textMuted,
          ),
        ),
      ),
    );
  }

  Widget _buildPayoutItem(RecentPayout payout, String currency) {
    final completed = payout.status == 'completed';
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: completed
                  ? context.customColors.successBg
                  : context.customColors.warningBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              completed ? Icons.check_circle : Icons.hourglass_top,
              size: 18,
              color: completed
                  ? context.customColors.success
                  : context.customColors.warning,
            ),
          ),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.payout_to_bank,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  '${payout.date} • ID ${payout.id}',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$currency${payout.amount.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              Text(
                payout.status.toUpperCase(),
                style: TextStyle(
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w800,
                  color: completed
                      ? context.customColors.success
                      : context.customColors.warning,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVisitItem(RecentVisitEarning visit, String currency) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18.r,
            backgroundColor: context.customColors.surfaceMuted,
            child: Icon(Icons.person, color: context.customColors.textMuted),
          ),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  visit.patientName,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  '#${visit.visitType} • ${visit.date}',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '+$currency${visit.amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: context.customColors.success,
            ),
          ),
        ],
      ),
    );
  }
}
