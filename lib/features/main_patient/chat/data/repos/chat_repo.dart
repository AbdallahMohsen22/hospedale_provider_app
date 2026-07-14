import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/data/models/chat_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ChatRepo {

  ChatRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<ChatListResponse> getChats() async {
    return _apiClient.getChats();
  }

  Future<ChatMessagesResponse> getChatMessages(int id) async {
    return _apiClient.getChatMessages(id);
  }

  Future<SendMessageResponse> sendMessage({
    required int receiverId,
    required String body,
    required int chatId,
  }) async {
    return _apiClient.sendMessage({
      'receiver_id': receiverId,
      'body': body,
      'chat_id': chatId,
    });
  }

  Future<MyDoctorsResponse> getMyDoctors() async {
    return _apiClient.getMyDoctors();
  }

  Future<AddChatResponse> startChat(Map<String, dynamic> body) async {
    return _apiClient.startChat(body);
  }
}

