import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';

part 'available_assignments_response_model.g.dart';

@JsonSerializable()
class AvailableAssignmentsResponseModel {
  AvailableAssignmentsResponseModel({this.status, this.message, this.data});

  factory AvailableAssignmentsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AvailableAssignmentsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<AssignmentModel>? data;
}

@JsonSerializable()
class ActiveAssignmentResponseModel {
  ActiveAssignmentResponseModel({this.status, this.message, this.data});

  factory ActiveAssignmentResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveAssignmentResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final ActiveAssignmentModel? data;
}

@JsonSerializable()
class AssignmentModel {
  AssignmentModel({
    this.assignmentId,
    this.roleAssigned,
    this.assignedAt,
    this.visit,
    this.expiresAt,
  });

  factory AssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$AssignmentModelFromJson(json);
  @JsonKey(name: 'assignment_id')
  final int? assignmentId;
  @JsonKey(name: 'role_assigned')
  final String? roleAssigned;
  @JsonKey(name: 'assigned_at')
  final String? assignedAt;
  final VisitModel? visit;

  /// Not present in any live response seen so far - kept optional so the
  /// "Expiring Soon" countdown only renders once/if the backend adds an
  /// expiry timestamp, rather than showing a fabricated countdown.
  @JsonKey(name: 'expires_at')
  final String? expiresAt;
}

@JsonSerializable()
class ActiveAssignmentModel {
  ActiveAssignmentModel({
    this.assignmentId,
    this.assignmentStatus,
    this.roleAssigned,
    this.assignedAt,
    this.visit,
    this.estimatedCompensation,
  });

  factory ActiveAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveAssignmentModelFromJson(json);
  @JsonKey(name: 'assignment_id')
  final int? assignmentId;
  @JsonKey(name: 'assignment_status')
  final String? assignmentStatus;
  @JsonKey(name: 'role_assigned')
  final String? roleAssigned;
  @JsonKey(name: 'assigned_at')
  final String? assignedAt;
  final VisitModel? visit;
  @JsonKey(name: 'estimated_compensation', fromJson: servicePriceFromJson)
  final String? estimatedCompensation;
}

@JsonSerializable()
class VisitModel {
  VisitModel({
    this.id,
    this.status,
    this.scheduledAt,
    this.address,
    this.latitude,
    this.longitude,
    this.priority,
    this.notes,
    this.service,
    this.patient,
    this.appointmentMode,
  });

  factory VisitModel.fromJson(Map<String, dynamic> json) =>
      _$VisitModelFromJson(json);
  final int? id;
  final String? status;
  @JsonKey(name: 'scheduled_at')
  final String? scheduledAt;
  @JsonKey(name: 'address', fromJson: addressFromJson)
  final AddressModel? address;
  final String? latitude;
  final String? longitude;
  final String? priority;
  final String? notes;
  final ServiceModel? service;
  final PatientModel? patient;
  // 'online' vs in-person (any other/absent value). Confirmed present on
  // GET /doctor/visits/{id}, but GET /available-assignments and
  // /active-assignment's `visit` object never includes this field at all
  // (confirmed on a live response 2026-09-23) - isOnlineConsultation below
  // falls back to the address shape for those endpoints instead of trusting
  // this alone.
  @JsonKey(name: 'appointment_mode')
  final String? appointmentMode;

  /// GET /available-assignments and /active-assignment never send
  /// `appointment_mode`, so this is the only reliable signal there: an
  /// online consultation's `address` is `{"type": "virtual", "label":
  /// "Online Telehealth Consultation"}` with null latitude/longitude,
  /// while a home visit's `address` has real `city`/`street` fields and
  /// non-null coordinates (confirmed on a live response 2026-09-23).
  bool get isOnlineConsultation =>
      appointmentMode?.toLowerCase() == 'online' ||
      address?.type?.toLowerCase() == 'virtual' ||
      (address?.label?.toLowerCase().contains('online') ?? false);
}

@JsonSerializable()
class AddressModel {
  AddressModel({
    this.city,
    this.street,
    this.houseNumber,
    this.apartmentNumber,
    this.type,
    this.label,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);
  final String? city;
  final String? street;
  @JsonKey(name: 'house_number')
  final String? houseNumber;
  @JsonKey(name: 'apartment_number')
  final String? apartmentNumber;
  // Only present for a virtual/online-consultation address, e.g.
  // {"type": "virtual", "label": "Online Telehealth Consultation"} - see
  // VisitModel.isOnlineConsultation.
  final String? type;
  final String? label;
}

@JsonSerializable()
class ServiceModel {
  ServiceModel({
    this.name,
    this.nameEn,
    this.nameAr,
    this.nameHe,
    this.price,
    this.durationMinutes,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceModelFromJson(json);
  final String? name;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_he')
  final String? nameHe;
  @JsonKey(fromJson: servicePriceFromJson)
  final String? price;
  @JsonKey(name: 'duration_minutes')
  final int? durationMinutes;

  /// Picks the response's `_ar`/`_he` variant for the given app language,
  /// falling back to `_en` and then the bare (backend-default) `name`.
  String? localizedName(String languageCode) {
    if (languageCode == 'ar' && (nameAr?.isNotEmpty ?? false)) return nameAr;
    if (languageCode == 'he' && (nameHe?.isNotEmpty ?? false)) return nameHe;
    if (nameEn?.isNotEmpty ?? false) return nameEn;
    return name;
  }
}

/// The backend returns `price` as either a JSON number or a string
/// depending on the endpoint - normalize to String to match the UI's
/// expected type while keeping null-safety.
String? servicePriceFromJson(dynamic json) => json?.toString();

@JsonSerializable()
class PatientModel {
  PatientModel({
    this.id,
    this.fullName,
    this.phone,
    this.age,
    this.gender,
    this.bloodType,
    this.address,
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) =>
      _$PatientModelFromJson(json);
  final int? id;
  @JsonKey(name: 'full_name')
  final String? fullName;
  final String? phone;
  final int? age;
  final String? gender;
  @JsonKey(name: 'blood_type')
  final String? bloodType;
  final String? address;
}

@JsonSerializable()
class AcceptAssignmentResponseModel {
  AcceptAssignmentResponseModel({this.status, this.message, this.data});

  factory AcceptAssignmentResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AcceptAssignmentResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final dynamic data;
}

AddressModel? addressFromJson(dynamic json) {
  if (json == null) return null;
  if (json is Map<String, dynamic>) {
    return AddressModel.fromJson(json);
  }
  if (json is List && json.isNotEmpty) {
    final first = json.first;
    if (first is String) {
      try {
        final decoded = jsonDecode(first);
        if (decoded is Map<String, dynamic>) {
          return AddressModel.fromJson(decoded);
        }
        if (decoded is List && decoded.isNotEmpty) {
          final firstNested = decoded.first;
          if (firstNested is Map<String, dynamic>) {
            return AddressModel.fromJson(firstNested);
          }
        }
      } catch (e) {
        return null;
      }
    } else if (first is Map<String, dynamic>) {
      return AddressModel.fromJson(first);
    }
  }
  return null;
}
