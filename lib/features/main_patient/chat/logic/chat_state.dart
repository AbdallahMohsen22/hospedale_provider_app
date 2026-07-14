import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/data/models/chat_model.dart';

part 'chat_state.freezed.dart';

@freezed
class ChatState with _$ChatState {
  const factory ChatState.initial() = _Initial;

  // Get Chats
  const factory ChatState.getChatsLoading() = _GetChatsLoading;
  const factory ChatState.getChatsSuccess(List<ChatModel> chats) = _GetChatsSuccess;
  const factory ChatState.getChatsError(String message) = _GetChatsError;

  // Get Messages
  const factory ChatState.getMessagesLoading() = _GetMessagesLoading;
  const factory ChatState.getMessagesSuccess(List<MessageModel> messages) = _GetMessagesSuccess;
  const factory ChatState.getMessagesError(String message) = _GetMessagesError;

  // Send Message
  const factory ChatState.sendMessageLoading() = _SendMessageLoading;
  const factory ChatState.sendMessageSuccess(MessageModel message) = _SendMessageSuccess;
  const factory ChatState.sendMessageError(String message) = _SendMessageError;
}
