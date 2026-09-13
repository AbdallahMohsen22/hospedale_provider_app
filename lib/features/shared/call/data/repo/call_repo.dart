import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/shared/call/data/models/call_token_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CallRepo {
  CallRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<CallTokenModel?> getCallToken(int bookingId) async {
    final response = await _apiClient.getCallToken(bookingId);
    return response.data;
  }

  Future<void> notifyJoinedCall(int bookingId) async {
    await _apiClient.joinCall(bookingId);
  }

  Future<void> notifyEndedCall(int bookingId) async {
    await _apiClient.endCall(bookingId);
  }

  Future<Map<String, dynamic>> broadcastingAuth({
    required String socketId,
    required String channelName,
  }) async {
    final response = await _apiClient.broadcastingAuth(socketId, channelName);
    return response is Map<String, dynamic> ? response : <String, dynamic>{};
  }
}
