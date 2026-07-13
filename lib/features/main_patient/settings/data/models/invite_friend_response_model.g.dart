// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invite_friend_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InviteFriendResponseModel _$InviteFriendResponseModelFromJson(
        Map<String, dynamic> json) =>
    InviteFriendResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : InviteFriendData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InviteFriendResponseModelToJson(
        InviteFriendResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

InviteFriendData _$InviteFriendDataFromJson(Map<String, dynamic> json) =>
    InviteFriendData(
      userId: (json['user_id'] as num?)?.toInt(),
      invitedPhone: json['invited_phone'] as String?,
      invitedEmail: json['invited_email'] as String?,
      invitationCode: json['invitation_code'] as String?,
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$InviteFriendDataToJson(InviteFriendData instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'invited_phone': instance.invitedPhone,
      'invited_email': instance.invitedEmail,
      'invitation_code': instance.invitationCode,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'id': instance.id,
    };
