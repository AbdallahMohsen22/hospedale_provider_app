import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/data/repo/earnings_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/logic/earnings_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class EarningsCubit extends Cubit<EarningsState> {
  EarningsCubit(this._repo) : super(const EarningsState());

  final EarningsRepo _repo;

  Future<void> getEarningsSummary() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final summary = await _repo.getEarningsSummary();
      emit(state.copyWith(isLoading: false, summary: summary));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> requestPayout({
    required double amount,
    required String methodId,
    required String destinationLabel,
  }) async {
    emit(state.copyWith(isRequestingPayout: true, clearError: true));
    try {
      final result = await _repo.requestPayout(
        amount: amount,
        methodId: methodId,
        destinationLabel: destinationLabel,
      );
      emit(state.copyWith(isRequestingPayout: false, payoutResult: result));
    } catch (e) {
      emit(
        state.copyWith(isRequestingPayout: false, errorMessage: e.toString()),
      );
    }
  }
}
