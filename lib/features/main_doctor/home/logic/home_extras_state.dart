import 'package:hospedale_provider_app/features/main_doctor/home/data/models/home_extras_model.dart';

class HomeExtrasState {
  const HomeExtrasState({
    this.activeCase,
    this.aiInsight,
    this.wellness,
    this.rewards,
  });

  final ActiveCaseData? activeCase;
  final AiInsightData? aiInsight;
  final WellnessData? wellness;
  final RewardsData? rewards;

  HomeExtrasState copyWith({
    ActiveCaseData? activeCase,
    AiInsightData? aiInsight,
    WellnessData? wellness,
    RewardsData? rewards,
  }) {
    return HomeExtrasState(
      activeCase: activeCase ?? this.activeCase,
      aiInsight: aiInsight ?? this.aiInsight,
      wellness: wellness ?? this.wellness,
      rewards: rewards ?? this.rewards,
    );
  }
}
