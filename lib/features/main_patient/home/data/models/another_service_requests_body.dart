import 'package:dio/dio.dart';

class AnotherServiceRequestsBody {
  AnotherServiceRequestsBody({
    required this.serviceName,
    required this.vehiclePlate,
    required this.vehicleType,
    required this.locationLat,
    required this.locationLong,
    required this.description,
    required this.isTransferService,
    required this.carrierType,
    required this.hasObstacles,
    this.obstacleType,
  });

  final String serviceName;
  final String vehiclePlate;
  final String vehicleType;
  final double locationLat;
  final double locationLong;
  final String description;
  final int isTransferService; // 0 or 1
  final String carrierType; // "manual" or "hydraulic"
  final int hasObstacles; // 0 or 1
  final String? obstacleType;

  /// Converts the model to FormData for multipart/form-data request
  FormData toFormData() {
    final formData = FormData();

    formData.fields.add(MapEntry('service_name', serviceName));
    formData.fields.add(MapEntry('vehicle_plate', vehiclePlate));
    formData.fields.add(MapEntry('vehicle_type', vehicleType));
    formData.fields.add(
      MapEntry('location[lat]', locationLat.toString()),
    );
    formData.fields.add(
      MapEntry('location[long]', locationLong.toString()),
    );
    formData.fields.add(MapEntry('description', description));
    formData.fields.add(
      MapEntry('is_transfer_service', isTransferService.toString()),
    );
    formData.fields.add(MapEntry('carrier_type', carrierType));
    formData.fields.add(
      MapEntry('has_obstacles', hasObstacles.toString()),
    );

    if (obstacleType != null && obstacleType!.isNotEmpty) {
      formData.fields.add(MapEntry('obstacle_type', obstacleType!));
    }

    return formData;
  }
}

