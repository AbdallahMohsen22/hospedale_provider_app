import 'package:json_annotation/json_annotation.dart';

part 'doctor_home_response_model.g.dart';

@JsonSerializable()
class DoctorStatusResponseModel {

  DoctorStatusResponseModel({this.status, this.message, this.data});

  factory DoctorStatusResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorStatusResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final DoctorStatusData? data;
}

@JsonSerializable()
class DoctorStatusData {

  DoctorStatusData({this.availabilityStatus});

  factory DoctorStatusData.fromJson(Map<String, dynamic> json) =>
      _$DoctorStatusDataFromJson(json);
  @JsonKey(name: 'availability_status')
  final String? availabilityStatus;
}

@JsonSerializable()
class DoctorStatisticsResponseModel {

  DoctorStatisticsResponseModel({this.status, this.message, this.data});

  factory DoctorStatisticsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorStatisticsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final DoctorStatisticsData? data;
}

@JsonSerializable()
class DoctorStatisticsData {

  DoctorStatisticsData({
    this.totalVisitsCompleted,
    this.todayCompleted,
    this.todayTotal,
    this.todayGoalPercentage,
  });

  factory DoctorStatisticsData.fromJson(Map<String, dynamic> json) =>
      _$DoctorStatisticsDataFromJson(json);
  @JsonKey(name: 'total_visits_completed')
  final int? totalVisitsCompleted;
  @JsonKey(name: 'today_completed')
  final int? todayCompleted;
  @JsonKey(name: 'today_total')
  final int? todayTotal;
  @JsonKey(name: 'today_goal_percentage')
  final double? todayGoalPercentage;
}
