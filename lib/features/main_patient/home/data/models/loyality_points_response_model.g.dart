// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loyality_points_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoyalityPointsResponseModel _$LoyalityPointsResponseModelFromJson(
        Map<String, dynamic> json) =>
    LoyalityPointsResponseModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : LoyalityPointsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoyalityPointsResponseModelToJson(
        LoyalityPointsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

LoyalityPointsData _$LoyalityPointsDataFromJson(Map<String, dynamic> json) =>
    LoyalityPointsData(
      loyalityPointsNumber: (json['loyality_points_number'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LoyalityPointsDataToJson(LoyalityPointsData instance) =>
    <String, dynamic>{
      'loyality_points_number': instance.loyalityPointsNumber,
    };
