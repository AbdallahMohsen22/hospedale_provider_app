// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allergy_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllergyModel _$AllergyModelFromJson(Map<String, dynamic> json) => AllergyModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      category: json['category'] as String?,
      description: json['description'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      pivot: json['pivot'] == null
          ? null
          : AllergyPivotModel.fromJson(json['pivot'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AllergyModelToJson(AllergyModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'description': instance.description,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'pivot': instance.pivot,
    };

AllergyPivotModel _$AllergyPivotModelFromJson(Map<String, dynamic> json) =>
    AllergyPivotModel(
      patientId: (json['patient_id'] as num?)?.toInt(),
      allergyId: (json['allergy_id'] as num?)?.toInt(),
      severity: json['severity'] as String?,
      reaction: json['reaction'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$AllergyPivotModelToJson(AllergyPivotModel instance) =>
    <String, dynamic>{
      'patient_id': instance.patientId,
      'allergy_id': instance.allergyId,
      'severity': instance.severity,
      'reaction': instance.reaction,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

AllergyResponse _$AllergyResponseFromJson(Map<String, dynamic> json) =>
    AllergyResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => AllergyModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllergyResponseToJson(AllergyResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

GeneralAllergyResponse _$GeneralAllergyResponseFromJson(
        Map<String, dynamic> json) =>
    GeneralAllergyResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$GeneralAllergyResponseToJson(
        GeneralAllergyResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
