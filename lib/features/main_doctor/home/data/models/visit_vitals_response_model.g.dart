// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_vitals_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisitVitalsResponseModel _$VisitVitalsResponseModelFromJson(
        Map<String, dynamic> json) =>
    VisitVitalsResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : VisitVitalsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VisitVitalsResponseModelToJson(
        VisitVitalsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

VisitVitalsData _$VisitVitalsDataFromJson(Map<String, dynamic> json) =>
    VisitVitalsData(
      patientId: (json['patient_id'] as num?)?.toInt(),
      visitId: (json['visit_id'] as num?)?.toInt(),
      recordedBy: (json['recorded_by'] as num?)?.toInt(),
      temperature: json['temperature'],
      bloodPressure: json['blood_pressure'] as String?,
      heartRate: json['heart_rate'] as String?,
      spo2: (json['spo2'] as num?)?.toInt(),
      weight: (json['weight'] as num?)?.toInt(),
      bloodGlucose: (json['blood_glucose'] as num?)?.toInt(),
      painScore: json['pain_score'] as String?,
      notes: json['notes'] as String?,
      recordedAt: json['recorded_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$VisitVitalsDataToJson(VisitVitalsData instance) =>
    <String, dynamic>{
      'patient_id': instance.patientId,
      'visit_id': instance.visitId,
      'recorded_by': instance.recordedBy,
      'temperature': instance.temperature,
      'blood_pressure': instance.bloodPressure,
      'heart_rate': instance.heartRate,
      'spo2': instance.spo2,
      'weight': instance.weight,
      'blood_glucose': instance.bloodGlucose,
      'pain_score': instance.painScore,
      'notes': instance.notes,
      'recorded_at': instance.recordedAt,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'id': instance.id,
    };
