import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/data/models/soap_note_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/logic/soap_note_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/logic/soap_note_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SoapNoteView extends StatefulWidget {
  const SoapNoteView({
    required this.visitId,
    required this.patientName,
    super.key,
  });
  final int visitId;
  final String patientName;

  @override
  State<SoapNoteView> createState() => _SoapNoteViewState();
}

class _SoapNoteViewState extends State<SoapNoteView> {
  @override
  void initState() {
    super.initState();
    context.read<SoapNoteCubit>().getDraft(widget.visitId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: context.customColors.textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.patientName,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: TextButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: Icon(
                Icons.save_outlined,
                size: 16,
                color: context.customColors.textPrimary,
              ),
              label: Text(
                context.tr.finalize_encounter,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.textPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<SoapNoteCubit, SoapNoteState>(
        builder: (context, state) {
          final draft = state.draft;
          if (state.isLoading && draft == null) {
            return ResponsiveScaffoldBody(
              child: ListView(
                padding: EdgeInsets.all(16.r),
                children: [_buildLoadingSkeleton(context)],
              ),
            );
          }
          if (draft == null) return const SizedBox.shrink();
          return ResponsiveScaffoldBody(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: context.customColors.successBg,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.auto_awesome,
                            size: 12,
                            color: context.customColors.success,
                          ),
                          wGap4,
                          Text(
                            context.tr.ai_assistant_active,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: context.customColors.success,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                hGap16,
                _buildCard(
                  title: context.tr.soap_note_draft,
                  trailing: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: context.customColors.accentBlueBg,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      context.tr.scribing_live,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.accentBlue,
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      _soapSection(
                        context.tr.subjective_caps,
                        draft.subjective,
                      ),
                      _soapSection(context.tr.objective_caps, draft.objective),
                      _soapSection(
                        context.tr.assessment_caps,
                        draft.assessment,
                      ),
                      _soapSection(
                        context.tr.plan_caps,
                        draft.plan,
                        isLast: true,
                      ),
                    ],
                  ),
                ),
                hGap16,
                _buildCard(
                  title: context.tr.clinical_insights_history,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.tr.vitals_trend_caps,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.textMuted,
                        ),
                      ),
                      hGap8,
                      SizedBox(
                        height: 70.h,
                        child: BarChart(
                          BarChartData(
                            maxY: 1.1,
                            gridData: const FlGridData(show: false),
                            borderData: FlBorderData(show: false),
                            titlesData: const FlTitlesData(show: false),
                            barGroups: [
                              for (var i = 0; i < draft.vitalsTrend.length; i++)
                                BarChartGroupData(
                                  x: i,
                                  barRods: [
                                    BarChartRodData(
                                      toY: draft.vitalsTrend[i],
                                      width: 18.w,
                                      borderRadius: BorderRadius.circular(4.r),
                                      color: i == draft.vitalsTrend.length - 1
                                          ? context.customColors.brandPrimary
                                          : context.customColors.hintDisabled,
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                      hGap8,
                      Text(
                        draft.trendSummary,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.customColors.textSecondary,
                        ),
                      ),
                      hGap16,
                      Text(
                        context.tr.ai_critical_flags,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.textMuted,
                        ),
                      ),
                      hGap8,
                      ...draft.criticalFlags.map(
                        (f) => Padding(
                          padding: EdgeInsets.only(bottom: 6.h),
                          child: Row(
                            children: [
                              Icon(
                                f.isWarning
                                    ? Icons.warning_amber_rounded
                                    : Icons.check_circle,
                                size: 16,
                                color: f.isWarning
                                    ? context.customColors.warning
                                    : context.customColors.success,
                              ),
                              wGap8,
                              Expanded(
                                child: Text(
                                  f.text,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: context.customColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (draft.ddxSuggestions.isNotEmpty) ...[
                  hGap16,
                  _buildDdxCard(draft.ddxSuggestions),
                ],
                hGap40,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoadingSkeleton(BuildContext context) {
    Widget cardShell({required Widget child}) => Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: child,
    );

    return AppSkeletonizer(
      enabled: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Bone.text(width: 140),
          hGap16,
          // SOAP draft card skeleton
          cardShell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Bone.circle(size: 18.r),
                        wGap8,
                        const Bone.text(width: 110),
                      ],
                    ),
                    const Bone.text(width: 70),
                  ],
                ),
                hGap12,
                for (var i = 0; i < 4; i++) ...[
                  const Bone.text(width: 90),
                  hGap4,
                  const Bone.text(words: 6),
                  if (i != 3) hGap15,
                ],
              ],
            ),
          ),
          hGap16,
          // Clinical insights card skeleton
          cardShell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Bone.circle(size: 18.r),
                    wGap8,
                    const Bone.text(width: 150),
                  ],
                ),
                hGap12,
                const Bone.text(width: 100),
                hGap8,
                Bone(
                  width: double.infinity,
                  height: 70.h,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                hGap8,
                const Bone.text(words: 5),
                hGap16,
                const Bone.text(width: 100),
                hGap8,
                const Bone.text(words: 4),
                hGap6,
                const Bone.text(words: 3),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required String title,
    Widget? trailing,
    required Widget child,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.description_outlined,
                    size: 18,
                    color: context.customColors.textPrimary,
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
              if (trailing != null) trailing,
            ],
          ),
          hGap12,
          child,
        ],
      ),
    );
  }

  Widget _soapSection(String label, String text, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.accentBlue,
              letterSpacing: 0.5,
            ),
          ),
          hGap4,
          Text(
            text,
            style: TextStyle(
              fontSize: 12.sp,
              color: context.customColors.textPrimary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDdxCard(List<DdxSuggestion> suggestions) {
    final ranked = [...suggestions]
      ..sort((a, b) => b.confidencePercent.compareTo(a.confidencePercent));
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.brandPrimary,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_outline, color: Colors.white),
              wGap8,
              Text(
                context.tr.ddx_suggestions,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          hGap12,
          for (var i = 0; i < ranked.length; i++)
            _buildDdxRow(ranked[i], rank: i + 1),
        ],
      ),
    );
  }

  Widget _buildDdxRow(DdxSuggestion d, {required int rank}) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 20.w,
                      height: 20.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$rank',
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    wGap8,
                    Expanded(
                      child: Text(
                        d.condition,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${d.confidencePercent}%',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.success,
                ),
              ),
            ],
          ),
          hGap6,
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: LinearProgressIndicator(
              value: d.confidencePercent / 100,
              minHeight: 5.h,
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              color: context.customColors.success,
            ),
          ),
          if (d.reasoning.isNotEmpty) ...[
            hGap6,
            Text(
              '${context.tr.reasoning_label}: ${d.reasoning}',
              style: TextStyle(
                fontSize: 10.sp,
                color: Colors.white.withValues(alpha: 0.6),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
