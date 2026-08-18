import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/home_extras_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/doctor_home_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/home_extras_state.dart';
import 'package:injectable/injectable.dart';

/// Active Case / AI Insight / Wellness / Rewards are all endpoints from
/// the Postman collection with no confirmed live implementation yet (the
/// sibling `doctor/recent-activity` route turned out to 404 despite being
/// documented). Each fetch below fails silently and simply leaves its
/// section unset rather than surfacing an error, so one missing route
/// can't break the others or the page.
@injectable
class HomeExtrasCubit extends Cubit<HomeExtrasState> {
  HomeExtrasCubit(this._repo) : super(const HomeExtrasState());

  final DoctorHomeRepo _repo;

  Future<void> loadAll() async {
    await Future.wait([
      _loadActiveCase(),
      _loadAiInsight(),
      _loadRewards(),
    ]);
  }

  Future<void> _loadActiveCase() async {
    try {
      final json = await _repo.getActiveCase();
      emit(state.copyWith(activeCase: ActiveCaseData.fromJson(json)));
    } catch (_) {
      // Route not live yet - leave section hidden.
    }
  }

  Future<void> _loadAiInsight() async {
    try {
      final json = await _repo.getAiInsights();
      emit(state.copyWith(aiInsight: AiInsightData.fromJson(json)));
    } catch (_) {
      // Route not live yet - leave section hidden.
    }
  }

  /*Future<void> _loadWellness() async {
    try {
      final json = await _repo.getWellness();
      emit(state.copyWith(wellness: WellnessData.fromJson(json)));
    } catch (_) {
      // Route not live yet - leave section hidden.
    }
  }*/

  Future<void> _loadRewards() async {
    try {
      final json = await _repo.getRewards();
      emit(state.copyWith(rewards: RewardsData.fromJson(json)));
    } catch (_) {
      // Route not live yet - leave section hidden.
    }
  }
}
