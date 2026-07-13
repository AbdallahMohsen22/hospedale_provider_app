// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_report_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisitReportResponseModel _$VisitReportResponseModelFromJson(
        Map<String, dynamic> json) =>
    VisitReportResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : VisitReportData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VisitReportResponseModelToJson(
        VisitReportResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

VisitReportData _$VisitReportDataFromJson(Map<String, dynamic> json) =>
    VisitReportData(
      reportId: (json['report_id'] as num?)?.toInt(),
      medicationsCount: (json['medications_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$VisitReportDataToJson(VisitReportData instance) =>
    <String, dynamic>{
      'report_id': instance.reportId,
      'medications_count': instance.medicationsCount,
    };
