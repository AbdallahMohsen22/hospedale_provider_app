import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/utils/json_extract.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/home_extras_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/doctor_home_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/home_extras_state.dart';
import 'package:injectable/injectable.dart';

/// Each fetch below fails silently and simply leaves its section unset
/// rather than surfacing an error, so one section that isn't provisioned
/// for a given doctor/tenant can't break the others or the page.
@injectable
class HomeExtrasCubit extends Cubit<HomeExtrasState> {
  HomeExtrasCubit(this._repo) : super(const HomeExtrasState());

  final DoctorHomeRepo _repo;

  Future<void> loadAll() async {
    await Future.wait([
      _loadActiveCase(),
      _loadAiInsights(),
      _loadWellness(),
      _loadRewards(),
    ]);
  }

  Future<void> _loadActiveCase() async {
    try {
      final json = await _repo.getActiveCase();
      emit(state.copyWith(activeCase: ActiveCaseData.fromJson(json)));
    } catch (_) {
      // Doctor has no active case right now - leave section hidden.
    }
  }

  Future<void> _loadAiInsights() async {
    try {
      final json = await _repo.getAiInsights();
      final list = extractJsonList(json, keys: const ['insights']);
      emit(
        state.copyWith(
          aiInsights: list?.map(AiInsightItem.fromJson).toList() ?? const [],
        ),
      );
    } catch (_) {
      // No insights available - leave section hidden.
    }
  }

  Future<void> _loadWellness() async {
    try {
      final json = await _repo.getWellness();
      emit(state.copyWith(wellness: WellnessData.fromJson(json)));
    } catch (_) {
      // Wellness data unavailable - leave section hidden.
    }
  }

  Future<void> _loadRewards() async {
    try {
      final json = await _repo.getRewards();
      emit(state.copyWith(rewards: RewardsData.fromJson(json)));
    } catch (_) {
      // Rewards unavailable - leave section hidden.
    }
  }
}
