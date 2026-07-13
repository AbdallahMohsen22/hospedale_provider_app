import 'package:json_annotation/json_annotation.dart';

part 'service_request_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ServiceRequestResponseModel {

  ServiceRequestResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory ServiceRequestResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestResponseModelFromJson(json);
  final String? status;
  final String? message;
  final ServiceRequestData? data;

  Map<String, dynamic> toJson() =>
      _$ServiceRequestResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ServiceRequestData {

  ServiceRequestData({
    this.serviceName,
    this.vehiclePlate,
    this.vehicleType,
    this.location,
    this.description,
    this.isTransferService,
    this.carrierType,
    this.hasObstacles,
    this.obstacleType,
    this.userId,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  factory ServiceRequestData.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestDataFromJson(json);
  @JsonKey(name: 'service_name')
  final String? serviceName;

  @JsonKey(name: 'vehicle_plate')
  final String? vehiclePlate;

  @JsonKey(name: 'vehicle_type')
  final String? vehicleType;

  final Location? location;

  final String? description;

  @JsonKey(name: 'is_transfer_service')
  final String? isTransferService;

  @JsonKey(name: 'carrier_type')
  final String? carrierType;

  @JsonKey(name: 'has_obstacles')
  final String? hasObstacles;

  @JsonKey(name: 'obstacle_type')
  final String? obstacleType;

  @JsonKey(name: 'user_id')
  final int? userId;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  final int? id;

  Map<String, dynamic> toJson() =>
      _$ServiceRequestDataToJson(this);
}

@JsonSerializable()
class Location {

  Location({
    this.lat,
    this.longValue,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);
  final String? lat;

  @JsonKey(name: 'long')
  final String? longValue;

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}
