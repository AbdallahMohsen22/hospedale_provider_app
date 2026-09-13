import 'dart:convert';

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
    this.scheduledDate,
    this.scheduledTime,
    this.timeFormatted,
    this.status,
    this.priority,
    this.notes,
    this.appointmentMode,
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
  // GET /nurse/visits has no single ISO datetime field - it splits the
  // schedule across scheduled_date ("2026-08-31") and an already-formatted
  // 12-hour scheduled_time ("10:02 PM", duplicated as time_formatted).
  @JsonKey(name: 'scheduled_date')
  final String? scheduledDate;
  @JsonKey(name: 'scheduled_time')
  final String? scheduledTime;
  @JsonKey(name: 'time_formatted')
  final String? timeFormatted;
  final String? status;
  final String? priority;
  final String? notes;
  // 'online' vs in-person. Not yet confirmed on a live response for this
  // endpoint - mirrors the field name the patient booking endpoints use for
  // the same concept (see the Postman collection's POST /api/v1/appointments
  // body).
  @JsonKey(name: 'appointment_mode')
  final String? appointmentMode;

  bool get isOnlineConsultation => appointmentMode?.toLowerCase() == 'online';

  /// `address` comes back as either a plain string, or - inconsistently -
  /// a one-element list wrapping a JSON-encoded string of address parts
  /// (street/city/house_number/apartment_number/house_code). Both are
  /// normalized into one clean, human-readable line.
  String? get addressText {
    dynamic value = address;
    if (value is List) {
      if (value.isEmpty) return null;
      value = value.first;
    }
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty) return null;
      if (trimmed.startsWith('{')) {
        try {
          final parts = jsonDecode(trimmed) as Map<String, dynamic>;
          final ordered = [
            parts['house_number'],
            parts['apartment_number'],
            parts['street'],
            parts['city'],
            parts['house_code'],
          ];
          final joined = ordered
              .whereType<String>()
              .map((p) => p.trim())
              .where((p) => p.isNotEmpty)
              .join(', ');
          if (joined.isNotEmpty) return joined;
        } catch (_) {
          // Falls through to the raw string below.
        }
      }
      return trimmed;
    }
    if (value is Map) {
      final ordered = [
        value['house_number'],
        value['apartment_number'],
        value['street'],
        value['city'],
        value['house_code'],
      ];
      final joined = ordered
          .whereType<String>()
          .map((p) => p.trim())
          .where((p) => p.isNotEmpty)
          .join(', ');
      return joined.isNotEmpty ? joined : null;
    }
    return value?.toString();
  }

  String? get latitudeText => latitude?.toString();
  String? get longitudeText => longitude?.toString();

  /// Combines [scheduledDate] with the 12-hour [timeFormatted]/
  /// [scheduledTime] string into a real `DateTime`, for sorting and
  /// same-day filtering. Display should prefer the already-formatted
  /// [timeFormatted]/[scheduledTime] text directly over reformatting this.
  DateTime? get scheduledDateTime {
    if (scheduledDate == null) return null;
    final datePart = DateTime.tryParse(scheduledDate!);
    if (datePart == null) return null;
    final timeStr = (timeFormatted ?? scheduledTime)?.trim();
    if (timeStr == null || timeStr.isEmpty) return datePart;
    final match = RegExp(
      r'^(\d{1,2}):(\d{2})\s*([AaPp][Mm])$',
    ).firstMatch(timeStr);
    if (match == null) return datePart;
    var hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    final period = match.group(3)!.toUpperCase();
    if (period == 'PM' && hour != 12) hour += 12;
    if (period == 'AM' && hour == 12) hour = 0;
    return DateTime(datePart.year, datePart.month, datePart.day, hour, minute);
  }
}

/// GET /nurse/route and POST /nurse/route/optimize - shape not yet observed
/// live, so `stops` reuses the well-tested [NurseVisitListItem] fields
/// (id/patient_name/address/latitude/longitude/scheduled_at/status) that
/// GET /nurse/visits already returns, on the assumption the route endpoint
/// returns the same per-stop shape ordered for the day's route. Kept
/// available for the map/route screen to switch to once a real response is
/// logged; the map currently renders from the already-verified visits list.
@JsonSerializable()
class NurseRouteResponseModel {
  NurseRouteResponseModel({this.status, this.message, this.data});

  factory NurseRouteResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NurseRouteResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseRouteData? data;
}

@JsonSerializable()
class NurseRouteData {
  NurseRouteData({this.stops});

  factory NurseRouteData.fromJson(Map<String, dynamic> json) =>
      _$NurseRouteDataFromJson(json);
  final List<NurseVisitListItem>? stops;
}

@JsonSerializable()
class NurseVisitDetailResponseModel {
  NurseVisitDetailResponseModel({this.status, this.message, this.data});

  factory NurseVisitDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitDetailResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseVisitDetailData? data;
}

/// GET /nurse/visits/{id} - the "Visit Details 360" response. Nests the
/// patient's full clinical picture under `patient` (allergies, chronic
/// conditions, active care package) rather than the flat patient_name/
/// patient_phone fields the list endpoint uses - this is a distinct shape
/// from [NurseVisitListItem], not a variant of it.
@JsonSerializable()
class NurseVisitDetailData {
  NurseVisitDetailData({
    this.id,
    this.visitCode,
    this.patient,
    this.serviceName,
    this.scheduledDate,
    this.scheduledTime,
    this.status,
    this.latestVitals,
    this.tasks,
    this.prescribedMedications,
    this.appointmentMode,
  });

  factory NurseVisitDetailData.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitDetailDataFromJson(json);
  final int? id;
  @JsonKey(name: 'visit_code')
  final String? visitCode;
  final NurseVisitPatient? patient;
  @JsonKey(name: 'service_name')
  final String? serviceName;
  @JsonKey(name: 'scheduled_date')
  final String? scheduledDate;
  @JsonKey(name: 'scheduled_time')
  final String? scheduledTime;
  final String? status;
  @JsonKey(name: 'latest_vitals')
  final NurseVisitVitals? latestVitals;
  final List<NurseVisitTaskItem>? tasks;
  @JsonKey(name: 'prescribed_medications')
  final List<NurseVisitMedication>? prescribedMedications;
  // 'online' vs in-person. Not yet confirmed on a live response for this
  // endpoint - see the note on NurseVisitListItem.appointmentMode.
  @JsonKey(name: 'appointment_mode')
  final String? appointmentMode;

  bool get isOnlineConsultation => appointmentMode?.toLowerCase() == 'online';
}

@JsonSerializable()
class NurseVisitPatient {
  NurseVisitPatient({
    this.id,
    this.idNumber,
    this.nationalId,
    this.fullName,
    this.age,
    this.gender,
    this.bloodType,
    this.phone,
    this.emergencyPhone,
    this.address,
    this.latitude,
    this.longitude,
    this.allergies,
    this.chronicConditions,
    this.activePackage,
  });

  factory NurseVisitPatient.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitPatientFromJson(json);
  final int? id;
  @JsonKey(name: 'id_number')
  final String? idNumber;
  @JsonKey(name: 'national_id')
  final String? nationalId;
  @JsonKey(name: 'full_name')
  final String? fullName;
  final double? age;
  final String? gender;
  @JsonKey(name: 'blood_type')
  final String? bloodType;
  final String? phone;
  @JsonKey(name: 'emergency_phone')
  final String? emergencyPhone;
  final dynamic address;
  final dynamic latitude;
  final dynamic longitude;
  final List<NurseVisitAllergy>? allergies;
  @JsonKey(name: 'chronic_conditions')
  final List<NurseVisitChronicCondition>? chronicConditions;
  @JsonKey(name: 'active_package')
  final NurseVisitActivePackage? activePackage;

  String? get addressText => address?.toString();
  String? get latitudeText => latitude?.toString();
  String? get longitudeText => longitude?.toString();
}

@JsonSerializable()
class NurseVisitAllergy {
  NurseVisitAllergy({this.id, this.allergen, this.severity, this.reaction});

  factory NurseVisitAllergy.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitAllergyFromJson(json);
  final int? id;
  final String? allergen;
  final String? severity;
  final String? reaction;
}

@JsonSerializable()
class NurseVisitChronicCondition {
  NurseVisitChronicCondition({this.name, this.icdCode, this.status});

  factory NurseVisitChronicCondition.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitChronicConditionFromJson(json);
  final String? name;
  @JsonKey(name: 'icd_code')
  final String? icdCode;
  final String? status;
}

@JsonSerializable()
class NurseVisitActivePackage {
  NurseVisitActivePackage({
    this.id,
    this.name,
    this.policyNumber,
    this.completedVisits,
    this.totalVisits,
    this.remainingVisits,
  });

  factory NurseVisitActivePackage.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitActivePackageFromJson(json);
  final int? id;
  final String? name;
  @JsonKey(name: 'policy_number')
  final String? policyNumber;
  @JsonKey(name: 'completed_visits')
  final int? completedVisits;
  @JsonKey(name: 'total_visits')
  final int? totalVisits;
  @JsonKey(name: 'remaining_visits')
  final int? remainingVisits;
}

@JsonSerializable()
class NurseVisitVitals {
  NurseVisitVitals({
    this.bloodPressure,
    this.heartRate,
    this.temperature,
    this.oxygenSaturation,
    this.bloodGlucose,
    this.respiratoryRate,
    this.painLevel,
    this.recordedAt,
  });

  factory NurseVisitVitals.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitVitalsFromJson(json);
  @JsonKey(name: 'blood_pressure')
  final String? bloodPressure;
  @JsonKey(name: 'heart_rate')
  final dynamic heartRate;
  final dynamic temperature;
  @JsonKey(name: 'oxygen_saturation')
  final dynamic oxygenSaturation;
  @JsonKey(name: 'blood_glucose')
  final dynamic bloodGlucose;
  @JsonKey(name: 'respiratory_rate')
  final dynamic respiratoryRate;
  @JsonKey(name: 'pain_level')
  final String? painLevel;
  @JsonKey(name: 'recorded_at')
  final String? recordedAt;
}

@JsonSerializable()
class NurseVisitMedication {
  NurseVisitMedication({
    this.id,
    this.name,
    this.dose,
    this.route,
    this.scheduledTime,
    this.allergyWarning,
    this.status,
  });

  factory NurseVisitMedication.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitMedicationFromJson(json);
  final int? id;
  final String? name;
  final String? dose;
  final String? route;
  @JsonKey(name: 'scheduled_time')
  final String? scheduledTime;
  @JsonKey(name: 'allergy_warning')
  final String? allergyWarning;
  final String? status;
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
  NurseVisitTaskItem({
    this.id,
    this.title,
    this.isCompleted,
    this.completedAt,
  });

  factory NurseVisitTaskItem.fromJson(Map<String, dynamic> json) =>
      _$NurseVisitTaskItemFromJson(json);
  final dynamic id;
  final String? title;
  @JsonKey(name: 'is_completed')
  final bool? isCompleted;
  @JsonKey(name: 'completed_at')
  final String? completedAt;

  String get idText => id?.toString() ?? '';
}
