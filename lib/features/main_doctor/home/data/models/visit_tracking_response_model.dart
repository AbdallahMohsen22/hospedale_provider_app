import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_details_response_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'visit_tracking_response_model.g.dart';

@JsonSerializable()
class VisitTrackingResponseModel {
  VisitTrackingResponseModel({this.status, this.message, this.data});

  factory VisitTrackingResponseModel.fromJson(Map<String, dynamic> json) =>
      _$VisitTrackingResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final VisitTrackingData? data;

  Map<String, dynamic> toJson() => _$VisitTrackingResponseModelToJson(this);
}

@JsonSerializable()
class VisitTrackingData {
  VisitTrackingData({
    this.visitId,
    this.providerLat,
    this.providerLng,
    this.patientAddress,
    this.status,
    this.startedAt,
    this.checkinAt,
  });

  factory VisitTrackingData.fromJson(Map<String, dynamic> json) =>
      _$VisitTrackingDataFromJson(json);
  @JsonKey(name: 'visit_id')
  final int? visitId;
  @JsonKey(name: 'provider_lat')
  final String? providerLat;
  @JsonKey(name: 'provider_lng')
  final String? providerLng;
  @JsonKey(name: 'patient_address')
  final AddressModel? patientAddress;
  final String? status;
  @JsonKey(name: 'started_at')
  final String? startedAt;
  @JsonKey(name: 'checkin_at')
  final String? checkinAt;

  Map<String, dynamic> toJson() => _$VisitTrackingDataToJson(this);
}

@JsonSerializable()
class VisitArriveResponseModel {
  VisitArriveResponseModel({this.status, this.message, this.data});

  factory VisitArriveResponseModel.fromJson(Map<String, dynamic> json) =>
      _$VisitArriveResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final VisitArriveData? data;

  Map<String, dynamic> toJson() => _$VisitArriveResponseModelToJson(this);
}

@JsonSerializable()
class VisitArriveData {
  VisitArriveData({this.status, this.checkinAt});

  factory VisitArriveData.fromJson(Map<String, dynamic> json) =>
      _$VisitArriveDataFromJson(json);
  final String? status;
  @JsonKey(name: 'checkin_at')
  final String? checkinAt;

  Map<String, dynamic> toJson() => _$VisitArriveDataToJson(this);
}

@JsonSerializable()
class VisitStartResponseModel {
  VisitStartResponseModel({this.status, this.message, this.data});

  factory VisitStartResponseModel.fromJson(Map<String, dynamic> json) =>
      _$VisitStartResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final VisitStartData? data;

  Map<String, dynamic> toJson() => _$VisitStartResponseModelToJson(this);
}

@JsonSerializable()
class VisitStartData {
  VisitStartData({this.status, this.startedAt});

  factory VisitStartData.fromJson(Map<String, dynamic> json) =>
      _$VisitStartDataFromJson(json);
  final String? status;
  @JsonKey(name: 'started_at')
  final String? startedAt;

  Map<String, dynamic> toJson() => _$VisitStartDataToJson(this);
}

@JsonSerializable()
class VisitCompleteResponseModel {
  VisitCompleteResponseModel({this.status, this.message, this.data});

  factory VisitCompleteResponseModel.fromJson(Map<String, dynamic> json) =>
      _$VisitCompleteResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final VisitCompleteData? data;

  Map<String, dynamic> toJson() => _$VisitCompleteResponseModelToJson(this);
}

@JsonSerializable()
class VisitCompleteData {
  VisitCompleteData({this.status, this.completedAt});

  factory VisitCompleteData.fromJson(Map<String, dynamic> json) =>
      _$VisitCompleteDataFromJson(json);
  final String? status;
  @JsonKey(name: 'completed_at')
  final String? completedAt;

  Map<String, dynamic> toJson() => _$VisitCompleteDataToJson(this);
}
