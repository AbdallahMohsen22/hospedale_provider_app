// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_marked_as_read_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationsMarkedAsReadResponseModel
    _$NotificationsMarkedAsReadResponseModelFromJson(
            Map<String, dynamic> json) =>
        NotificationsMarkedAsReadResponseModel(
          status: json['status'] as bool?,
          message: json['message'] as String?,
          data: json['data'],
        );

Map<String, dynamic> _$NotificationsMarkedAsReadResponseModelToJson(
        NotificationsMarkedAsReadResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
