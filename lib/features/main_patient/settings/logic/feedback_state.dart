import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/feedback_response_model.dart';

part 'feedback_state.freezed.dart';

@freezed
class FeedbackState with _$FeedbackState {
  const factory FeedbackState.initial() = _Initial;
  
  const factory FeedbackState.getFeedbackLoading() = GetFeedbackLoading;
  const factory FeedbackState.getFeedbackSuccess(List<FeedbackModel> feedbacks) = GetFeedbackSuccess;
  const factory FeedbackState.getFeedbackError({required String message}) = GetFeedbackError;

  const factory FeedbackState.submitFeedbackLoading() = SubmitFeedbackLoading;
  const factory FeedbackState.submitFeedbackSuccess(SubmitFeedbackResponseModel response) = SubmitFeedbackSuccess;
  const factory FeedbackState.submitFeedbackError({required String message}) = SubmitFeedbackError;
}
