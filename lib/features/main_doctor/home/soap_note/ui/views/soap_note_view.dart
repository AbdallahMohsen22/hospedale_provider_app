import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/data/models/soap_note_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/logic/soap_note_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/logic/soap_note_state.dart';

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
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.patientName,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: TextButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Icons.save_outlined,
                size: 16,
                color: Color(0xFF13354E),
              ),
              label: Text(
                context.tr.finalize_encounter,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF13354E),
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
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF13354E)),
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
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.auto_awesome,
                            size: 12,
                            color: Color(0xFF15803D),
                          ),
                          wGap4,
                          Text(
                            context.tr.ai_assistant_active,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF15803D),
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
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      context.tr.scribing_live,
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2563EB),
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
                          color: const Color(0xFF94A3B8),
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
                                          ? const Color(0xFF13354E)
                                          : const Color(0xFFB9C7D4),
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
                          color: const Color(0xFF64748B),
                        ),
                      ),
                      hGap16,
                      Text(
                        context.tr.ai_critical_flags,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF94A3B8),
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
                                    ? const Color(0xFFD97706)
                                    : const Color(0xFF16A34A),
                              ),
                              wGap8,
                              Expanded(
                                child: Text(
                                  f.text,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: const Color(0xFF13354E),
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

  Widget _buildCard({
    required String title,
    Widget? trailing,
    required Widget child,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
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
                  const Icon(
                    Icons.description_outlined,
                    size: 18,
                    color: Color(0xFF13354E),
                  ),
                  wGap8,
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF13354E),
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
              color: const Color(0xFF2563EB),
              letterSpacing: 0.5,
            ),
          ),
          hGap4,
          Text(
            text,
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF13354E),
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
        color: const Color(0xFF13354E),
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
                  color: const Color(0xFF4ADE80),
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
              color: const Color(0xFF4ADE80),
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
