import 'package:json_annotation/json_annotation.dart';

part 'quick_booking_response_model.g.dart';

@JsonSerializable()
class QuickBookingResponseModel {

  QuickBookingResponseModel({this.status, this.message, this.data});

  factory QuickBookingResponseModel.fromJson(Map<String, dynamic> json) =>
      _$QuickBookingResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final QuickBookingData? data;
}

@JsonSerializable()
class QuickBookingData {

  QuickBookingData({
    this.id,
    this.status,
    this.statusLabel,
    this.statusColor,
    this.priority,
    this.priorityColor,
    this.arrivalMode,
    this.scheduledAt,
    this.startedAt,
    this.completedAt,
    this.notes,
    this.cancellationReason,
    this.address,
    this.service,
    this.createdAt,
  });

  factory QuickBookingData.fromJson(Map<String, dynamic> json) =>
      _$QuickBookingDataFromJson(json);
  final int? id;
  final String? status;
  @JsonKey(name: 'status_label')
  final String? statusLabel;
  @JsonKey(name: 'status_color')
  final String? statusColor;
  final String? priority;
  @JsonKey(name: 'priority_color')
  final String? priorityColor;
  @JsonKey(name: 'arrival_mode')
  final String? arrivalMode;
  @JsonKey(name: 'scheduled_at')
  final String? scheduledAt;
  @JsonKey(name: 'started_at')
  final String? startedAt;
  @JsonKey(name: 'completed_at')
  final String? completedAt;
  final String? notes;
  @JsonKey(name: 'cancellation_reason')
  final String? cancellationReason;
  final List<String>? address;
  final QuickBookingService? service;
  @JsonKey(name: 'created_at')
  final String? createdAt;
}

@JsonSerializable()
class QuickBookingService {

  QuickBookingService({
    this.id,
    this.name,
    this.price,
    this.durationMinutes,
    this.icon,
  });

  factory QuickBookingService.fromJson(Map<String, dynamic> json) =>
      _$QuickBookingServiceFromJson(json);
  final int? id;
  final String? name;
  final String? price;
  @JsonKey(name: 'duration_minutes')
  final int? durationMinutes;
  final String? icon;
}
