import 'package:json_annotation/json_annotation.dart';

part 'doctor_patients_response_model.g.dart';

@JsonSerializable()
class DoctorPatientsResponseModel {

  DoctorPatientsResponseModel({this.status, this.message, this.data});

  factory DoctorPatientsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorPatientsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<DoctorPatientListItem>? data;
}

@JsonSerializable()
class DoctorPatientListItem {

  DoctorPatientListItem({
    this.id,
    this.fullName,
    this.phone,
    this.age,
    this.gender,
    this.bloodType,
    this.totalVisits,
    this.lastVisit,
    this.dateOfBirth,
  });

  factory DoctorPatientListItem.fromJson(Map<String, dynamic> json) =>
      _$DoctorPatientListItemFromJson(json);
  final int? id;
  @JsonKey(name: 'full_name')
  final String? fullName;
  final String? phone;
  final int? age;
  final String? gender;
  @JsonKey(name: 'blood_type')
  final String? bloodType;
  @JsonKey(name: 'total_visits')
  final int? totalVisits;
  @JsonKey(name: 'last_visit')
  final String? lastVisit;
  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;
}

@JsonSerializable()
class DoctorPatientProfileResponseModel {

  DoctorPatientProfileResponseModel({this.status, this.message, this.data});

  factory DoctorPatientProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorPatientProfileResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final DoctorPatientProfileData? data;
}

@JsonSerializable()
class DoctorPatientProfileData {

  DoctorPatientProfileData({this.patient, this.visits});

  factory DoctorPatientProfileData.fromJson(Map<String, dynamic> json) =>
      _$DoctorPatientProfileDataFromJson(json);
  final DoctorPatientDetail? patient;
  final List<DoctorPatientVisit>? visits;
}

@JsonSerializable()
class DoctorPatientDetail {

  DoctorPatientDetail({
    this.id,
    this.fullName,
    this.dateOfBirth,
    this.age,
    this.gender,
    this.phone,
    this.bloodType,
    this.address,
    this.allergies,
  });

  factory DoctorPatientDetail.fromJson(Map<String, dynamic> json) =>
      _$DoctorPatientDetailFromJson(json);
  final int? id;
  @JsonKey(name: 'full_name')
  final String? fullName;
  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;
  final int? age;
  final String? gender;
  final String? phone;
  @JsonKey(name: 'blood_type')
  final String? bloodType;
  final String? address;
  final List<dynamic>? allergies;
}

@JsonSerializable()
class DoctorPatientVisit {

  DoctorPatientVisit({
    this.id,
    this.service,
    this.status,
    this.scheduledAt,
    this.completedAt,
  });

  factory DoctorPatientVisit.fromJson(Map<String, dynamic> json) =>
      _$DoctorPatientVisitFromJson(json);
  final int? id;
  final String? service;
  final String? status;
  @JsonKey(name: 'scheduled_at')
  final String? scheduledAt;
  @JsonKey(name: 'completed_at')
  final String? completedAt;
}
