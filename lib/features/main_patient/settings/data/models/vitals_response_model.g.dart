// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vitals_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatientVitalsResponseModel _$PatientVitalsResponseModelFromJson(
        Map<String, dynamic> json) =>
    PatientVitalsResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => VitalSignModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : PaginationModel.fromJson(
              json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PatientVitalsResponseModelToJson(
        PatientVitalsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination?.toJson(),
    };

SingleVitalResponseModel _$SingleVitalResponseModelFromJson(
        Map<String, dynamic> json) =>
    SingleVitalResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : VitalSignModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SingleVitalResponseModelToJson(
        SingleVitalResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

VitalSignModel _$VitalSignModelFromJson(Map<String, dynamic> json) =>
    VitalSignModel(
      id: (json['id'] as num?)?.toInt(),
      temperature: (json['temperature'] as num?)?.toDouble(),
      bloodPressure: json['blood_pressure'] as String?,
      heartRate: json['heart_rate'],
      respiratoryRate: json['respiratory_rate'],
      spo2: json['spo2'],
      weight: json['weight'],
      bloodGlucose: json['blood_glucose'],
      painScore: json['pain_score'],
      painLabel: json['pain_label'] as String?,
      notes: json['notes'] as String?,
      recordedAt: json['recorded_at'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$VitalSignModelToJson(VitalSignModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'temperature': instance.temperature,
      'blood_pressure': instance.bloodPressure,
      'heart_rate': instance.heartRate,
      'respiratory_rate': instance.respiratoryRate,
      'spo2': instance.spo2,
      'weight': instance.weight,
      'blood_glucose': instance.bloodGlucose,
      'pain_score': instance.painScore,
      'pain_label': instance.painLabel,
      'notes': instance.notes,
      'recorded_at': instance.recordedAt,
      'created_at': instance.createdAt,
    };
