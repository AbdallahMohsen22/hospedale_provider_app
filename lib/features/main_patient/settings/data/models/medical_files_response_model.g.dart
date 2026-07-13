// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_files_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MedicalFilesResponseModel _$MedicalFilesResponseModelFromJson(
        Map<String, dynamic> json) =>
    MedicalFilesResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => MedicalFileData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MedicalFilesResponseModelToJson(
        MedicalFilesResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

SingleMedicalFileResponseModel _$SingleMedicalFileResponseModelFromJson(
        Map<String, dynamic> json) =>
    SingleMedicalFileResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : MedicalFileData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SingleMedicalFileResponseModelToJson(
        SingleMedicalFileResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

MedicalFileData _$MedicalFileDataFromJson(Map<String, dynamic> json) =>
    MedicalFileData(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      category: json['category'] as String?,
      description: json['description'] as String?,
      fileUrl: json['file_url'] as String?,
      fileSize: json['file_size'] as String?,
      uploadedAt: json['uploaded_at'] as String?,
    );

Map<String, dynamic> _$MedicalFileDataToJson(MedicalFileData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'category': instance.category,
      'description': instance.description,
      'file_url': instance.fileUrl,
      'file_size': instance.fileSize,
      'uploaded_at': instance.uploadedAt,
    };
