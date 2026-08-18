// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileResponseModel _$ProfileResponseModelFromJson(
        Map<String, dynamic> json) =>
    ProfileResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ProfileData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProfileResponseModelToJson(
        ProfileResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

ProfileData _$ProfileDataFromJson(Map<String, dynamic> json) => ProfileData(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      role: json['role'] as String?,
      status: json['status'] as String?,
      avatar: json['avatar'] as String?,
      bio: json['bio'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      gender: json['gender'] as String?,
      bloodType: json['blood_type'] as String?,
      chronicConditions: json['chronic_conditions'] as String?,
      idNumber: json['id_number'] as String?,
      identityStatus: json['identity_status'] as String?,
      identityDocument: json['identity_document'] as String?,
      identityRejectionReason: json['identity_rejection_reason'] as String?,
    );

Map<String, dynamic> _$ProfileDataToJson(ProfileData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'role': instance.role,
      'status': instance.status,
      'avatar': instance.avatar,
      'bio': instance.bio,
      'date_of_birth': instance.dateOfBirth,
      'gender': instance.gender,
      'blood_type': instance.bloodType,
      'chronic_conditions': instance.chronicConditions,
      'id_number': instance.idNumber,
      'identity_status': instance.identityStatus,
      'identity_document': instance.identityDocument,
      'identity_rejection_reason': instance.identityRejectionReason,
    };
