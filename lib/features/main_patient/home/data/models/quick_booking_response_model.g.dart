// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_booking_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuickBookingResponseModel _$QuickBookingResponseModelFromJson(
        Map<String, dynamic> json) =>
    QuickBookingResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : QuickBookingData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$QuickBookingResponseModelToJson(
        QuickBookingResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

QuickBookingData _$QuickBookingDataFromJson(Map<String, dynamic> json) =>
    QuickBookingData(
      id: (json['id'] as num?)?.toInt(),
      status: json['status'] as String?,
      statusLabel: json['status_label'] as String?,
      statusColor: json['status_color'] as String?,
      priority: json['priority'] as String?,
      priorityColor: json['priority_color'] as String?,
      arrivalMode: json['arrival_mode'] as String?,
      scheduledAt: json['scheduled_at'] as String?,
      startedAt: json['started_at'] as String?,
      completedAt: json['completed_at'] as String?,
      notes: json['notes'] as String?,
      cancellationReason: json['cancellation_reason'] as String?,
      address:
          (json['address'] as List<dynamic>?)?.map((e) => e as String).toList(),
      service: json['service'] == null
          ? null
          : QuickBookingService.fromJson(
              json['service'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$QuickBookingDataToJson(QuickBookingData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'status_color': instance.statusColor,
      'priority': instance.priority,
      'priority_color': instance.priorityColor,
      'arrival_mode': instance.arrivalMode,
      'scheduled_at': instance.scheduledAt,
      'started_at': instance.startedAt,
      'completed_at': instance.completedAt,
      'notes': instance.notes,
      'cancellation_reason': instance.cancellationReason,
      'address': instance.address,
      'service': instance.service,
      'created_at': instance.createdAt,
    };

QuickBookingService _$QuickBookingServiceFromJson(Map<String, dynamic> json) =>
    QuickBookingService(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      price: json['price'] as String?,
      durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$QuickBookingServiceToJson(
        QuickBookingService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'duration_minutes': instance.durationMinutes,
      'icon': instance.icon,
    };
