import 'package:hospedale_provider_app/features/main_doctor/quality_score/data/models/quality_score_model.dart';

class QualityScoreState {
  const QualityScoreState({
    this.isLoading = false,
    this.data,
    this.errorMessage,
  });

  final bool isLoading;
  final QualityScoreData? data;
  final String? errorMessage;

  QualityScoreState copyWith({
    bool? isLoading,
    QualityScoreData? data,
    String? errorMessage,
  }) {
    return QualityScoreState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
      errorMessage: errorMessage,
    );
  }
}
