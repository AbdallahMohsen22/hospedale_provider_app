enum QualityTier { excellent, great, good, standard }

double _asDouble(dynamic v) => (v as num?)?.toDouble() ?? 0;
int _asInt(dynamic v) => (v as num?)?.toInt() ?? 0;
String _asString(dynamic v) => v?.toString() ?? '';

class PatientFeedback {
  const PatientFeedback({
    required this.name,
    required this.rating,
    required this.comment,
    this.createdAt,
  });

  factory PatientFeedback.fromJson(Map<String, dynamic> json) =>
      PatientFeedback(
        name: _asString(json['name'] ?? json['patient_name'] ?? 'Anonymous'),
        rating: _asInt(json['rating']),
        comment: _asString(json['comment']),
        createdAt: DateTime.tryParse(
          (json['created_at'] ?? '').toString(),
        ),
      );
  final String name;
  final int rating;
  final String comment;
  final DateTime? createdAt;
}

class MonthlyTrendPoint {
  const MonthlyTrendPoint({required this.label, required this.value});

  final String label;
  final double value;
}

class QualityScoreData {
  const QualityScoreData({
    required this.averageRating,
    required this.ratingCount,
    required this.feedback,
    required this.trend,
  });

  /// `GET doctor/quality-score` only returns `quality_score` +
  /// `rating_count` - there is no `acceptance_rate`/`completion_rate`/
  /// `late_visits`/`weekly_goals` backing data on this backend, so those
  /// sections were dropped from the screen rather than showing fabricated
  /// zeros.
  factory QualityScoreData.fromJson(
    Map<String, dynamic> json, {
    List<PatientFeedback>? reviewsOverride,
    List<MonthlyTrendPoint>? trendOverride,
  }) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return QualityScoreData(
      averageRating: _asDouble(data['quality_score']),
      ratingCount: _asInt(data['rating_count']),
      feedback: reviewsOverride ?? const [],
      trend: trendOverride ?? const [],
    );
  }
  final double averageRating;
  final int ratingCount;
  final List<PatientFeedback> feedback;
  final List<MonthlyTrendPoint> trend;

  /// A tier derived from the real rating - not a separate backend field.
  QualityTier get tier {
    if (averageRating >= 4.8) return QualityTier.excellent;
    if (averageRating >= 4.5) return QualityTier.great;
    if (averageRating >= 4.0) return QualityTier.good;
    return QualityTier.standard;
  }

  /// Percentage change between the two most recent trend points, if there
  /// are enough points to compare - derived from real performance-trend
  /// data, not a separate backend field.
  double? get ratingChangePercent {
    if (trend.length < 2) return null;
    final previous = trend[trend.length - 2].value;
    final latest = trend.last.value;
    if (previous == 0) return null;
    return ((latest - previous) / previous) * 100;
  }
}
