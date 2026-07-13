import 'package:json_annotation/json_annotation.dart';

part 'visit_report_response_model.g.dart';

@JsonSerializable()
class VisitReportResponseModel {

  VisitReportResponseModel({this.status, this.message, this.data});

  factory VisitReportResponseModel.fromJson(Map<String, dynamic> json) =>
      _$VisitReportResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final VisitReportData? data;

  Map<String, dynamic> toJson() => _$VisitReportResponseModelToJson(this);
}

@JsonSerializable()
class VisitReportData {

  VisitReportData({this.reportId, this.medicationsCount});

  factory VisitReportData.fromJson(Map<String, dynamic> json) =>
      _$VisitReportDataFromJson(json);
  @JsonKey(name: 'report_id')
  final int? reportId;
  @JsonKey(name: 'medications_count')
  final int? medicationsCount;

  Map<String, dynamic> toJson() => _$VisitReportDataToJson(this);
}
