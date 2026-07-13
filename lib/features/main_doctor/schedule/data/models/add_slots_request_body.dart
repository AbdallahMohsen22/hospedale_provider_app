import 'package:json_annotation/json_annotation.dart';

part 'add_slots_request_body.g.dart';

@JsonSerializable()
class AddSlotsRequestBody {

  AddSlotsRequestBody({this.slots});

  factory AddSlotsRequestBody.fromJson(Map<String, dynamic> json) =>
      _$AddSlotsRequestBodyFromJson(json);
  final List<SlotItem>? slots;

  Map<String, dynamic> toJson() => _$AddSlotsRequestBodyToJson(this);
}

@JsonSerializable()
class SlotItem {

  SlotItem({this.dayOfWeek, this.startTime, this.endTime});

  factory SlotItem.fromJson(Map<String, dynamic> json) =>
      _$SlotItemFromJson(json);
  @JsonKey(name: 'day_of_week')
  final String? dayOfWeek;
  @JsonKey(name: 'start_time')
  final String? startTime;
  @JsonKey(name: 'end_time')
  final String? endTime;

  Map<String, dynamic> toJson() => _$SlotItemToJson(this);
}

@JsonSerializable()
class AddSlotsResponseModel {

  AddSlotsResponseModel({this.status, this.message, this.data});

  factory AddSlotsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddSlotsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<AddSlotData>? data;
}

@JsonSerializable()
class AddSlotData {

  AddSlotData({
    this.id,
    this.staffId,
    this.dayOfWeek,
    this.startTime,
    this.endTime,
    this.isAvailable,
    this.createdAt,
    this.updatedAt,
  });

  factory AddSlotData.fromJson(Map<String, dynamic> json) =>
      _$AddSlotDataFromJson(json);
  final int? id;
  @JsonKey(name: 'staff_id')
  final int? staffId;
  @JsonKey(name: 'day_of_week')
  final String? dayOfWeek;
  @JsonKey(name: 'start_time')
  final String? startTime;
  @JsonKey(name: 'end_time')
  final String? endTime;
  @JsonKey(name: 'is_available')
  final dynamic isAvailable;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
}
