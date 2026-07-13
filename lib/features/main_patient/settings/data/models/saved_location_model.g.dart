// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedLocationsResponseModel _$SavedLocationsResponseModelFromJson(
        Map<String, dynamic> json) =>
    SavedLocationsResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SavedLocationData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SavedLocationsResponseModelToJson(
        SavedLocationsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

AddSavedLocationResponseModel _$AddSavedLocationResponseModelFromJson(
        Map<String, dynamic> json) =>
    AddSavedLocationResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : SavedLocationData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddSavedLocationResponseModelToJson(
        AddSavedLocationResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

SavedLocationData _$SavedLocationDataFromJson(Map<String, dynamic> json) =>
    SavedLocationData(
      id: (json['id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      label: json['label'] as String?,
      address: json['address'] as String?,
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      isDefault: SavedLocationData._boolFromIntOrBool(json['is_default']),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$SavedLocationDataToJson(SavedLocationData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'label': instance.label,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'is_default': SavedLocationData._boolToIntOrBool(instance.isDefault),
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
