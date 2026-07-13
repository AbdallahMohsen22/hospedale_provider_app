// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_data_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MedicalDataResponseModel _$MedicalDataResponseModelFromJson(
        Map<String, dynamic> json) =>
    MedicalDataResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => MedicalData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MedicalDataResponseModelToJson(
        MedicalDataResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

MedicalData _$MedicalDataFromJson(Map<String, dynamic> json) => MedicalData(
      name: json['name'] as String?,
      normal: json['normal'] as String?,
      high: json['high'] as String?,
      low: json['low'] as String?,
      unit: json['unit'] as String?,
      value: json['value'],
      status: json['status'] as String?,
      recordedAt: json['recorded_at'] as String?,
    );

Map<String, dynamic> _$MedicalDataToJson(MedicalData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'normal': instance.normal,
      'high': instance.high,
      'low': instance.low,
      'unit': instance.unit,
      'value': instance.value,
      'status': instance.status,
      'recorded_at': instance.recordedAt,
    };
