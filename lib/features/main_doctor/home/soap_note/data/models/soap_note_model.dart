class DdxSuggestion {
  const DdxSuggestion({
    required this.condition,
    required this.confidencePercent,
    required this.reasoning,
  });

  factory DdxSuggestion.fromJson(Map<String, dynamic> json) => DdxSuggestion(
    condition: (json['condition'] ?? '').toString(),
    confidencePercent: (json['confidence_percent'] as num?)?.toInt() ?? 0,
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
    final ddxList = (ddxJson['data'] ?? ddxJson['suggestions']) as List?;
    return SoapNoteDraft(
      subjective: (data['subjective'] ?? '').toString(),
      objective: (data['objective'] ?? '').toString(),
      assessment: (data['assessment'] ?? '').toString(),
      plan: (data['plan'] ?? '').toString(),
      vitalsTrend:
          (data['vitals_trend'] as List?)
              ?.map((e) => (e as num).toDouble())
              .toList() ??
          const [],
      trendSummary: (data['trend_summary'] ?? '').toString(),
      criticalFlags:
          (data['critical_flags'] as List?)
              ?.map((e) => CriticalFlag.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      ddxSuggestions:
          ddxList
              ?.map((e) => DdxSuggestion.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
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
