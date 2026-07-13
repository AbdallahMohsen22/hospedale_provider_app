// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatListResponse _$ChatListResponseFromJson(Map<String, dynamic> json) =>
    ChatListResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ChatModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ChatListResponseToJson(ChatListResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

ChatMessagesResponse _$ChatMessagesResponseFromJson(
        Map<String, dynamic> json) =>
    ChatMessagesResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => MessageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : PaginationModel.fromJson(
              json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChatMessagesResponseToJson(
        ChatMessagesResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'pagination': instance.pagination,
    };

SendMessageResponse _$SendMessageResponseFromJson(Map<String, dynamic> json) =>
    SendMessageResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : MessageModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendMessageResponseToJson(
        SendMessageResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

ChatModel _$ChatModelFromJson(Map<String, dynamic> json) => ChatModel(
      id: (json['id'] as num?)?.toInt(),
      otherUser: json['other_user'] == null
          ? null
          : ChatUserModel.fromJson(json['other_user'] as Map<String, dynamic>),
      lastMessage: json['last_message'] == null
          ? null
          : MessageModel.fromJson(json['last_message'] as Map<String, dynamic>),
      unreadCount: (json['unread_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ChatModelToJson(ChatModel instance) => <String, dynamic>{
      'id': instance.id,
      'other_user': instance.otherUser,
      'last_message': instance.lastMessage,
      'unread_count': instance.unreadCount,
    };

ChatUserModel _$ChatUserModelFromJson(Map<String, dynamic> json) =>
    ChatUserModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      avatar: json['avatar'] as String?,
      role: json['role'] as String?,
    );

Map<String, dynamic> _$ChatUserModelToJson(ChatUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'avatar': instance.avatar,
      'role': instance.role,
    };

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) => MessageModel(
      id: (json['id'] as num?)?.toInt(),
      conversationId: (json['conversation_id'] as num?)?.toInt(),
      body: json['body'] as String?,
      sentAt: json['sent_at'] as String?,
      senderId: (json['sender_id'] as num?)?.toInt(),
      sender: json['sender'] == null
          ? null
          : ChatUserModel.fromJson(json['sender'] as Map<String, dynamic>),
      isMine: json['is_mine'] as bool?,
    );

Map<String, dynamic> _$MessageModelToJson(MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'conversation_id': instance.conversationId,
      'body': instance.body,
      'sent_at': instance.sentAt,
      'sender_id': instance.senderId,
      'sender': instance.sender,
      'is_mine': instance.isMine,
    };

MyDoctorsResponse _$MyDoctorsResponseFromJson(Map<String, dynamic> json) =>
    MyDoctorsResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => MyDoctorModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MyDoctorsResponseToJson(MyDoctorsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

MyDoctorModel _$MyDoctorModelFromJson(Map<String, dynamic> json) =>
    MyDoctorModel(
      id: (json['id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      name: json['name'] as String?,
      avatar: json['avatar'] as String?,
      specialization: json['specialization'] as String?,
      yearsOfExperience: (json['years_of_experience'] as num?)?.toInt(),
      rating: json['rating'] as String?,
      availabilityStatus: json['availability_status'] as String?,
      distance: json['distance'],
    );

Map<String, dynamic> _$MyDoctorModelToJson(MyDoctorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'avatar': instance.avatar,
      'specialization': instance.specialization,
      'years_of_experience': instance.yearsOfExperience,
      'rating': instance.rating,
      'availability_status': instance.availabilityStatus,
      'distance': instance.distance,
    };

AddChatResponse _$AddChatResponseFromJson(Map<String, dynamic> json) =>
    AddChatResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : AddChatResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddChatResponseToJson(AddChatResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

AddChatResponseData _$AddChatResponseDataFromJson(Map<String, dynamic> json) =>
    AddChatResponseData(
      id: (json['id'] as num?)?.toInt(),
      conversationId: (json['conversation_id'] as num?)?.toInt(),
      body: json['body'] as String?,
      sentAt: json['sent_at'] as String?,
      otherUser: json['other_user'] == null
          ? null
          : ChatUserModel.fromJson(json['other_user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddChatResponseDataToJson(
        AddChatResponseData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'conversation_id': instance.conversationId,
      'body': instance.body,
      'sent_at': instance.sentAt,
      'other_user': instance.otherUser,
    };
