import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/data/models/chat_model.dart';

part 'add_chat_state.freezed.dart';

@freezed
class AddChatState with _$AddChatState {
  const factory AddChatState.initial() = _Initial;

  // Fetch my doctors
  const factory AddChatState.fetchDoctorsLoading() = _FetchDoctorsLoading;
  const factory AddChatState.fetchDoctorsSuccess(
    List<MyDoctorModel> doctors,
  ) = _FetchDoctorsSuccess;
  const factory AddChatState.fetchDoctorsError(String message) =
      _FetchDoctorsError;

  // Start a new chat
  const factory AddChatState.startChatLoading() = _StartChatLoading;
  const factory AddChatState.startChatSuccess(
    AddChatResponseData data,
  ) = _StartChatSuccess;
  const factory AddChatState.startChatError(String message) = _StartChatError;
}
