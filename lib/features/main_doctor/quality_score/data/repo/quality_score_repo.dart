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
    final trendList = extractJsonList(
      trendJson,
      keys: const ['trend'],
    )?.map(MonthlyTrendPoint.fromJson).toList();

    return QualityScoreData.fromJson(
      scoreJson,
      reviewsOverride: reviewsList,
      trendOverride: trendList,
    );
  }
}
