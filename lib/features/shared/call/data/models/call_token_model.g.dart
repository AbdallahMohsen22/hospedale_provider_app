// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_token_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CallTokenResponseModel _$CallTokenResponseModelFromJson(
  Map<String, dynamic> json,
) => CallTokenResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : CallTokenModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CallTokenResponseModelToJson(
  CallTokenResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

CallTokenModel _$CallTokenModelFromJson(Map<String, dynamic> json) =>
    CallTokenModel(
      rtcToken: json['rtc_token'] as String?,
      channelName: json['channel_name'] as String?,
      uid: (json['uid'] as num?)?.toInt(),
      mode: json['mode'] as String?,
      agoraAppId: json['agora_app_id'] as String?,
    );

Map<String, dynamic> _$CallTokenModelToJson(CallTokenModel instance) =>
    <String, dynamic>{
      'rtc_token': instance.rtcToken,
      'channel_name': instance.channelName,
      'uid': instance.uid,
      'mode': instance.mode,
      'agora_app_id': instance.agoraAppId,
    };
