// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_member_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseResponseModel _$BaseResponseModelFromJson(Map<String, dynamic> json) =>
    BaseResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$BaseResponseModelToJson(BaseResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };

FamilyMemberResponseModel _$FamilyMemberResponseModelFromJson(
        Map<String, dynamic> json) =>
    FamilyMemberResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => FamilyMemberData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FamilyMemberResponseModelToJson(
        FamilyMemberResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

AddFamilyMemberResponseModel _$AddFamilyMemberResponseModelFromJson(
        Map<String, dynamic> json) =>
    AddFamilyMemberResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : FamilyMemberData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddFamilyMemberResponseModelToJson(
        AddFamilyMemberResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

FamilyMemberData _$FamilyMemberDataFromJson(Map<String, dynamic> json) =>
    FamilyMemberData(
      id: (json['id'] as num?)?.toInt(),
      fullName: json['full_name'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      age: (json['age'] as num?)?.toInt(),
      gender: json['gender'] as String?,
      relationship: json['relationship'] as String?,
      phone: json['phone'] as String?,
      bloodType: json['blood_type'] as String?,
      allergies: json['allergies'] as String?,
      notes: json['notes'] as String?,
      nationalId: json['national_id'] as String?,
      idNumber: json['id_number'] as String?,
    );

Map<String, dynamic> _$FamilyMemberDataToJson(FamilyMemberData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'date_of_birth': instance.dateOfBirth,
      'age': instance.age,
      'gender': instance.gender,
      'relationship': instance.relationship,
      'phone': instance.phone,
      'blood_type': instance.bloodType,
      'allergies': instance.allergies,
      'notes': instance.notes,
      'national_id': instance.nationalId,
      'id_number': instance.idNumber,
    };
