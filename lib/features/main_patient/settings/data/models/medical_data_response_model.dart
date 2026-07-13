import 'package:json_annotation/json_annotation.dart';

part 'medical_data_response_model.g.dart';

@JsonSerializable()
class MedicalDataResponseModel {

  MedicalDataResponseModel({this.status, this.message, this.data});

  factory MedicalDataResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MedicalDataResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<MedicalData>? data;

  Map<String, dynamic> toJson() => _$MedicalDataResponseModelToJson(this);
}

@JsonSerializable()
class MedicalData {

  MedicalData({
    this.name,
    this.normal,
    this.high,
    this.low,
    this.unit,
    this.value,
    this.status,
    this.recordedAt,
  });

  factory MedicalData.fromJson(Map<String, dynamic> json) =>
      _$MedicalDataFromJson(json);
  final String? name;
  final String? normal;
  final String? high;
  final String? low;
  final String? unit;
  final dynamic value;
  final String? status;
  @JsonKey(name: 'recorded_at')
  final String? recordedAt;

  Map<String, dynamic> toJson() => _$MedicalDataToJson(this);
}
