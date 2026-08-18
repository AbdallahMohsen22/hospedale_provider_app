class CarePlanTask {
  CarePlanTask({
    required this.title,
    required this.subtitle,
    required this.status,
    this.completed = false,
  });

  factory CarePlanTask.fromJson(Map<String, dynamic> json) => CarePlanTask(
    title: (json['title'] ?? '').toString(),
    subtitle: (json['subtitle'] ?? '').toString(),
    status: (json['status'] ?? 'in_progress').toString(),
    completed: (json['completed'] as bool?) ?? false,
  );
  final String title;
  final String subtitle;

  /// 'in_progress' | 'completed' | 'active'
  String status;
  bool completed;
}

class CarePlanGoal {
  const CarePlanGoal({
    required this.icon,
    required this.title,
    required this.progressPercent,
    required this.subtitle,
    required this.tasks,
    required this.color,
  });

  /// The Postman collection's `emr/patients/{id}/care-plans` example only
  /// documents `title`/`goal` fields; the richer per-goal progress/tasks
  /// shown here are read defensively and default to empty when absent -
  /// see the backend integration report for the shape gap.
  factory CarePlanGoal.fromJson(Map<String, dynamic> json) => CarePlanGoal(
    icon: (json['icon'] ?? 'bp').toString(),
    title: (json['title'] ?? json['goal'] ?? '').toString(),
    progressPercent: (json['progress_percent'] as num?)?.toInt() ?? 0,
    subtitle: (json['subtitle'] ?? json['target_date'] ?? '').toString(),
    tasks:
        (json['tasks'] as List?)
            ?.map((e) => CarePlanTask.fromJson(e as Map<String, dynamic>))
            .toList() ??
        const [],
    color: (json['color'] as int?) ?? 0xFF2563EB,
  );
  final String icon;
  final String title;
  final int progressPercent;
  final String subtitle;
  final List<CarePlanTask> tasks;
  final int color;
}

class AdherencePoint {
  const AdherencePoint({required this.label, required this.value});

  factory AdherencePoint.fromJson(Map<String, dynamic> json) =>
      AdherencePoint(
        label: (json['label'] ?? '').toString(),
        value: (json['value'] as num?)?.toDouble() ?? 0,
      );
  final String label;
  final double value;
}

class CarePlanData {
  const CarePlanData({
    required this.planName,
    required this.goals,
    required this.clinicalNote,
    required this.clinicalNoteAuthor,
    required this.adherence,
    required this.weeklyEngagementPercent,
    required this.nextFollowUpDate,
    required this.nextFollowUpLabel,
  });

  factory CarePlanData.fromJson(Map<String, dynamic> json) {
    final list = (json['data'] ?? json['care_plans']) as List?;
    final first = (list != null && list.isNotEmpty)
        ? list.first as Map<String, dynamic>
        : <String, dynamic>{};
    return CarePlanData(
      planName: (first['title'] ?? first['goal'] ?? 'Care Plan').toString(),
      goals: list
              ?.map((e) => CarePlanGoal.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      clinicalNote: (first['clinical_note'] ?? '').toString(),
      clinicalNoteAuthor: (first['clinical_note_author'] ?? '').toString(),
      adherence:
          (first['adherence'] as List?)
              ?.map((e) => AdherencePoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      weeklyEngagementPercent:
          (first['weekly_engagement_percent'] as num?)?.toInt() ?? 0,
      nextFollowUpDate: (first['next_follow_up_date'] ?? '').toString(),
      nextFollowUpLabel: (first['next_follow_up_label'] ?? '').toString(),
    );
  }
  final String planName;
  final List<CarePlanGoal> goals;
  final String clinicalNote;
  final String clinicalNoteAuthor;
  final List<AdherencePoint> adherence;
  final int weeklyEngagementPercent;
  final String nextFollowUpDate;
  final String nextFollowUpLabel;
}
