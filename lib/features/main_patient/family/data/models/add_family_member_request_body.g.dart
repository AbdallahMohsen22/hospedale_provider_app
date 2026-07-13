// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_family_member_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddFamilyMemberRequestBody _$AddFamilyMemberRequestBodyFromJson(
        Map<String, dynamic> json) =>
    AddFamilyMemberRequestBody(
      fullName: json['full_name'] as String,
      relationship: json['relationship'] as String,
      dateOfBirth: json['date_of_birth'] as String,
      gender: json['gender'] as String,
      phone: json['phone'] as String,
      bloodType: json['blood_type'] as String,
      allergies: json['allergies'] as String,
      nationalId: json['national_id'] as String,
      relation: json['relation'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$AddFamilyMemberRequestBodyToJson(
        AddFamilyMemberRequestBody instance) =>
    <String, dynamic>{
      'full_name': instance.fullName,
      'relationship': instance.relationship,
      'date_of_birth': instance.dateOfBirth,
      'gender': instance.gender,
      'phone': instance.phone,
      'blood_type': instance.bloodType,
      'allergies': instance.allergies,
      'national_id': instance.nationalId,
      'relation': instance.relation,
      'notes': instance.notes,
    };
