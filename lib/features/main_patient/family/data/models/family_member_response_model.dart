import 'package:json_annotation/json_annotation.dart';

part 'family_member_response_model.g.dart';

@JsonSerializable()
class BaseResponseModel {
  BaseResponseModel({this.status, this.message});

  factory BaseResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BaseResponseModelFromJson(json);
  final bool? status;
  final String? message;
}

@JsonSerializable()
class FamilyMemberResponseModel {
  FamilyMemberResponseModel({this.status, this.message, this.data});

  factory FamilyMemberResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FamilyMemberResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<FamilyMemberData>? data;
}

@JsonSerializable()
class AddFamilyMemberResponseModel {
  AddFamilyMemberResponseModel({this.status, this.message, this.data});

  factory AddFamilyMemberResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddFamilyMemberResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final FamilyMemberData? data;
}

@JsonSerializable()
class FamilyMemberData {
  FamilyMemberData({
    this.id,
    this.fullName,
    this.dateOfBirth,
    this.age,
    this.gender,
    this.relationship,
    this.phone,
    this.bloodType,
    this.allergies,
    this.notes,
    this.nationalId,
    this.idNumber,
  });

  factory FamilyMemberData.fromJson(Map<String, dynamic> json) =>
      _$FamilyMemberDataFromJson(json);
  final int? id;
  @JsonKey(name: 'full_name')
  final String? fullName;
  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;
  final int? age;
  final String? gender;
  final String? relationship;
  final String? phone;
  @JsonKey(name: 'blood_type')
  final String? bloodType;
  final String? allergies;
  final String? notes;
  @JsonKey(name: 'national_id')
  final String? nationalId;
  @JsonKey(name: 'id_number')
  final String? idNumber;
}
