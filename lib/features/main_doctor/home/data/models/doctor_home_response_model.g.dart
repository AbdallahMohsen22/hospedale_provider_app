// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_home_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorStatusResponseModel _$DoctorStatusResponseModelFromJson(
        Map<String, dynamic> json) =>
    DoctorStatusResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DoctorStatusData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DoctorStatusResponseModelToJson(
        DoctorStatusResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

DoctorStatusData _$DoctorStatusDataFromJson(Map<String, dynamic> json) =>
    DoctorStatusData(
      availabilityStatus: json['availability_status'] as String?,
    );

Map<String, dynamic> _$DoctorStatusDataToJson(DoctorStatusData instance) =>
    <String, dynamic>{
      'availability_status': instance.availabilityStatus,
    };

DoctorStatisticsResponseModel _$DoctorStatisticsResponseModelFromJson(
        Map<String, dynamic> json) =>
    DoctorStatisticsResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DoctorStatisticsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DoctorStatisticsResponseModelToJson(
        DoctorStatisticsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

DoctorStatisticsData _$DoctorStatisticsDataFromJson(
        Map<String, dynamic> json) =>
    DoctorStatisticsData(
      totalVisitsCompleted: (json['total_visits_completed'] as num?)?.toInt(),
      todayCompleted: (json['today_completed'] as num?)?.toInt(),
      todayTotal: (json['today_total'] as num?)?.toInt(),
      todayGoalPercentage: (json['today_goal_percentage'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$DoctorStatisticsDataToJson(
        DoctorStatisticsData instance) =>
    <String, dynamic>{
      'total_visits_completed': instance.totalVisitsCompleted,
      'today_completed': instance.todayCompleted,
      'today_total': instance.todayTotal,
      'today_goal_percentage': instance.todayGoalPercentage,
    };
