// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_notifications_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetNotificationsResponseModel _$GetNotificationsResponseModelFromJson(
  Map<String, dynamic> json,
) => GetNotificationsResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => NotificationItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  unreadCount: (json['unread_count'] as num?)?.toInt(),
  pagination: json['pagination'] == null
      ? null
      : PaginationModel.fromJson(json['pagination'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetNotificationsResponseModelToJson(
  GetNotificationsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data?.map((e) => e.toJson()).toList(),
  'unread_count': instance.unreadCount,
  'pagination': instance.pagination?.toJson(),
};

NotificationItem _$NotificationItemFromJson(Map<String, dynamic> json) =>
    NotificationItem(
      id: json['id'] as String?,
      type: json['type'] as String?,
      title: json['title'] as String?,
      titleEn: json['title_en'] as String?,
      titleAr: json['title_ar'] as String?,
      titleHe: json['title_he'] as String?,
      body: json['body'] as String?,
      bodyEn: json['body_en'] as String?,
      bodyAr: json['body_ar'] as String?,
      bodyHe: json['body_he'] as String?,
      actionType: json['action_type'] as String?,
      notifiableType: json['notifiable_type'] as String?,
      notifiableId: (json['notifiable_id'] as num?)?.toInt(),
      data: json['data'] == null
          ? null
          : NotificationData.fromJson(json['data'] as Map<String, dynamic>),
      readAt: json['read_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$NotificationItemToJson(NotificationItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'title_en': instance.titleEn,
      'title_ar': instance.titleAr,
      'title_he': instance.titleHe,
      'body': instance.body,
      'body_en': instance.bodyEn,
      'body_ar': instance.bodyAr,
      'body_he': instance.bodyHe,
      'action_type': instance.actionType,
      'notifiable_type': instance.notifiableType,
      'notifiable_id': instance.notifiableId,
      'data': instance.data?.toJson(),
      'read_at': instance.readAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

NotificationData _$NotificationDataFromJson(Map<String, dynamic> json) =>
    NotificationData(
      title: json['title'] as String?,
      titleEn: json['title_en'] as String?,
      titleAr: json['title_ar'] as String?,
      titleHe: json['title_he'] as String?,
      body: json['body'] as String?,
      bodyEn: json['body_en'] as String?,
      bodyAr: json['body_ar'] as String?,
      bodyHe: json['body_he'] as String?,
      visitId: (json['visit_id'] as num?)?.toInt(),
      bookingId: (json['booking_id'] as num?)?.toInt(),
      service: json['service'] as String?,
      scheduledAt: json['scheduled_at'] as String?,
      priority: json['priority'] as String?,
      conversationId: (json['conversation_id'] as num?)?.toInt(),
      messageId: (json['message_id'] as num?)?.toInt(),
      senderId: (json['sender_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$NotificationDataToJson(NotificationData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'title_en': instance.titleEn,
      'title_ar': instance.titleAr,
      'title_he': instance.titleHe,
      'body': instance.body,
      'body_en': instance.bodyEn,
      'body_ar': instance.bodyAr,
      'body_he': instance.bodyHe,
      'visit_id': instance.visitId,
      'booking_id': instance.bookingId,
      'service': instance.service,
      'scheduled_at': instance.scheduledAt,
      'priority': instance.priority,
      'conversation_id': instance.conversationId,
      'message_id': instance.messageId,
      'sender_id': instance.senderId,
    };
