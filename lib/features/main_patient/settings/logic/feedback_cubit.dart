import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/feedback_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class FeedbackCubit extends Cubit<FeedbackState> {

  FeedbackCubit(this._settingsRepo) : super(const FeedbackState.initial());
  final SettingsRepo _settingsRepo;

  Future<void> getFeedbackList() async {
    emit(const FeedbackState.getFeedbackLoading());
    try {
      final response = await _settingsRepo.getFeedbackList();
      if (response.status ?? false) {
        emit(FeedbackState.getFeedbackSuccess(response.data ?? []));
      } else {
        emit(FeedbackState.getFeedbackError(
            message: response.message ?? "Failed to fetch feedback"));
      }
    } catch (e) {
      emit(FeedbackState.getFeedbackError(message: e.toString()));
    }
  }

  Future<void> submitFeedback({
    required String type,
    required int rating,
    required String comment,
  }) async {
    emit(const FeedbackState.submitFeedbackLoading());
    try {
      final response = await _settingsRepo.submitFeedback({
        'type': type,
        'rating': rating,
        'comment': comment,
      });
      if (response.status ?? false) {
        emit(FeedbackState.submitFeedbackSuccess(response));
        // Refresh the list after submission
        getFeedbackList();
      } else {
        emit(FeedbackState.submitFeedbackError(
            message: response.message ?? "Failed to submit feedback"));
      }
    } catch (e) {
      emit(FeedbackState.submitFeedbackError(message: e.toString()));
    }
  }
}
