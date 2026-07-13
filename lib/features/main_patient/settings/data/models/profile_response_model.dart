import 'package:json_annotation/json_annotation.dart';

part 'profile_response_model.g.dart';

@JsonSerializable()
class ProfileResponseModel {

  ProfileResponseModel({this.status, this.message, this.data});

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final ProfileData? data;

  Map<String, dynamic> toJson() => _$ProfileResponseModelToJson(this);
}

@JsonSerializable()
class ProfileData {

  ProfileData({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.role,
    this.status,
    this.avatar,
    this.bio,
    this.dateOfBirth,
    this.gender,
    this.bloodType,
    this.chronicConditions,
    this.idNumber,
    this.identityStatus,
    this.identityDocument,
    this.identityRejectionReason,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) =>
      _$ProfileDataFromJson(json);
  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? role;
  final String? status;
  final String? avatar;
  final String? bio;
  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;
  final String? gender;
  @JsonKey(name: 'blood_type')
  final String? bloodType;
  @JsonKey(name: 'chronic_conditions')
  final String? chronicConditions;
  @JsonKey(name: 'id_number')
  final String? idNumber;
  @JsonKey(name: 'identity_status')
  final String? identityStatus;
  @JsonKey(name: 'identity_document')
  final String? identityDocument;
  @JsonKey(name: 'identity_rejection_reason')
  final String? identityRejectionReason;

  Map<String, dynamic> toJson() => _$ProfileDataToJson(this);
}
