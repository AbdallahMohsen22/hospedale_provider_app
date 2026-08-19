import 'package:hospedale_provider_app/core/utils/json_extract.dart';

class DdxSuggestion {
  const DdxSuggestion({
    required this.condition,
    required this.confidencePercent,
    required this.reasoning,
  });

  // The real `doctor/visits/{id}/ddx-suggestions` response is
  // `{diagnosis, probability}` - it doesn't return a `reasoning` field at
  // all, so that stays empty (and is hidden in the UI) rather than
  // fabricated. The older `condition`/`confidence_percent` names are kept
  // as a fallback in case a future backend revision reintroduces them.
  factory DdxSuggestion.fromJson(Map<String, dynamic> json) => DdxSuggestion(
    condition: (json['diagnosis'] ?? json['condition'] ?? '').toString(),
    confidencePercent:
        (json['probability'] as num?)?.toInt() ??
        (json['confidence_percent'] as num?)?.toInt() ??
        0,
    reasoning: (json['reasoning'] ?? '').toString(),
  );
  final String condition;
  final int confidencePercent;
  final String reasoning;
}

class CriticalFlag {
  const CriticalFlag({required this.text, required this.isWarning});

  factory CriticalFlag.fromJson(Map<String, dynamic> json) => CriticalFlag(
    text: (json['text'] ?? '').toString(),
    isWarning: (json['is_warning'] as bool?) ?? false,
  );
  final String text;
  final bool isWarning;
}

class SoapNoteDraft {
  const SoapNoteDraft({
    required this.subjective,
    required this.objective,
    required this.assessment,
    required this.plan,
    required this.vitalsTrend,
    required this.trendSummary,
    required this.criticalFlags,
    required this.ddxSuggestions,
  });

  factory SoapNoteDraft.fromJson(
    Map<String, dynamic> soapJson,
    Map<String, dynamic> ddxJson,
  ) {
    final data = (soapJson['data'] as Map<String, dynamic>?) ?? soapJson;
    final ddxList = extractJsonList(ddxJson, keys: const ['suggestions']);
    return SoapNoteDraft(
      subjective: (data['subjective'] ?? '').toString(),
      objective: (data['objective'] ?? '').toString(),
      assessment: (data['assessment'] ?? '').toString(),
      plan: (data['plan'] ?? '').toString(),
      vitalsTrend:
          extractRawJsonList(
            data,
            keys: const ['vitals_trend'],
          )?.whereType<num>().map((e) => e.toDouble()).toList() ??
          const [],
      trendSummary: (data['trend_summary'] ?? '').toString(),
      criticalFlags:
          extractJsonList(
            data,
            keys: const ['critical_flags'],
          )?.map(CriticalFlag.fromJson).toList() ??
          const [],
      ddxSuggestions: ddxList?.map(DdxSuggestion.fromJson).toList() ?? const [],
    );
  }
  final String subjective;
  final String objective;
  final String assessment;
  final String plan;
  final List<double> vitalsTrend;
  final String trendSummary;
  final List<CriticalFlag> criticalFlags;
  final List<DdxSuggestion> ddxSuggestions;
}
