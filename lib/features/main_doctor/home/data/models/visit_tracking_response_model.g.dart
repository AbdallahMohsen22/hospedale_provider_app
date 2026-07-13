// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_tracking_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisitTrackingResponseModel _$VisitTrackingResponseModelFromJson(
        Map<String, dynamic> json) =>
    VisitTrackingResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : VisitTrackingData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VisitTrackingResponseModelToJson(
        VisitTrackingResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

VisitTrackingData _$VisitTrackingDataFromJson(Map<String, dynamic> json) =>
    VisitTrackingData(
      visitId: (json['visit_id'] as num?)?.toInt(),
      providerLat: json['provider_lat'] as String?,
      providerLng: json['provider_lng'] as String?,
      patientAddress: json['patient_address'] == null
          ? null
          : AddressModel.fromJson(
              json['patient_address'] as Map<String, dynamic>),
      status: json['status'] as String?,
      startedAt: json['started_at'] as String?,
      checkinAt: json['checkin_at'] as String?,
    );

Map<String, dynamic> _$VisitTrackingDataToJson(VisitTrackingData instance) =>
    <String, dynamic>{
      'visit_id': instance.visitId,
      'provider_lat': instance.providerLat,
      'provider_lng': instance.providerLng,
      'patient_address': instance.patientAddress,
      'status': instance.status,
      'started_at': instance.startedAt,
      'checkin_at': instance.checkinAt,
    };

VisitArriveResponseModel _$VisitArriveResponseModelFromJson(
        Map<String, dynamic> json) =>
    VisitArriveResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : VisitArriveData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VisitArriveResponseModelToJson(
        VisitArriveResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

VisitArriveData _$VisitArriveDataFromJson(Map<String, dynamic> json) =>
    VisitArriveData(
      status: json['status'] as String?,
      checkinAt: json['checkin_at'] as String?,
    );

Map<String, dynamic> _$VisitArriveDataToJson(VisitArriveData instance) =>
    <String, dynamic>{
      'status': instance.status,
      'checkin_at': instance.checkinAt,
    };

VisitStartResponseModel _$VisitStartResponseModelFromJson(
        Map<String, dynamic> json) =>
    VisitStartResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : VisitStartData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VisitStartResponseModelToJson(
        VisitStartResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

VisitStartData _$VisitStartDataFromJson(Map<String, dynamic> json) =>
    VisitStartData(
      status: json['status'] as String?,
      startedAt: json['started_at'] as String?,
    );

Map<String, dynamic> _$VisitStartDataToJson(VisitStartData instance) =>
    <String, dynamic>{
      'status': instance.status,
      'started_at': instance.startedAt,
    };

VisitCompleteResponseModel _$VisitCompleteResponseModelFromJson(
        Map<String, dynamic> json) =>
    VisitCompleteResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : VisitCompleteData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VisitCompleteResponseModelToJson(
        VisitCompleteResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

VisitCompleteData _$VisitCompleteDataFromJson(Map<String, dynamic> json) =>
    VisitCompleteData(
      status: json['status'] as String?,
      completedAt: json['completed_at'] as String?,
    );

Map<String, dynamic> _$VisitCompleteDataToJson(VisitCompleteData instance) =>
    <String, dynamic>{
      'status': instance.status,
      'completed_at': instance.completedAt,
    };
