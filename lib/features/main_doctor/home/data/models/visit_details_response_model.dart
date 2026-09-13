import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';

part 'visit_details_response_model.g.dart';

@JsonSerializable()
class VisitDetailsResponseModel {
  VisitDetailsResponseModel({this.status, this.message, this.data});

  factory VisitDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$VisitDetailsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final VisitDetailsData? data;

  Map<String, dynamic> toJson() => _$VisitDetailsResponseModelToJson(this);
}

@JsonSerializable()
class VisitDetailsData {
  VisitDetailsData({
    this.id,
    this.status,
    this.statusLabel,
    this.statusColor,
    this.priority,
    this.priorityColor,
    this.arrivalMode,
    this.scheduledAt,
    this.startedAt,
    this.completedAt,
    this.notes,
    this.cancellationReason,
    this.address,
    this.latitude,
    this.longitude,
    this.service,
    this.patient,
    this.payment,
    this.feedback,
    this.createdAt,
    this.appointmentMode,
    this.appointmentModeInfo,
    this.roomId,
    this.joinWindowOpensAt,
  });

  factory VisitDetailsData.fromJson(Map<String, dynamic> json) =>
      _$VisitDetailsDataFromJson(json);
  final int? id;
  final String? status;
  @JsonKey(name: 'status_label')
  final String? statusLabel;
  @JsonKey(name: 'status_color')
  final String? statusColor;
  final String? priority;
  @JsonKey(name: 'priority_color')
  final String? priorityColor;
  @JsonKey(name: 'arrival_mode')
  final String? arrivalMode;
  @JsonKey(name: 'scheduled_at')
  final String? scheduledAt;
  @JsonKey(name: 'started_at')
  final String? startedAt;
  @JsonKey(name: 'completed_at')
  final String? completedAt;
  final String? notes;
  @JsonKey(name: 'cancellation_reason')
  final String? cancellationReason;
  @JsonKey(name: 'address', fromJson: addressFromJson)
  final AddressModel? address;
  final String? latitude;
  final String? longitude;
  final ServiceDetailsModel? service;
  final PatientDetailsModel? patient;
  final dynamic payment;
  final dynamic feedback;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  // Confirmed on a live GET /doctor/visits/{id} response (2026-09-13):
  // 'online' vs 'home' (in-person). VisitModel.appointmentMode (used by the
  // lighter active-assignment/available-assignments list items) is the same
  // concept but not yet independently confirmed on those endpoints.
  @JsonKey(name: 'appointment_mode')
  final String? appointmentMode;
  @JsonKey(name: 'appointment_mode_info')
  final AppointmentModeInfo? appointmentModeInfo;
  // Present but null until the call is ready to join (still null while the
  // visit is only 'assigned' in the confirmed sample) - once populated this
  // may be the real identifier the call-token endpoint expects, distinct
  // from this visit's own [id]. Not yet wired into the Join Consultation
  // flow, which still uses [id] - worth confirming with backend before
  // relying on [id] once a live online visit reaches its join window.
  @JsonKey(name: 'room_id')
  final String? roomId;
  @JsonKey(name: 'join_window_opens_at')
  final String? joinWindowOpensAt;

  bool get isOnlineConsultation => appointmentMode?.toLowerCase() == 'online';

  Map<String, dynamic> toJson() => _$VisitDetailsDataToJson(this);
}

/// Nested localized/display metadata for [VisitDetailsData.appointmentMode]
/// - confirmed on a live response alongside the bare `appointment_mode`
/// string.
@JsonSerializable()
class AppointmentModeInfo {
  AppointmentModeInfo({
    this.code,
    this.value,
    this.label,
    this.labelAr,
    this.labelHe,
    this.badgeColor,
    this.icon,
    this.isVirtual,
  });

  factory AppointmentModeInfo.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModeInfoFromJson(json);
  final String? code;
  final String? value;
  final String? label;
  @JsonKey(name: 'label_ar')
  final String? labelAr;
  @JsonKey(name: 'label_he')
  final String? labelHe;
  @JsonKey(name: 'badge_color')
  final String? badgeColor;
  final String? icon;
  @JsonKey(name: 'is_virtual')
  final bool? isVirtual;

  /// Picks the response's `_ar`/`_he` variant for the given app language,
  /// falling back to the bare (backend-default, English) `label`.
  String? localizedLabel(String languageCode) {
    if (languageCode == 'ar' && (labelAr?.isNotEmpty ?? false)) return labelAr;
    if (languageCode == 'he' && (labelHe?.isNotEmpty ?? false)) return labelHe;
    return label;
  }

  Map<String, dynamic> toJson() => _$AppointmentModeInfoToJson(this);
}

@JsonSerializable()
class AddressModel {
  AddressModel({
    this.city,
    this.street,
    this.houseNumber,
    this.apartmentNumber,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);
  final String? city;
  final String? street;
  @JsonKey(name: 'house_number')
  final String? houseNumber;
  @JsonKey(name: 'apartment_number')
  final String? apartmentNumber;

  Map<String, dynamic> toJson() => _$AddressModelToJson(this);
}

@JsonSerializable()
class ServiceDetailsModel {
  ServiceDetailsModel({
    this.id,
    this.name,
    this.price,
    this.durationMinutes,
    this.icon,
  });

  factory ServiceDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceDetailsModelFromJson(json);
  final int? id;
  final String? name;
  @JsonKey(fromJson: _servicePriceFromJson)
  final String? price;
  @JsonKey(name: 'duration_minutes')
  final int? durationMinutes;
  final String? icon;

  Map<String, dynamic> toJson() => _$ServiceDetailsModelToJson(this);
}

/// The backend returns `price` as either a JSON number or a string
/// depending on the endpoint - normalize to String to match the UI's
/// expected type while keeping null-safety.
String? _servicePriceFromJson(dynamic json) => json?.toString();

@JsonSerializable()
class PatientDetailsModel {
  PatientDetailsModel({
    this.id,
    this.fullName,
    this.phone,
    this.age,
    this.gender,
    this.bloodType,
  });

  factory PatientDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$PatientDetailsModelFromJson(json);
  final int? id;
  @JsonKey(name: 'full_name')
  final String? fullName;
  final String? phone;
  final int? age;
  final String? gender;
  @JsonKey(name: 'blood_type')
  final String? bloodType;

  Map<String, dynamic> toJson() => _$PatientDetailsModelToJson(this);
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
