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

  Map<String, dynamic> toJson() => _$VisitDetailsDataToJson(this);
}

@JsonSerializable()
class AddressModel {

  AddressModel({this.city, this.street, this.houseNumber, this.apartmentNumber});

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
