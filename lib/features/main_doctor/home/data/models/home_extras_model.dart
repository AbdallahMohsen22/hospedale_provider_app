String? _asString(dynamic v) => v?.toString();
double _asDouble(dynamic v, [double fallback = 0]) =>
    (v as num?)?.toDouble() ?? fallback;
int _asInt(dynamic v, [int fallback = 0]) => (v as num?)?.toInt() ?? fallback;

class ActiveCaseData {
  const ActiveCaseData({
    required this.patientName,
    this.caseId,
    this.visitType,
    this.dateLabel,
    this.wellnessPercent,
  });

  factory ActiveCaseData.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return ActiveCaseData(
      patientName: (data['patient_name'] ?? '').toString(),
      caseId: _asString(data['case_id']),
      visitType: _asString(data['visit_type']),
      dateLabel: _asString(data['date']),
      wellnessPercent: data['wellness_percent'] != null
          ? _asInt(data['wellness_percent'])
          : null,
    );
  }
  final String patientName;
  final String? caseId;
  final String? visitType;
  final String? dateLabel;
  final int? wellnessPercent;
}

class AiInsightData {
  const AiInsightData({
    required this.score,
    this.scoreMax = 100,
    this.rangeLow,
    this.rangeHigh,
    this.currentValue,
    this.testLabel,
    this.testCategory,
  });

  factory AiInsightData.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return AiInsightData(
      score: _asInt(data['score']),
      scoreMax: data['score_max'] != null ? _asInt(data['score_max']) : 100,
      rangeLow: data['range_low'] != null ? _asDouble(data['range_low']) : null,
      rangeHigh: data['range_high'] != null
          ? _asDouble(data['range_high'])
          : null,
      currentValue: data['current_value'] != null
          ? _asDouble(data['current_value'])
          : null,
      testLabel: _asString(data['test_label']),
      testCategory: _asString(data['test_category']),
    );
  }
  final int score;
  final int scoreMax;
  final double? rangeLow;
  final double? rangeHigh;
  final double? currentValue;
  final String? testLabel;
  final String? testCategory;
}

class WellnessData {
  const WellnessData({required this.articleTitle, this.timeLabel});

  factory WellnessData.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return WellnessData(
      articleTitle: (data['article_title'] ?? data['title'] ?? '').toString(),
      timeLabel: _asString(data['time_label']),
    );
  }
  final String articleTitle;
  final String? timeLabel;
}

class RewardsData {
  const RewardsData({required this.points});

  factory RewardsData.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return RewardsData(points: _asInt(data['points']));
  }
  final int points;
}
