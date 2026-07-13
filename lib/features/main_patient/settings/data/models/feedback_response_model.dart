import 'package:json_annotation/json_annotation.dart';

part 'feedback_response_model.g.dart';

@JsonSerializable()
class FeedbackResponseModel {

  FeedbackResponseModel({this.status, this.message, this.data});

  factory FeedbackResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FeedbackResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<FeedbackModel>? data;
}

@JsonSerializable()
class SubmitFeedbackResponseModel {

  SubmitFeedbackResponseModel({this.status, this.message, this.data});

  factory SubmitFeedbackResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubmitFeedbackResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final FeedbackModel? data;
}

@JsonSerializable()
class FeedbackModel {

  FeedbackModel({
    this.id,
    this.type,
    this.visitId,
    this.patientId,
    this.staffId,
    this.rating,
    this.comment,
    this.wouldRecommend,
    this.createdAt,
    this.updatedAt,
  });

  factory FeedbackModel.fromJson(Map<String, dynamic> json) =>
      _$FeedbackModelFromJson(json);
  final int? id;
  final String? type;
  @JsonKey(name: 'visit_id')
  final int? visitId;
  @JsonKey(name: 'patient_id')
  final int? patientId;
  @JsonKey(name: 'staff_id')
  final int? staffId;
  final dynamic rating;
  final String? comment;
  @JsonKey(name: 'would_recommend')
  final bool? wouldRecommend;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  
  int get ratingInt {
    if (rating is int) return rating;
    if (rating is String) return int.tryParse(rating) ?? 0;
    return 0;
  }
}
