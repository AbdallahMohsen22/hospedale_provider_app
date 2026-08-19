import 'package:hospedale_provider_app/core/utils/json_extract.dart';

double _asDouble(dynamic v) => (v as num?)?.toDouble() ?? 0;
int _asInt(dynamic v) => (v as num?)?.toInt() ?? 0;
String _asString(dynamic v) => v?.toString() ?? '';

class WeeklyGoal {
  const WeeklyGoal({
    required this.label,
    required this.current,
    required this.target,
    required this.note,
  });

  factory WeeklyGoal.fromJson(Map<String, dynamic> json) => WeeklyGoal(
    label: _asString(json['label'] ?? json['name']),
    current: _asInt(json['current']),
    target: _asInt(json['target']),
    note: _asString(json['note']),
  );
  final String label;
  final int current;
  final int target;
  final String note;

  double get progress => target == 0 ? 0 : (current / target).clamp(0, 1);
}

class PatientFeedback {
  const PatientFeedback({
    required this.name,
    required this.rating,
    required this.comment,
    required this.timeAgo,
  });

  factory PatientFeedback.fromJson(Map<String, dynamic> json) =>
      PatientFeedback(
        name: _asString(json['name'] ?? json['patient_name'] ?? 'Anonymous'),
        rating: _asInt(json['rating']),
        comment: _asString(json['comment']),
        timeAgo: _asString(json['time_ago'] ?? json['created_at']),
      );
  final String name;
  final int rating;
  final String comment;
  final String timeAgo;
}

class MonthlyTrendPoint {
  const MonthlyTrendPoint({required this.label, required this.value});

  factory MonthlyTrendPoint.fromJson(Map<String, dynamic> json) =>
      MonthlyTrendPoint(
        label: _asString(json['label'] ?? json['month']),
        value: _asDouble(json['value'] ?? json['score']),
      );
  final String label;
  final double value;
}

class QualityScoreData {
  const QualityScoreData({
    required this.statusLabel,
    required this.averageRating,
    required this.ratingChangePercent,
    required this.acceptanceRate,
    required this.completionRate,
    required this.lateVisits30d,
    required this.lateVisitsPrevious,
    required this.weeklyGoals,
    required this.feedback,
    required this.trend,
  });

  factory QualityScoreData.fromJson(
    Map<String, dynamic> json, {
    List<PatientFeedback>? reviewsOverride,
    List<MonthlyTrendPoint>? trendOverride,
  }) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return QualityScoreData(
      statusLabel: _asString(
        data['status_label'] ?? data['status'] ?? 'Provider',
      ),
      averageRating: _asDouble(data['average_rating']),
      ratingChangePercent: _asDouble(data['rating_change_percent']),
      acceptanceRate: _asDouble(data['acceptance_rate']),
      completionRate: _asDouble(data['completion_rate']),
      lateVisits30d: _asInt(data['late_visits_30d'] ?? data['late_visits']),
      lateVisitsPrevious: _asInt(data['late_visits_previous']),
      weeklyGoals:
          extractJsonList(
            data,
            keys: const ['weekly_goals'],
          )?.map(WeeklyGoal.fromJson).toList() ??
          const [],
      feedback:
          reviewsOverride ??
          extractJsonList(
            data,
            keys: const ['feedback'],
          )?.map(PatientFeedback.fromJson).toList() ??
          const [],
      trend:
          trendOverride ??
          extractJsonList(
            data,
            keys: const ['trend'],
          )?.map(MonthlyTrendPoint.fromJson).toList() ??
          const [],
    );
  }
  final String statusLabel;
  final double averageRating;
  final double ratingChangePercent;
  final double acceptanceRate;
  final double completionRate;
  final int lateVisits30d;
  final int lateVisitsPrevious;
  final List<WeeklyGoal> weeklyGoals;
  final List<PatientFeedback> feedback;
  final List<MonthlyTrendPoint> trend;
}
