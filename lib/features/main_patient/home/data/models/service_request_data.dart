class ServiceRequestData {
  ServiceRequestData({
    this.serviceName,
    this.vehiclePlate,
    this.vehicleType,
    this.locationLat,
    this.locationLong,
    this.description,
    this.isTransferService,
    this.carrierType,
    this.hasObstacles,
    this.obstacleType,
  });

  String? serviceName;
  String? vehiclePlate;
  String? vehicleType;
  double? locationLat;
  double? locationLong;
  String? description;
  int? isTransferService; // 0 or 1
  String? carrierType; // "manual" or "hydraulic"
  int? hasObstacles; // 0 or 1
  String? obstacleType;
}

