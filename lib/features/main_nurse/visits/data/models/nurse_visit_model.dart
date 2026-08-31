import 'package:json_annotation/json_annotation.dart';

part 'nurse_visit_model.g.dart';

/// "Waiting Patients" - patient-level queue (department/status filters),
/// shaped after GET /api/v1/nurse/waiting-patients. Distinct from
/// [NurseVisitListItem], which is a single scheduled-visit instance.
@JsonSerializable()
class NurseWaitingPatientsResponseModel {
  NurseWaitingPatientsResponseModel({this.status, this.message, this.data});

  factory NurseWaitingPatientsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$NurseWaitingPatientsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<NurseWaitingPatientItem>? data;
}

@JsonSerializable()
class NurseWaitingPatientItem {
  NurseWaitingPatientItem({
    this.id,
    this.fullName,
    this.dateOfBirth,
    this.age,
    this.gender,
    this.lastVisitAt,
    this.serviceName,
    this.visitsCompleted,
    this.visitsTotal,
    this.status,
    this.department,
  });

  factory NurseWaitingPatientItem.fromJson(Map<String, dynamic> json) =>
      _$NurseWaitingPatientItemFromJson(json);
  final int? id;
  @JsonKey(name: 'full_name')
  final String? fullName;
  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;
  final int? age;
  final String? gender;
  @JsonKey(name: 'last_visit_at')
  final String? lastVisitAt;
  @JsonKey(name: 'service_name')
  final String? serviceName;
  @JsonKey(name: 'visits_completed')
  final int? visitsCompleted;
  @JsonKey(name: 'visits_total')
  final int? visitsTotal;
  final String? status;
  final String? department;
}

@JsonSerializable()
class NursePatientSearchResponseModel {
  NursePatientSearchResponseModel({this.status, this.message, this.data});

  factory NursePatientSearchResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$NursePatientSearchResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<NursePatientSearchItem>? data;
}

@JsonSerializable()
class NursePatientSearchItem {
  NursePatientSearchItem({
    this.id,
    this.fullName,
    this.phone,
    this.age,
    this.gender,
  });

  factory NursePatientSearchItem.fromJson(Map<String, dynamic> json) =>
      _$NursePatientSearchItemFromJson(json);
  final int? id;
  @JsonKey(name: 'full_name')
  final String? fullName;
  final String? phone;
  final int? age;
  final String? gender;
}

/// A single scheduled home visit, shaped after GET /api/v1/nurse/visits and
/// GET /api/v1/nurse/visits/{id}. Address is a plain string here (unlike the
/// doctor side's structured AddressModel) since that's how the nurse
/// visit-scheduling POST body sends it.
@JsonSerializable()
class NurseVisitsResponseModel {
  NurseVisitsResponseModel({this.status, this.message, this.data});

  factory NurseVisitsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseVisitsData? data;
}

/// GET /nurse/visits nests the actual list under `data.visits` (with a
/// `data.items` duplicate of the same array) alongside aggregate `metrics`/
/// `summary` and a `tabs` filter-chip descriptor - not a bare list.
@JsonSerializable()
class NurseVisitsData {
  NurseVisitsData({this.metrics, this.summary, this.tabs, this.visits});

  factory NurseVisitsData.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitsDataFromJson(json);
  final NurseVisitsMetrics? metrics;
  final NurseVisitsMetrics? summary;
  final List<NurseVisitsTab>? tabs;
  final List<NurseVisitListItem>? visits;
}

@JsonSerializable()
class NurseVisitsMetrics {
  NurseVisitsMetrics({
    this.totalVisits,
    this.completed,
    this.inProgress,
    this.remaining,
  });

  factory NurseVisitsMetrics.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitsMetricsFromJson(json);
  @JsonKey(name: 'total_visits')
  final int? totalVisits;
  final int? completed;
  @JsonKey(name: 'in_progress')
  final int? inProgress;
  final int? remaining;
}

@JsonSerializable()
class NurseVisitsTab {
  NurseVisitsTab({this.key, this.label, this.active, this.count});

  factory NurseVisitsTab.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitsTabFromJson(json);
  final String? key;
  final String? label;
  final bool? active;
  final int? count;
}

@JsonSerializable()
class NurseVisitListItem {
  NurseVisitListItem({
    this.id,
    this.patientId,
    this.patientName,
    this.patientPhone,
    this.serviceName,
    this.address,
    this.latitude,
    this.longitude,
    this.scheduledAt,
    this.status,
    this.priority,
    this.notes,
  });

  factory NurseVisitListItem.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitListItemFromJson(json);
  final int? id;
  @JsonKey(name: 'patient_id')
  final int? patientId;
  @JsonKey(name: 'patient_name')
  final String? patientName;
  @JsonKey(name: 'patient_phone')
  final String? patientPhone;
  @JsonKey(name: 'service_name')
  final String? serviceName;
  final dynamic address;
  final dynamic latitude;
  final dynamic longitude;
  @JsonKey(name: 'scheduled_at')
  final String? scheduledAt;
  final String? status;
  final String? priority;
  final String? notes;

  String? get addressText => address?.toString();
  String? get latitudeText => latitude?.toString();
  String? get longitudeText => longitude?.toString();
}

@JsonSerializable()
class NurseVisitDetailResponseModel {
  NurseVisitDetailResponseModel({this.status, this.message, this.data});

  factory NurseVisitDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitDetailResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseVisitListItem? data;
}

@JsonSerializable()
class NurseVisitTasksResponseModel {
  NurseVisitTasksResponseModel({this.status, this.message, this.data});

  factory NurseVisitTasksResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitTasksResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<NurseVisitTaskItem>? data;
}

@JsonSerializable()
class NurseVisitTaskItem {
  NurseVisitTaskItem({this.id, this.title, this.isCompleted});

  factory NurseVisitTaskItem.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitTaskItemFromJson(json);
  final dynamic id;
  final String? title;
  @JsonKey(name: 'is_completed')
  final bool? isCompleted;

  String get idText => id?.toString() ?? '';
}
