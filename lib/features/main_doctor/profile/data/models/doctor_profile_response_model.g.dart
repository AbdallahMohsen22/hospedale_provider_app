// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_profile_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorProfileResponseModel _$DoctorProfileResponseModelFromJson(
  Map<String, dynamic> json,
) => DoctorProfileResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : DoctorProfileData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DoctorProfileResponseModelToJson(
  DoctorProfileResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

DoctorProfileData _$DoctorProfileDataFromJson(Map<String, dynamic> json) =>
    DoctorProfileData(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      avatar: json['avatar'] as String?,
      phone: json['phone'] as String?,
      specialization: json['specialization'] as String?,
      credentials: json['credentials'] as String?,
      bio: json['bio'] as String?,
      languages: (json['languages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      yearsOfExperience: (json['years_of_experience'] as num?)?.toInt(),
      licenseNumber: json['license_number'] as String?,
      totalVisits: (json['total_visits'] as num?)?.toInt(),
      reviewsCount: (json['reviews_count'] as num?)?.toInt(),
      reviewsAvg: json['reviews_avg'],
      earnings: json['earnings'],
      availabilityStatus: json['availability_status'] as String?,
      recentReviews: (json['recent_reviews'] as List<dynamic>?)
          ?.map((e) => RecentReview.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DoctorProfileDataToJson(DoctorProfileData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'avatar': instance.avatar,
      'phone': instance.phone,
      'specialization': instance.specialization,
      'credentials': instance.credentials,
      'bio': instance.bio,
      'languages': instance.languages,
      'years_of_experience': instance.yearsOfExperience,
      'license_number': instance.licenseNumber,
      'total_visits': instance.totalVisits,
      'reviews_count': instance.reviewsCount,
      'reviews_avg': instance.reviewsAvg,
      'earnings': instance.earnings,
      'availability_status': instance.availabilityStatus,
      'recent_reviews': instance.recentReviews,
    };

RecentReview _$RecentReviewFromJson(Map<String, dynamic> json) => RecentReview(
  rating: (json['rating'] as num?)?.toInt(),
  comment: json['comment'] as String?,
  patientName: json['patient_name'] as String?,
  createdAt: json['created_at'] as String?,
);

Map<String, dynamic> _$RecentReviewToJson(RecentReview instance) =>
    <String, dynamic>{
      'rating': instance.rating,
      'comment': instance.comment,
      'patient_name': instance.patientName,
      'created_at': instance.createdAt,
    };
