// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_request_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServiceRequestResponseModel _$ServiceRequestResponseModelFromJson(
        Map<String, dynamic> json) =>
    ServiceRequestResponseModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ServiceRequestData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ServiceRequestResponseModelToJson(
        ServiceRequestResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

ServiceRequestData _$ServiceRequestDataFromJson(Map<String, dynamic> json) =>
    ServiceRequestData(
      serviceName: json['service_name'] as String?,
      vehiclePlate: json['vehicle_plate'] as String?,
      vehicleType: json['vehicle_type'] as String?,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      description: json['description'] as String?,
      isTransferService: json['is_transfer_service'] as String?,
      carrierType: json['carrier_type'] as String?,
      hasObstacles: json['has_obstacles'] as String?,
      obstacleType: json['obstacle_type'] as String?,
      userId: (json['user_id'] as num?)?.toInt(),
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ServiceRequestDataToJson(ServiceRequestData instance) =>
    <String, dynamic>{
      'service_name': instance.serviceName,
      'vehicle_plate': instance.vehiclePlate,
      'vehicle_type': instance.vehicleType,
      'location': instance.location?.toJson(),
      'description': instance.description,
      'is_transfer_service': instance.isTransferService,
      'carrier_type': instance.carrierType,
      'has_obstacles': instance.hasObstacles,
      'obstacle_type': instance.obstacleType,
      'user_id': instance.userId,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'id': instance.id,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      lat: json['lat'] as String?,
      longValue: json['long'] as String?,
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'lat': instance.lat,
      'long': instance.longValue,
    };
