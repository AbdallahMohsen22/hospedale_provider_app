import 'package:json_annotation/json_annotation.dart';

part 'get_all_service_requests_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllServiceRequestsResponseModel {

  GetAllServiceRequestsResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetAllServiceRequestsResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$GetAllServiceRequestsResponseModelFromJson(json);
  final String? status;
  final String? message;
  final List<ServiceRequestItem>? data;

  Map<String, dynamic> toJson() =>
      _$GetAllServiceRequestsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ServiceRequestItem {

  ServiceRequestItem({
    this.id,
    this.userId,
    this.surfaceDriverId,
    this.technicianId,
    this.serviceName,
    this.vehiclePlate,
    this.vehicleType,
    this.location,
    this.description,
    this.isTransferService,
    this.carrierType,
    this.hasObstacles,
    this.obstacleType,
    this.createdAt,
    this.updatedAt,
  });

  factory ServiceRequestItem.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestItemFromJson(json);
  final int? id;

  @JsonKey(name: 'user_id')
  final int? userId;

  @JsonKey(name: 'surface_driver_id')
  final int? surfaceDriverId;

  @JsonKey(name: 'technician_id')
  final int? technicianId;

  @JsonKey(name: 'service_name')
  final String? serviceName;

  @JsonKey(name: 'vehicle_plate')
  final String? vehiclePlate;

  @JsonKey(name: 'vehicle_type')
  final String? vehicleType;

  final Location? location;

  final String? description;

  @JsonKey(name: 'is_transfer_service')
  final int? isTransferService;

  @JsonKey(name: 'carrier_type')
  final String? carrierType;

  @JsonKey(name: 'has_obstacles')
  final int? hasObstacles;

  @JsonKey(name: 'obstacle_type')
  final String? obstacleType;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$ServiceRequestItemToJson(this);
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
