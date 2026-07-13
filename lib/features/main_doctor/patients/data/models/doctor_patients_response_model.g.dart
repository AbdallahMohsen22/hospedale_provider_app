// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_patients_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorPatientsResponseModel _$DoctorPatientsResponseModelFromJson(
        Map<String, dynamic> json) =>
    DoctorPatientsResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map(
              (e) => DoctorPatientListItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DoctorPatientsResponseModelToJson(
        DoctorPatientsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

DoctorPatientListItem _$DoctorPatientListItemFromJson(
        Map<String, dynamic> json) =>
    DoctorPatientListItem(
      id: (json['id'] as num?)?.toInt(),
      fullName: json['full_name'] as String?,
      phone: json['phone'] as String?,
      age: (json['age'] as num?)?.toInt(),
      gender: json['gender'] as String?,
      bloodType: json['blood_type'] as String?,
      totalVisits: (json['total_visits'] as num?)?.toInt(),
      lastVisit: json['last_visit'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
    );

Map<String, dynamic> _$DoctorPatientListItemToJson(
        DoctorPatientListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'phone': instance.phone,
      'age': instance.age,
      'gender': instance.gender,
      'blood_type': instance.bloodType,
      'total_visits': instance.totalVisits,
      'last_visit': instance.lastVisit,
      'date_of_birth': instance.dateOfBirth,
    };

DoctorPatientProfileResponseModel _$DoctorPatientProfileResponseModelFromJson(
        Map<String, dynamic> json) =>
    DoctorPatientProfileResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DoctorPatientProfileData.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DoctorPatientProfileResponseModelToJson(
        DoctorPatientProfileResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

DoctorPatientProfileData _$DoctorPatientProfileDataFromJson(
        Map<String, dynamic> json) =>
    DoctorPatientProfileData(
      patient: json['patient'] == null
          ? null
          : DoctorPatientDetail.fromJson(
              json['patient'] as Map<String, dynamic>),
      visits: (json['visits'] as List<dynamic>?)
          ?.map((e) => DoctorPatientVisit.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DoctorPatientProfileDataToJson(
        DoctorPatientProfileData instance) =>
    <String, dynamic>{
      'patient': instance.patient,
      'visits': instance.visits,
    };

DoctorPatientDetail _$DoctorPatientDetailFromJson(Map<String, dynamic> json) =>
    DoctorPatientDetail(
      id: (json['id'] as num?)?.toInt(),
      fullName: json['full_name'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      age: (json['age'] as num?)?.toInt(),
      gender: json['gender'] as String?,
      phone: json['phone'] as String?,
      bloodType: json['blood_type'] as String?,
      address: json['address'] as String?,
      allergies: json['allergies'] as List<dynamic>?,
    );

Map<String, dynamic> _$DoctorPatientDetailToJson(
        DoctorPatientDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'date_of_birth': instance.dateOfBirth,
      'age': instance.age,
      'gender': instance.gender,
      'phone': instance.phone,
      'blood_type': instance.bloodType,
      'address': instance.address,
      'allergies': instance.allergies,
    };

DoctorPatientVisit _$DoctorPatientVisitFromJson(Map<String, dynamic> json) =>
    DoctorPatientVisit(
      id: (json['id'] as num?)?.toInt(),
      service: json['service'] as String?,
      status: json['status'] as String?,
      scheduledAt: json['scheduled_at'] as String?,
      completedAt: json['completed_at'] as String?,
    );

Map<String, dynamic> _$DoctorPatientVisitToJson(DoctorPatientVisit instance) =>
    <String, dynamic>{
      'id': instance.id,
      'service': instance.service,
      'status': instance.status,
      'scheduled_at': instance.scheduledAt,
      'completed_at': instance.completedAt,
    };
