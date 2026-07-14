import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'booking_model.g.dart';

@JsonSerializable()
class BookingResponse {

  BookingResponse({this.status, this.message, this.data, this.pagination});

  factory BookingResponse.fromJson(Map<String, dynamic> json) =>
      _$BookingResponseFromJson(json);
  final bool? status;
  final String? message;
  final List<BookingModel>? data;
  final PaginationModel? pagination;
}

@JsonSerializable()
class BookingDetailsResponse {

  BookingDetailsResponse({this.status, this.message, this.data});

  factory BookingDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$BookingDetailsResponseFromJson(json);
  final bool? status;
  final String? message;
  final BookingModel? data;
}

@JsonSerializable()
class CancelBookingResponseModel {

  CancelBookingResponseModel({this.status, this.message, this.data});

  factory CancelBookingResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CancelBookingResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final BookingModel? data;
}

@JsonSerializable()
class BookingModel {

  BookingModel({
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
    this.assignedStaff,
    this.payment,
    this.feedback,
    this.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) =>
      _$BookingModelFromJson(json);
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
  final dynamic address;
  final String? latitude;
  final String? longitude;
  final ServiceModel? service;
  @JsonKey(name: 'assigned_staff')
  final StaffModel? assignedStaff;
  final PaymentModel? payment;
  final dynamic feedback;
  @JsonKey(name: 'created_at')
  final String? createdAt;
}

@JsonSerializable()
class StaffModel {

  StaffModel({this.id, this.name, this.specialization, this.avatar, this.rating});

  factory StaffModel.fromJson(Map<String, dynamic> json) =>
      _$StaffModelFromJson(json);
  final int? id;
  final String? name;
  final String? specialization;
  final String? avatar;
  final String? rating;
}

@JsonSerializable()
class PaymentModel {

  PaymentModel({this.amount, this.method, this.status});

  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelFromJson(json);
  final String? amount;
  final String? method;
  final String? status;
}

@JsonSerializable()
class PaginationModel {

  PaginationModel({this.currentPage, this.lastPage, this.perPage, this.total});

  factory PaginationModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationModelFromJson(json);
  @JsonKey(name: 'current_page')
  final int? currentPage;
  @JsonKey(name: 'last_page')
  final int? lastPage;
  @JsonKey(name: 'per_page')
  final int? perPage;
  final int? total;

  Map<String, dynamic> toJson() => _$PaginationModelToJson(this);
}
