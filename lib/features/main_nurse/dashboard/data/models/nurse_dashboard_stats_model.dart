import 'package:json_annotation/json_annotation.dart';

part 'nurse_dashboard_stats_model.g.dart';

@JsonSerializable()
class NurseDashboardStatsResponseModel {
  NurseDashboardStatsResponseModel({this.status, this.message, this.data});

  factory NurseDashboardStatsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$NurseDashboardStatsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseDashboardStatsData? data;
}

/// Field names match the live GET /nurse/dashboard-stats response exactly.
/// The backend already drives the 3 nav cards and 2 bottom stat chips via
/// [tiles]/[bottomMetrics] (title/subtitle/icon/variant included) - the view
/// renders those dynamically rather than hardcoding labels client-side, so
/// new tiles the backend adds later show up automatically. The remaining
/// standalone counts (pending reports, urgent alerts, active patients,
/// patient files, completed visits) have no tile/metric of their own, so
/// the view surfaces them as an extra row of chips built client-side.
@JsonSerializable()
class NurseDashboardStatsData {
  NurseDashboardStatsData({
    this.nurseName,
    this.nurseRole,
    this.waitingPatientsCount,
    this.todayVisitsCount,
    this.completedVisitsCount,
    this.activePatientsCount,
    this.patientFilesCount,
    this.criticalCount,
    this.completedCount,
    this.pendingReportsCount,
    this.urgentAlertsCount,
    this.tiles,
    this.bottomMetrics,
    this.nextVisit,
  });

  factory NurseDashboardStatsData.fromJson(Map<String, dynamic> json) =>
      _$NurseDashboardStatsDataFromJson(json);
  @JsonKey(name: 'nurse_name')
  final String? nurseName;
  @JsonKey(name: 'nurse_role')
  final String? nurseRole;
  @JsonKey(name: 'waiting_patients_count')
  final int? waitingPatientsCount;
  @JsonKey(name: 'today_visits_count')
  final int? todayVisitsCount;
  @JsonKey(name: 'completed_visits_count')
  final int? completedVisitsCount;
  @JsonKey(name: 'active_patients_count')
  final int? activePatientsCount;
  @JsonKey(name: 'patient_files_count')
  final int? patientFilesCount;
  @JsonKey(name: 'critical_count')
  final int? criticalCount;
  @JsonKey(name: 'completed_count')
  final int? completedCount;
  @JsonKey(name: 'pending_reports_count')
  final int? pendingReportsCount;
  @JsonKey(name: 'urgent_alerts_count')
  final int? urgentAlertsCount;
  final List<NurseDashboardTile>? tiles;
  @JsonKey(name: 'bottom_metrics')
  final List<NurseDashboardMetric>? bottomMetrics;
  // Shape not yet observed non-null in the API; kept dynamic and read
  // defensively so an unexpected structure never crashes the dashboard.
  @JsonKey(name: 'next_visit')
  final dynamic nextVisit;
}

@JsonSerializable()
class NurseDashboardTile {
  NurseDashboardTile({
    this.key,
    this.title,
    this.subtitle,
    this.count,
    this.icon,
  });

  factory NurseDashboardTile.fromJson(Map<String, dynamic> json) =>
      _$NurseDashboardTileFromJson(json);
  final String? key;
  final String? title;
  final String? subtitle;
  final int? count;
  final String? icon;
}

@JsonSerializable()
class NurseDashboardMetric {
  NurseDashboardMetric({this.key, this.label, this.count, this.variant});

  factory NurseDashboardMetric.fromJson(Map<String, dynamic> json) =>
      _$NurseDashboardMetricFromJson(json);
  final String? key;
  final String? label;
  final int? count;
  final String? variant;
}
