import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/data/repos/chat_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/logic/chat_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChatCubit extends Cubit<ChatState> {

  ChatCubit(this._chatRepo) : super(const ChatState.initial());
  final ChatRepo _chatRepo;

  Future<void> getChats() async {
    emit(const ChatState.getChatsLoading());
    try {
      final response = await _chatRepo.getChats();
      if (response.status ?? false) {
        emit(ChatState.getChatsSuccess(response.data ?? []));
      } else {
        emit(ChatState.getChatsError(response.message ?? "Error fetching chats"));
      }
    } catch (e) {
      emit(ChatState.getChatsError(e.toString()));
    }
  }

  Future<void> getChatMessages(int id) async {
    emit(const ChatState.getMessagesLoading());
    try {
      final response = await _chatRepo.getChatMessages(id);
      if (response.status ?? false) {
        emit(ChatState.getMessagesSuccess(response.data ?? []));
      } else {
        emit(ChatState.getMessagesError(response.message ?? "Error fetching messages"));
      }
    } catch (e) {
      emit(ChatState.getMessagesError(e.toString()));
    }
  }

  Future<void> sendMessage({
    required int receiverId,
    required String body,
    required int chatId,
  }) async {
    emit(const ChatState.sendMessageLoading());
    try {
      final response = await _chatRepo.sendMessage(
        receiverId: receiverId,
        body: body,
        chatId: chatId,
      );
      if ((response.status ?? false) && response.data != null) {
        emit(ChatState.sendMessageSuccess(response.data!));
      } else {
        emit(ChatState.sendMessageError(response.message ?? "Error sending message"));
      }
    } catch (e) {
      emit(ChatState.sendMessageError(e.toString()));
    }
  }
}
