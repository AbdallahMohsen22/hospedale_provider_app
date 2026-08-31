// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nurse_dashboard_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NurseDashboardStatsResponseModel _$NurseDashboardStatsResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseDashboardStatsResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseDashboardStatsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseDashboardStatsResponseModelToJson(
  NurseDashboardStatsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseDashboardStatsData _$NurseDashboardStatsDataFromJson(
  Map<String, dynamic> json,
) => NurseDashboardStatsData(
  nurseName: json['nurse_name'] as String?,
  nurseRole: json['nurse_role'] as String?,
  waitingPatientsCount: (json['waiting_patients_count'] as num?)?.toInt(),
  todayVisitsCount: (json['today_visits_count'] as num?)?.toInt(),
  completedVisitsCount: (json['completed_visits_count'] as num?)?.toInt(),
  activePatientsCount: (json['active_patients_count'] as num?)?.toInt(),
  patientFilesCount: (json['patient_files_count'] as num?)?.toInt(),
  criticalCount: (json['critical_count'] as num?)?.toInt(),
  completedCount: (json['completed_count'] as num?)?.toInt(),
  pendingReportsCount: (json['pending_reports_count'] as num?)?.toInt(),
  urgentAlertsCount: (json['urgent_alerts_count'] as num?)?.toInt(),
  tiles: (json['tiles'] as List<dynamic>?)
      ?.map((e) => NurseDashboardTile.fromJson(e as Map<String, dynamic>))
      .toList(),
  bottomMetrics: (json['bottom_metrics'] as List<dynamic>?)
      ?.map((e) => NurseDashboardMetric.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextVisit: json['next_visit'],
);

Map<String, dynamic> _$NurseDashboardStatsDataToJson(
  NurseDashboardStatsData instance,
) => <String, dynamic>{
  'nurse_name': instance.nurseName,
  'nurse_role': instance.nurseRole,
  'waiting_patients_count': instance.waitingPatientsCount,
  'today_visits_count': instance.todayVisitsCount,
  'completed_visits_count': instance.completedVisitsCount,
  'active_patients_count': instance.activePatientsCount,
  'patient_files_count': instance.patientFilesCount,
  'critical_count': instance.criticalCount,
  'completed_count': instance.completedCount,
  'pending_reports_count': instance.pendingReportsCount,
  'urgent_alerts_count': instance.urgentAlertsCount,
  'tiles': instance.tiles,
  'bottom_metrics': instance.bottomMetrics,
  'next_visit': instance.nextVisit,
};

NurseDashboardTile _$NurseDashboardTileFromJson(Map<String, dynamic> json) =>
    NurseDashboardTile(
      key: json['key'] as String?,
      title: json['title'] as String?,
      subtitle: json['subtitle'] as String?,
      count: (json['count'] as num?)?.toInt(),
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$NurseDashboardTileToJson(NurseDashboardTile instance) =>
    <String, dynamic>{
      'key': instance.key,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'count': instance.count,
      'icon': instance.icon,
    };

NurseDashboardMetric _$NurseDashboardMetricFromJson(
  Map<String, dynamic> json,
) => NurseDashboardMetric(
  key: json['key'] as String?,
  label: json['label'] as String?,
  count: (json['count'] as num?)?.toInt(),
  variant: json['variant'] as String?,
);

Map<String, dynamic> _$NurseDashboardMetricToJson(
  NurseDashboardMetric instance,
) => <String, dynamic>{
  'key': instance.key,
  'label': instance.label,
  'count': instance.count,
  'variant': instance.variant,
};
