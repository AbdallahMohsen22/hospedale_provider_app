import 'package:json_annotation/json_annotation.dart';

part 'doctor_profile_response_model.g.dart';

@JsonSerializable()
class DoctorProfileResponseModel {
  DoctorProfileResponseModel({this.status, this.message, this.data});

  factory DoctorProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorProfileResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final DoctorProfileData? data;
}

@JsonSerializable()
class DoctorProfileData {
  DoctorProfileData({
    this.id,
    this.name,
    this.avatar,
    this.phone,
    this.specialization,
    this.credentials,
    this.bio,
    this.languages,
    this.yearsOfExperience,
    this.licenseNumber,
    this.totalVisits,
    this.reviewsCount,
    this.reviewsAvg,
    this.earnings,
    this.availabilityStatus,
    this.recentReviews,
  });

  factory DoctorProfileData.fromJson(Map<String, dynamic> json) =>
      _$DoctorProfileDataFromJson(json);
  final int? id;
  final String? name;
  final String? avatar;
  final String? phone;
  final String? specialization;
  final String? credentials;
  final String? bio;
  final List<String>? languages;
  @JsonKey(name: 'years_of_experience')
  final int? yearsOfExperience;
  @JsonKey(name: 'license_number')
  final String? licenseNumber;
  @JsonKey(name: 'total_visits')
  final int? totalVisits;
  @JsonKey(name: 'reviews_count')
  final int? reviewsCount;
  @JsonKey(name: 'reviews_avg')
  final dynamic reviewsAvg;
  final dynamic earnings;
  @JsonKey(name: 'availability_status')
  final String? availabilityStatus;
  @JsonKey(name: 'recent_reviews')
  final List<RecentReview>? recentReviews;
}

@JsonSerializable()
class RecentReview {
  RecentReview({
    this.rating,
    this.comment,
    this.patientName,
    this.createdAt,
  });

  factory RecentReview.fromJson(Map<String, dynamic> json) =>
      _$RecentReviewFromJson(json);

  final int? rating;
  final String? comment;
  @JsonKey(name: 'patient_name')
  final String? patientName;
  @JsonKey(name: 'created_at')
  final String? createdAt;
}
