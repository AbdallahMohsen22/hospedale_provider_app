import 'package:hospedale_provider_app/features/main_doctor/home/data/models/home_extras_model.dart';

class HomeExtrasState {
  const HomeExtrasState({
    this.activeCase,
    this.aiInsights = const [],
    this.wellness,
    this.rewards,
  });

  final ActiveCaseData? activeCase;
  final List<AiInsightItem> aiInsights;
  final WellnessData? wellness;
  final RewardsData? rewards;

  HomeExtrasState copyWith({
    ActiveCaseData? activeCase,
    List<AiInsightItem>? aiInsights,
    WellnessData? wellness,
    RewardsData? rewards,
  }) {
    return HomeExtrasState(
      activeCase: activeCase ?? this.activeCase,
      aiInsights: aiInsights ?? this.aiInsights,
      wellness: wellness ?? this.wellness,
      rewards: rewards ?? this.rewards,
    );
  }
}
