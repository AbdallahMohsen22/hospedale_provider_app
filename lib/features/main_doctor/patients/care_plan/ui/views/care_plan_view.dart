import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/data/models/care_plan_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/logic/care_plan_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/logic/care_plan_state.dart';

class CarePlanView extends StatefulWidget {
  const CarePlanView({required this.patientId, super.key});
  final int patientId;

  @override
  State<CarePlanView> createState() => _CarePlanViewState();
}

class _CarePlanViewState extends State<CarePlanView> {
  @override
  void initState() {
    super.initState();
    context.read<CarePlanCubit>().getCarePlan(widget.patientId);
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
          context.tr.active_care_plan,
          style: TextStyle(fontSize: 14.sp, color: const Color(0xFF64748B)),
        ),
      ),
      body: BlocBuilder<CarePlanCubit, CarePlanState>(
        builder: (context, state) {
          final data = state.data;
          if (state.isLoading && data == null) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF13354E)));
          }
          if (data == null) return const SizedBox.shrink();
          return ResponsiveScaffoldBody(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                Text(
                  data.planName,
                  style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E)),
                ),
                hGap12,
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.print_outlined, size: 16),
                      label: Text(context.tr.print_plan),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF13354E),
                        side: const BorderSide(color: Color(0xFFE2E8F0)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                      ),
                    ),
                    wGap12,
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.add, size: 16),
                      label: Text(context.tr.add_new_goal),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF13354E),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                      ),
                    ),
                  ],
                ),
                hGap20,
                ...data.goals.asMap().entries.map(
                      (entry) => _buildGoalCard(context, entry.value, entry.key),
                    ),
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFF13354E),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.notes, color: Colors.white70, size: 16),
                              wGap8,
                              Text(
                                context.tr.clinical_notes,
                                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w700, color: Colors.white),
                              ),
                            ],
                          ),
                          Text(
                            context.tr.edit,
                            style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700, color: Colors.white70),
                          ),
                        ],
                      ),
                      hGap8,
                      Text(
                        data.clinicalNote,
                        style: TextStyle(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.85), fontStyle: FontStyle.italic, height: 1.4),
                      ),
                      hGap8,
                      Text(
                        data.clinicalNoteAuthor.toUpperCase(),
                        style: TextStyle(fontSize: 9.sp, color: Colors.white.withValues(alpha: 0.5), letterSpacing: 0.5),
                      ),
                      hGap12,
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add_comment_outlined, size: 16),
                        label: Text(context.tr.add_note),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: 0.15),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          minimumSize: Size(double.infinity, 40.h),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                        ),
                      ),
                    ],
                  ),
                ),
                hGap16,
                _buildAdherenceCard(context, data),
                hGap16,
                Container(
                  padding: EdgeInsets.all(14.r),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: const Color(0xFFF1F5F9)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(10.r)),
                        child: Column(
                          children: [
                            Text(data.nextFollowUpDate.split(' ').first, style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w800, color: const Color(0xFF64748B))),
                          ],
                        ),
                      ),
                      wGap12,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(context.tr.next_follow_up, style: TextStyle(fontSize: 10.sp, color: const Color(0xFF94A3B8))),
                            Text(data.nextFollowUpLabel, style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward, color: Color(0xFF13354E)),
                    ],
                  ),
                ),
                hGap40,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGoalCard(BuildContext context, CarePlanGoal goal, int goalIndex) {
    final color = Color(goal.color);
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
                child: Icon(
                  goal.icon == 'run' ? Icons.directions_run : Icons.monitor_heart_outlined,
                  color: color,
                  size: 20,
                ),
              ),
              wGap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(goal.title, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
                    Text(goal.subtitle, style: TextStyle(fontSize: 11.sp, color: const Color(0xFF94A3B8))),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${goal.progressPercent}%', style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w800, color: color)),
                  Text(context.tr.progress_label, style: TextStyle(fontSize: 9.sp, color: const Color(0xFF94A3B8))),
                ],
              ),
            ],
          ),
          hGap10,
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: LinearProgressIndicator(
              value: goal.progressPercent / 100,
              minHeight: 6.h,
              backgroundColor: const Color(0xFFE2E8F0),
              color: color,
            ),
          ),
          hGap12,
          Text(
            context.tr.specific_tasks_caps,
            style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w800, color: const Color(0xFF94A3B8), letterSpacing: 0.5),
          ),
          hGap8,
          for (var i = 0; i < goal.tasks.length; i++) _buildTaskRow(context, goal.tasks[i], goalIndex, i),
        ],
      ),
    );
  }

  Widget _buildTaskRow(BuildContext context, CarePlanTask task, int goalIndex, int taskIndex) {
    final statusColor = task.status == 'completed'
        ? const Color(0xFF16A34A)
        : task.status == 'active'
            ? const Color(0xFF2563EB)
            : const Color(0xFFD97706);
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.read<CarePlanCubit>().toggleTask(goalIndex, taskIndex),
            child: Icon(
              task.completed ? Icons.check_box : Icons.check_box_outline_blank,
              color: task.completed ? const Color(0xFF16A34A) : const Color(0xFFCBD5E1),
            ),
          ),
          wGap10,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF13354E),
                    decoration: task.completed ? TextDecoration.lineThrough : null,
                  ),
                ),
                Text(task.subtitle, style: TextStyle(fontSize: 10.sp, color: const Color(0xFF94A3B8))),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
            decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20.r)),
            child: Text(
              task.status.replaceAll('_', ' ').toUpperCase(),
              style: TextStyle(fontSize: 8.sp, fontWeight: FontWeight.w800, color: statusColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdherenceCard(BuildContext context, CarePlanData data) {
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
            children: [
              const Icon(Icons.trending_up, color: Color(0xFF13354E), size: 18),
              wGap8,
              Text(
                context.tr.task_adherence,
                style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E)),
              ),
            ],
          ),
          hGap16,
          SizedBox(
            height: 110.h,
            child: BarChart(
              BarChartData(
                maxY: 1.1,
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: const FlTitlesData(show: false),
                barGroups: [
                  for (var i = 0; i < data.adherence.length; i++)
                    BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: data.adherence[i].value,
                          width: 20.w,
                          borderRadius: BorderRadius.circular(6.r),
                          color: const Color(0xFF60A5FA),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
          hGap8,
          Center(
            child: Text(
              '${context.tr.weekly_engagement}: ${data.weeklyEngagementPercent}%',
              style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700, color: const Color(0xFF64748B)),
            ),
          ),
        ],
      ),
    );
  }
}
