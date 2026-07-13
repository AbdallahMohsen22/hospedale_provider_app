// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_booking_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuickBookingRequestBody _$QuickBookingRequestBodyFromJson(
        Map<String, dynamic> json) =>
    QuickBookingRequestBody(
      serviceId: (json['service_id'] as num).toInt(),
      scheduledAt: json['scheduled_at'] as String,
      arrivalMode: json['arrival_mode'] as String,
      priority: json['priority'] as String,
      address:
          (json['address'] as List<dynamic>).map((e) => e as String).toList(),
      notes: json['notes'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$QuickBookingRequestBodyToJson(
        QuickBookingRequestBody instance) =>
    <String, dynamic>{
      'service_id': instance.serviceId,
      'scheduled_at': instance.scheduledAt,
      'arrival_mode': instance.arrivalMode,
      'priority': instance.priority,
      'address': instance.address,
      'notes': instance.notes,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
