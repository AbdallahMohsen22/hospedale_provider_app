import 'package:dio/dio.dart';

class CreateOrderRequestModel {
  CreateOrderRequestModel({
    this.products,
    this.services,
    this.willShipped,
    this.address,
    this.buildingNumber,
    this.flotNumber,
    this.city,
    this.postCode,
    this.phone,
    this.locationLat,
    this.locationLong,
    this.isScheduled,
    this.startDate,
    this.startTime,
  });

  /// Map of productId -> quantity
  final Map<int, int>? products;
  
  /// Map of serviceId -> quantity
  final Map<int, int>? services;
  
  final int? willShipped;
  final String? address;
  final String? buildingNumber;
  final String? flotNumber;
  final String? city;
  final String? postCode;
  final String? phone;
  final double? locationLat;
  final double? locationLong;
  final int? isScheduled;
  final String? startDate; // Format: "2025-11-05"
  final String? startTime; // Format: "10:30"

  /// Converts the model to FormData for multipart/form-data request
  FormData toFormData() {
    final formData = FormData();

    // Add products
    if (products != null && products!.isNotEmpty) {
      products!.forEach((productId, quantity) {
        formData.fields.add(
          MapEntry('products[$productId]', quantity.toString()),
        );
      });
    }

    // Add services
    if (services != null && services!.isNotEmpty) {
      services!.forEach((serviceId, quantity) {
        formData.fields.add(
          MapEntry('services[$serviceId]', quantity.toString()),
        );
      });
    }

    // Add other fields
    if (willShipped != null) {
      formData.fields.add(MapEntry('will_shipped', willShipped.toString()));
    }

    if (address != null && address!.isNotEmpty) {
      formData.fields.add(MapEntry('address', address!));
    }

    if (buildingNumber != null && buildingNumber!.isNotEmpty) {
      formData.fields.add(MapEntry('building_number', buildingNumber!));
    }

    if (flotNumber != null && flotNumber!.isNotEmpty) {
      formData.fields.add(MapEntry('flot_number', flotNumber!));
    }

    if (city != null && city!.isNotEmpty) {
      formData.fields.add(MapEntry('city', city!));
    }

    if (postCode != null && postCode!.isNotEmpty) {
      formData.fields.add(MapEntry('post_code', postCode!));
    }

    if (phone != null && phone!.isNotEmpty) {
      formData.fields.add(MapEntry('phone', phone!));
    }

    if (locationLat != null) {
      formData.fields.add(MapEntry('location[lat]', locationLat!.toString()));
    }

    if (locationLong != null) {
      formData.fields.add(MapEntry('location[long]', locationLong!.toString()));
    }

    if (isScheduled != null) {
      formData.fields.add(MapEntry('is_scheduled', isScheduled.toString()));
    }

    if (startDate != null && startDate!.isNotEmpty) {
      formData.fields.add(MapEntry('start_date', startDate!));
    }

    if (startTime != null && startTime!.isNotEmpty) {
      formData.fields.add(MapEntry('start_time', startTime!));
    }

    return formData;
  }
}

