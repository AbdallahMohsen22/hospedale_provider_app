import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/data/repo/quality_score_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/logic/quality_score_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class QualityScoreCubit extends Cubit<QualityScoreState> {
  QualityScoreCubit(this._repo) : super(const QualityScoreState());

  final QualityScoreRepo _repo;

  Future<void> getQualityScore() async {
    emit(state.copyWith(isLoading: true));
    try {
      final data = await _repo.getQualityScore();
      emit(state.copyWith(isLoading: false, data: data));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
