String? _asString(dynamic v) => v?.toString();
double? _asDouble(dynamic v) => (v as num?)?.toDouble();
int _asInt(dynamic v, [int fallback = 0]) => (v as num?)?.toInt() ?? fallback;

/// Picks the response's `_ar`/`_he` variant for the given app language,
/// falling back to `_en` and then the bare (backend-default) field.
String? _localizeText(
  String languageCode, {
  required String? ar,
  required String? he,
  required String? en,
  required String? fallback,
}) {
  if (languageCode == 'ar' && (ar?.isNotEmpty ?? false)) return ar;
  if (languageCode == 'he' && (he?.isNotEmpty ?? false)) return he;
  if (en?.isNotEmpty ?? false) return en;
  return fallback;
}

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
  const AiInsightItem({
    required this.title,
    required this.content,
    this.id,
    this.titleEn,
    this.titleAr,
    this.titleHe,
    this.contentEn,
    this.contentAr,
    this.contentHe,
  });

  factory AiInsightItem.fromJson(Map<String, dynamic> json) => AiInsightItem(
    id: _asInt(json['id']),
    title: (json['title'] ?? '').toString(),
    titleEn: _asString(json['title_en']),
    titleAr: _asString(json['title_ar']),
    titleHe: _asString(json['title_he']),
    content: (json['content'] ?? '').toString(),
    contentEn: _asString(json['content_en']),
    contentAr: _asString(json['content_ar']),
    contentHe: _asString(json['content_he']),
  );

  final int? id;
  final String title;
  final String? titleEn;
  final String? titleAr;
  final String? titleHe;
  final String content;
  final String? contentEn;
  final String? contentAr;
  final String? contentHe;

  String localizedTitle(String languageCode) =>
      _localizeText(
        languageCode,
        ar: titleAr,
        he: titleHe,
        en: titleEn,
        fallback: title,
      ) ??
      title;

  String localizedContent(String languageCode) =>
      _localizeText(
        languageCode,
        ar: contentAr,
        he: contentHe,
        en: contentEn,
        fallback: content,
      ) ??
      content;
}

class WellnessData {
  const WellnessData({
    this.shiftHours,
    this.score,
    this.title,
    this.titleEn,
    this.titleAr,
    this.titleHe,
    this.restRecommendation,
    this.restRecommendationEn,
    this.restRecommendationAr,
    this.restRecommendationHe,
    this.description,
    this.descriptionEn,
    this.descriptionAr,
    this.descriptionHe,
    this.todayVisits,
    this.breaksCount,
  });

  factory WellnessData.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return WellnessData(
      shiftHours: _asDouble(data['shift_hours']),
      score: _asDouble(data['score']),
      title: _asString(data['title']),
      titleEn: _asString(data['title_en']),
      titleAr: _asString(data['title_ar']),
      titleHe: _asString(data['title_he']),
      restRecommendation: _asString(data['rest_recommendation']),
      restRecommendationEn: _asString(data['rest_recommendation_en']),
      restRecommendationAr: _asString(data['rest_recommendation_ar']),
      restRecommendationHe: _asString(data['rest_recommendation_he']),
      description: _asString(data['description']),
      descriptionEn: _asString(data['description_en']),
      descriptionAr: _asString(data['description_ar']),
      descriptionHe: _asString(data['description_he']),
      todayVisits: _asInt(data['today_visits']),
      breaksCount: _asInt(data['breaks_count']),
    );
  }

  final double? shiftHours;
  final double? score;
  final String? title;
  final String? titleEn;
  final String? titleAr;
  final String? titleHe;
  final String? restRecommendation;
  final String? restRecommendationEn;
  final String? restRecommendationAr;
  final String? restRecommendationHe;
  final String? description;
  final String? descriptionEn;
  final String? descriptionAr;
  final String? descriptionHe;
  final int? todayVisits;
  final int? breaksCount;

  String? localizedTitle(String languageCode) => _localizeText(
    languageCode,
    ar: titleAr,
    he: titleHe,
    en: titleEn,
    fallback: title,
  );

  String? localizedRestRecommendation(String languageCode) => _localizeText(
    languageCode,
    ar: restRecommendationAr,
    he: restRecommendationHe,
    en: restRecommendationEn,
    fallback: restRecommendation,
  );

  String? localizedDescription(String languageCode) => _localizeText(
    languageCode,
    ar: descriptionAr,
    he: descriptionHe,
    en: descriptionEn,
    fallback: description,
  );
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
