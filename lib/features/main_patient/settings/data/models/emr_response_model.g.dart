// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emr_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmrResponseModel _$EmrResponseModelFromJson(Map<String, dynamic> json) =>
    EmrResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => EmrRecord.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EmrResponseModelToJson(EmrResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

EmrRecord _$EmrRecordFromJson(Map<String, dynamic> json) => EmrRecord(
      id: (json['id'] as num?)?.toInt(),
      visitId: (json['visit_id'] as num?)?.toInt(),
      resourceType: json['resource_type'] as String?,
      display: json['display'] as String?,
      data: json['data'] as Map<String, dynamic>?,
      isSigned: json['is_signed'] as bool?,
      signedAt: json['signed_at'] as String?,
      createdAt: json['created_at'] as String?,
      doctor: json['doctor'] == null
          ? null
          : EmrDoctor.fromJson(json['doctor'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EmrRecordToJson(EmrRecord instance) => <String, dynamic>{
      'id': instance.id,
      'visit_id': instance.visitId,
      'resource_type': instance.resourceType,
      'display': instance.display,
      'data': instance.data,
      'is_signed': instance.isSigned,
      'signed_at': instance.signedAt,
      'created_at': instance.createdAt,
      'doctor': instance.doctor,
    };

EmrDoctor _$EmrDoctorFromJson(Map<String, dynamic> json) => EmrDoctor(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$EmrDoctorToJson(EmrDoctor instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'avatar': instance.avatar,
    };
