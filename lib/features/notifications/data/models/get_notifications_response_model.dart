import 'package:hospedale_provider_app/core/shared/models/pagination_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_notifications_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetNotificationsResponseModel {
  GetNotificationsResponseModel({
    this.status,
    this.message,
    this.data,
    this.unreadCount,
    this.pagination,
  });

  factory GetNotificationsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetNotificationsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<NotificationItem>? data;
  @JsonKey(name: 'unread_count')
  final int? unreadCount;
  final PaginationModel? pagination;

  Map<String, dynamic> toJson() => _$GetNotificationsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class NotificationItem {
  NotificationItem({
    this.id,
    this.type,
    this.title,
    this.titleEn,
    this.titleAr,
    this.titleHe,
    this.body,
    this.bodyEn,
    this.bodyAr,
    this.bodyHe,
    this.actionType,
    this.notifiableType,
    this.notifiableId,
    this.data,
    this.readAt,
    this.createdAt,
    this.updatedAt,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemFromJson(json);
  final String? id;
  final String? type;
  final String? title;
  @JsonKey(name: 'title_en')
  final String? titleEn;
  @JsonKey(name: 'title_ar')
  final String? titleAr;
  @JsonKey(name: 'title_he')
  final String? titleHe;
  final String? body;
  @JsonKey(name: 'body_en')
  final String? bodyEn;
  @JsonKey(name: 'body_ar')
  final String? bodyAr;
  @JsonKey(name: 'body_he')
  final String? bodyHe;

  @JsonKey(name: 'action_type')
  final String? actionType;

  @JsonKey(name: 'notifiable_type')
  final String? notifiableType;

  @JsonKey(name: 'notifiable_id')
  final int? notifiableId;

  final NotificationData? data;

  @JsonKey(name: 'read_at')
  final String? readAt;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$NotificationItemToJson(this);

  String? localizedTitle(String languageCode) => _localizeText(
    languageCode,
    ar: titleAr,
    he: titleHe,
    en: titleEn,
    fallback: title,
  );

  String? localizedBody(String languageCode) => _localizeText(
    languageCode,
    ar: bodyAr,
    he: bodyHe,
    en: bodyEn,
    fallback: body,
  );
}

/// Picks the response's `_ar`/`_he` variant for the given app language,
/// falling back to `_en` and then the bare (backend-default) field.
String? _localizeText(
  String languageCode, {
  required String? ar,
  required String? he,
  required String? en,
  required String? fallback,
}) {
  if (languageCode == 'ar' && (ar?.isNotEmpty ?? false)) return ar;
  if (languageCode == 'he' && (he?.isNotEmpty ?? false)) return he;
  if (en?.isNotEmpty ?? false) return en;
  return fallback;
}

@JsonSerializable()
class NotificationData {
  NotificationData({
    this.title,
    this.titleEn,
    this.titleAr,
    this.titleHe,
    this.body,
    this.bodyEn,
    this.bodyAr,
    this.bodyHe,
    this.visitId,
    this.bookingId,
    this.service,
    this.scheduledAt,
    this.priority,
    this.conversationId,
    this.messageId,
    this.senderId,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataFromJson(json);
  final String? title;
  @JsonKey(name: 'title_en')
  final String? titleEn;
  @JsonKey(name: 'title_ar')
  final String? titleAr;
  @JsonKey(name: 'title_he')
  final String? titleHe;
  final String? body;
  @JsonKey(name: 'body_en')
  final String? bodyEn;
  @JsonKey(name: 'body_ar')
  final String? bodyAr;
  @JsonKey(name: 'body_he')
  final String? bodyHe;
  @JsonKey(name: 'visit_id')
  final int? visitId;
  // "New Booking Assigned" system notifications key the same concept
  // (a visit now assigned to this doctor) under `booking_id` instead.
  @JsonKey(name: 'booking_id')
  final int? bookingId;
  final String? service;
  @JsonKey(name: 'scheduled_at')
  final String? scheduledAt;
  final String? priority;
  // Present on `NewMessageNotification` items - routes to the chat instead
  // of a visit when set.
  @JsonKey(name: 'conversation_id')
  final int? conversationId;
  @JsonKey(name: 'message_id')
  final int? messageId;
  @JsonKey(name: 'sender_id')
  final int? senderId;

  Map<String, dynamic> toJson() => _$NotificationDataToJson(this);

  String? localizedTitle(String languageCode) => _localizeText(
    languageCode,
    ar: titleAr,
    he: titleHe,
    en: titleEn,
    fallback: title,
  );

  String? localizedBody(String languageCode) => _localizeText(
    languageCode,
    ar: bodyAr,
    he: bodyHe,
    en: bodyEn,
    fallback: body,
  );
}
