// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_service_requests_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllServiceRequestsResponseModel _$GetAllServiceRequestsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllServiceRequestsResponseModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ServiceRequestItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetAllServiceRequestsResponseModelToJson(
        GetAllServiceRequestsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

ServiceRequestItem _$ServiceRequestItemFromJson(Map<String, dynamic> json) =>
    ServiceRequestItem(
      id: (json['id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      surfaceDriverId: (json['surface_driver_id'] as num?)?.toInt(),
      technicianId: (json['technician_id'] as num?)?.toInt(),
      serviceName: json['service_name'] as String?,
      vehiclePlate: json['vehicle_plate'] as String?,
      vehicleType: json['vehicle_type'] as String?,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      description: json['description'] as String?,
      isTransferService: (json['is_transfer_service'] as num?)?.toInt(),
      carrierType: json['carrier_type'] as String?,
      hasObstacles: (json['has_obstacles'] as num?)?.toInt(),
      obstacleType: json['obstacle_type'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$ServiceRequestItemToJson(ServiceRequestItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'surface_driver_id': instance.surfaceDriverId,
      'technician_id': instance.technicianId,
      'service_name': instance.serviceName,
      'vehicle_plate': instance.vehiclePlate,
      'vehicle_type': instance.vehicleType,
      'location': instance.location?.toJson(),
      'description': instance.description,
      'is_transfer_service': instance.isTransferService,
      'carrier_type': instance.carrierType,
      'has_obstacles': instance.hasObstacles,
      'obstacle_type': instance.obstacleType,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      lat: json['lat'] as String?,
      longValue: json['long'] as String?,
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'lat': instance.lat,
      'long': instance.longValue,
    };
