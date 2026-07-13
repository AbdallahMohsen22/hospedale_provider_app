// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_slots_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddSlotsRequestBody _$AddSlotsRequestBodyFromJson(Map<String, dynamic> json) =>
    AddSlotsRequestBody(
      slots: (json['slots'] as List<dynamic>?)
          ?.map((e) => SlotItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AddSlotsRequestBodyToJson(
        AddSlotsRequestBody instance) =>
    <String, dynamic>{
      'slots': instance.slots,
    };

SlotItem _$SlotItemFromJson(Map<String, dynamic> json) => SlotItem(
      dayOfWeek: json['day_of_week'] as String?,
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
    );

Map<String, dynamic> _$SlotItemToJson(SlotItem instance) => <String, dynamic>{
      'day_of_week': instance.dayOfWeek,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };

AddSlotsResponseModel _$AddSlotsResponseModelFromJson(
        Map<String, dynamic> json) =>
    AddSlotsResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => AddSlotData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AddSlotsResponseModelToJson(
        AddSlotsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

AddSlotData _$AddSlotDataFromJson(Map<String, dynamic> json) => AddSlotData(
      id: (json['id'] as num?)?.toInt(),
      staffId: (json['staff_id'] as num?)?.toInt(),
      dayOfWeek: json['day_of_week'] as String?,
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
      isAvailable: json['is_available'],
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$AddSlotDataToJson(AddSlotData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'staff_id': instance.staffId,
      'day_of_week': instance.dayOfWeek,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'is_available': instance.isAvailable,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
