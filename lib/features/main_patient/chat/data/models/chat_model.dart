import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/booking_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chat_model.g.dart';

@JsonSerializable()
class ChatListResponse {

  ChatListResponse({this.status, this.message, this.data});

  factory ChatListResponse.fromJson(Map<String, dynamic> json) =>
      _$ChatListResponseFromJson(json);
  final bool? status;
  final String? message;
  final List<ChatModel>? data;
}

@JsonSerializable()
class ChatMessagesResponse {

  ChatMessagesResponse({this.status, this.message, this.data, this.pagination});

  factory ChatMessagesResponse.fromJson(Map<String, dynamic> json) =>
      _$ChatMessagesResponseFromJson(json);
  final bool? status;
  final String? message;
  final List<MessageModel>? data;
  final PaginationModel? pagination;
}

@JsonSerializable()
class SendMessageResponse {

  SendMessageResponse({this.status, this.message, this.data});

  factory SendMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$SendMessageResponseFromJson(json);
  final bool? status;
  final String? message;
  final MessageModel? data;
}

@JsonSerializable()
class ChatModel {

  ChatModel({this.id, this.otherUser, this.lastMessage, this.unreadCount});

  factory ChatModel.fromJson(Map<String, dynamic> json) =>
      _$ChatModelFromJson(json);
  final int? id;
  @JsonKey(name: 'other_user')
  final ChatUserModel? otherUser;
  @JsonKey(name: 'last_message')
  final MessageModel? lastMessage;
  @JsonKey(name: 'unread_count')
  final int? unreadCount;
}

@JsonSerializable()
class ChatUserModel {

  ChatUserModel({this.id, this.name, this.avatar, this.role});

  factory ChatUserModel.fromJson(Map<String, dynamic> json) =>
      _$ChatUserModelFromJson(json);
  final int? id;
  final String? name;
  final String? avatar;
  final String? role;
}

@JsonSerializable()
class MessageModel {

  MessageModel({
    this.id,
    this.conversationId,
    this.body,
    this.sentAt,
    this.senderId,
    this.sender,
    this.isMine,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
  final int? id;
  @JsonKey(name: 'conversation_id')
  final int? conversationId;
  final String? body;
  @JsonKey(name: 'sent_at')
  final String? sentAt;
  @JsonKey(name: 'sender_id')
  final int? senderId;
  final ChatUserModel? sender;
  @JsonKey(name: 'is_mine')
  final bool? isMine;
}

@JsonSerializable()
class MyDoctorsResponse {
  MyDoctorsResponse({this.status, this.message, this.data});

  factory MyDoctorsResponse.fromJson(Map<String, dynamic> json) =>
      _$MyDoctorsResponseFromJson(json);

  final bool? status;
  final String? message;
  final List<MyDoctorModel>? data;
}

@JsonSerializable()
class MyDoctorModel {
  MyDoctorModel({
    this.id,
    this.userId,
    this.name,
    this.avatar,
    this.specialization,
    this.yearsOfExperience,
    this.rating,
    this.availabilityStatus,
    this.distance,
  });

  factory MyDoctorModel.fromJson(Map<String, dynamic> json) =>
      _$MyDoctorModelFromJson(json);

  final int? id;
  @JsonKey(name: 'user_id')
  final int? userId;
  final String? name;
  final String? avatar;
  final String? specialization;
  @JsonKey(name: 'years_of_experience')
  final int? yearsOfExperience;
  final String? rating;
  @JsonKey(name: 'availability_status')
  final String? availabilityStatus;
  final dynamic distance;
}

@JsonSerializable()
class AddChatResponse {
  AddChatResponse({this.status, this.message, this.data});

  factory AddChatResponse.fromJson(Map<String, dynamic> json) =>
      _$AddChatResponseFromJson(json);

  final bool? status;
  final String? message;
  final AddChatResponseData? data;
}

@JsonSerializable()
class AddChatResponseData {
  AddChatResponseData({
    this.id,
    this.conversationId,
    this.body,
    this.sentAt,
    this.otherUser,
  });

  factory AddChatResponseData.fromJson(Map<String, dynamic> json) =>
      _$AddChatResponseDataFromJson(json);

  final int? id;
  @JsonKey(name: 'conversation_id')
  final int? conversationId;
  final String? body;
  @JsonKey(name: 'sent_at')
  final String? sentAt;
  @JsonKey(name: 'other_user')
  final ChatUserModel? otherUser;
}
