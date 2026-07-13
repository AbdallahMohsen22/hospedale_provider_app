import 'package:json_annotation/json_annotation.dart';

part 'schedule_response_model.g.dart';

@JsonSerializable()
class ScheduleResponseModel {

  ScheduleResponseModel({this.status, this.message, this.data});

  factory ScheduleResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduleResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<ScheduleData>? data;
}

@JsonSerializable()
class ScheduleData {

  ScheduleData({
    this.id,
    this.staffId,
    this.dayOfWeek,
    this.date,
    this.startTime,
    this.endTime,
    this.isAvailable,
    this.status,
    this.notes,
    this.createdAt,
    this.updatedAt,
  });

  factory ScheduleData.fromJson(Map<String, dynamic> json) =>
      _$ScheduleDataFromJson(json);
  final int? id;
  @JsonKey(name: 'staff_id')
  final int? staffId;
  @JsonKey(name: 'day_of_week')
  final String? dayOfWeek;
  final String? date;
  @JsonKey(name: 'start_time')
  final String? startTime;
  @JsonKey(name: 'end_time')
  final String? endTime;
  @JsonKey(name: 'is_available')
  final dynamic isAvailable; // Can be int or bool based on API inconsistency
  final String? status;
  final String? notes;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
}
