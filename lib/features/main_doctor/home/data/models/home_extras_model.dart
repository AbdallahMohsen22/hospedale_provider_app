String? _asString(dynamic v) => v?.toString();
double? _asDouble(dynamic v) => (v as num?)?.toDouble();
int _asInt(dynamic v, [int fallback = 0]) => (v as num?)?.toInt() ?? fallback;

class ActiveCaseData {
  const ActiveCaseData({
    required this.caseId,
    required this.patientName,
    this.status,
    this.workflowStage,
    this.priority,
    this.serviceName,
    this.scheduledAt,
    this.checkinAt,
  });

  factory ActiveCaseData.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    final patient = data['patient'] as Map<String, dynamic>?;
    final service = data['service'] as Map<String, dynamic>?;
    return ActiveCaseData(
      caseId: _asInt(data['id']),
      patientName: (patient?['full_name'] ?? '').toString(),
      status: _asString(data['status']),
      workflowStage: _asString(data['workflow_stage']),
      priority: _asString(data['priority']),
      serviceName: _asString(service?['name']),
      scheduledAt: DateTime.tryParse(data['scheduled_at']?.toString() ?? ''),
      checkinAt: DateTime.tryParse(data['checkin_at']?.toString() ?? ''),
    );
  }

  final int caseId;
  final String patientName;
  final String? status;
  final String? workflowStage;
  final String? priority;
  final String? serviceName;
  final DateTime? scheduledAt;
  final DateTime? checkinAt;
}

class AiInsightItem {
  const AiInsightItem({required this.title, required this.content});

  factory AiInsightItem.fromJson(Map<String, dynamic> json) => AiInsightItem(
    title: (json['title'] ?? '').toString(),
    content: (json['content'] ?? '').toString(),
  );

  final String title;
  final String content;
}

class WellnessData {
  const WellnessData({this.shiftHours, this.restRecommendation});

  factory WellnessData.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return WellnessData(
      shiftHours: _asDouble(data['shift_hours']),
      restRecommendation: _asString(data['rest_recommendation']),
    );
  }

  final double? shiftHours;
  final String? restRecommendation;
}

class RewardsData {
  const RewardsData({required this.points, this.tier});

  factory RewardsData.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return RewardsData(
      points: _asInt(data['points']),
      tier: _asString(data['tier']),
    );
  }

  final int points;
  final String? tier;
}
