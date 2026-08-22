import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/utils/json_extract.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/data/models/quality_score_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class QualityScoreRepo {
  QualityScoreRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<QualityScoreData> getQualityScore() async {
    final results = await Future.wait([
      _apiClient.getQualityScore(),
      _apiClient.getReviews(),
      _apiClient.getPerformanceTrend(),
    ]);

    final scoreJson = results[0];
    final reviewsJson = results[1];
    final trendJson = results[2];

    final reviewsList = extractJsonList(
      reviewsJson,
      keys: const ['reviews'],
    )?.map(PatientFeedback.fromJson).toList();

    return QualityScoreData.fromJson(
      scoreJson,
      reviewsOverride: reviewsList,
      trendOverride: _parseTrend(trendJson),
    );
  }

  /// `GET doctor/performance-trend` returns two parallel arrays -
  /// `{months: [...], scores: [...]}` - rather than a list of
  /// `{label, value}` objects, so it needs its own zip instead of the
  /// generic list extractor.
  List<MonthlyTrendPoint>? _parseTrend(dynamic trendJson) {
    final data =
        (trendJson is Map<String, dynamic>
            ? trendJson['data'] as Map<String, dynamic>?
            : null) ??
        (trendJson is Map<String, dynamic> ? trendJson : null);
    if (data == null) return null;
    final months = data['months'];
    final scores = data['scores'];
    if (months is! List || scores is! List) return null;
    final length = months.length < scores.length
        ? months.length
        : scores.length;
    return [
      for (var i = 0; i < length; i++)
        MonthlyTrendPoint(
          label: months[i].toString(),
          value: (scores[i] as num?)?.toDouble() ?? 0,
        ),
    ];
  }
}
