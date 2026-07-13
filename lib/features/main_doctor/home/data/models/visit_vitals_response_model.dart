import 'package:json_annotation/json_annotation.dart';

part 'visit_vitals_response_model.g.dart';

@JsonSerializable()
class VisitVitalsResponseModel {

  VisitVitalsResponseModel({this.status, this.message, this.data});

  factory VisitVitalsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$VisitVitalsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final VisitVitalsData? data;

  Map<String, dynamic> toJson() => _$VisitVitalsResponseModelToJson(this);
}

@JsonSerializable()
class VisitVitalsData {

  VisitVitalsData({
    this.patientId,
    this.visitId,
    this.recordedBy,
    this.temperature,
    this.bloodPressure,
    this.heartRate,
    this.spo2,
    this.weight,
    this.bloodGlucose,
    this.painScore,
    this.notes,
    this.recordedAt,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  factory VisitVitalsData.fromJson(Map<String, dynamic> json) =>
      _$VisitVitalsDataFromJson(json);
  @JsonKey(name: 'patient_id')
  final int? patientId;
  @JsonKey(name: 'visit_id')
  final int? visitId;
  @JsonKey(name: 'recorded_by')
  final int? recordedBy;
  final dynamic temperature;
  @JsonKey(name: 'blood_pressure')
  final String? bloodPressure;
  @JsonKey(name: 'heart_rate')
  final String? heartRate;
  final int? spo2;
  final int? weight;
  @JsonKey(name: 'blood_glucose')
  final int? bloodGlucose;
  @JsonKey(name: 'pain_score')
  final String? painScore;
  final String? notes;
  @JsonKey(name: 'recorded_at')
  final String? recordedAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  final int? id;

  Map<String, dynamic> toJson() => _$VisitVitalsDataToJson(this);
}
