// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeedbackResponseModel _$FeedbackResponseModelFromJson(
        Map<String, dynamic> json) =>
    FeedbackResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => FeedbackModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FeedbackResponseModelToJson(
        FeedbackResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

SubmitFeedbackResponseModel _$SubmitFeedbackResponseModelFromJson(
        Map<String, dynamic> json) =>
    SubmitFeedbackResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : FeedbackModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubmitFeedbackResponseModelToJson(
        SubmitFeedbackResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

FeedbackModel _$FeedbackModelFromJson(Map<String, dynamic> json) =>
    FeedbackModel(
      id: (json['id'] as num?)?.toInt(),
      type: json['type'] as String?,
      visitId: (json['visit_id'] as num?)?.toInt(),
      patientId: (json['patient_id'] as num?)?.toInt(),
      staffId: (json['staff_id'] as num?)?.toInt(),
      rating: json['rating'],
      comment: json['comment'] as String?,
      wouldRecommend: json['would_recommend'] as bool?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$FeedbackModelToJson(FeedbackModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'visit_id': instance.visitId,
      'patient_id': instance.patientId,
      'staff_id': instance.staffId,
      'rating': instance.rating,
      'comment': instance.comment,
      'would_recommend': instance.wouldRecommend,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
