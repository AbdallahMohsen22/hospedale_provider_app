import 'package:geocoding/geocoding.dart' hide Location;
import 'package:location/location.dart';

class LocationService {
  Location location = Location();

  Future<void> checkAndRequestLocationService() async {
    var isServiceEnabled = await location.serviceEnabled();
    if (!isServiceEnabled) {
      isServiceEnabled = await location.requestService();
      if (!isServiceEnabled) {
        throw LocationServiceException();
      }
    }
  }

  Future<void> checkAndRequestLocationPermission() async {
    var permissionStatus = await location.hasPermission();
    if (permissionStatus == PermissionStatus.deniedForever) {
      throw LocationPermissionException();
    }
    if (permissionStatus == PermissionStatus.denied) {
      permissionStatus = await location.requestPermission();
      if (permissionStatus != PermissionStatus.granted) {
        throw LocationPermissionException();
      }
    }
  }

  Future<LocationData> getLocation() async {
    await checkAndRequestLocationService();
    await checkAndRequestLocationPermission();
    return location.getLocation();
  }

  Future<String> getReadableLocation() async {
    final locData = await getLocation();
    final placeMarks = await placemarkFromCoordinates(
      locData.latitude!,
      locData.longitude!,
    );

    if (placeMarks.isNotEmpty) {
      final place = placeMarks.first;
      return "${place.postalCode}، ${place.country}";
    }
    return "Unknown location";
  }

  Future<String> getReadableAddress(double lat, double lng) async {
    try {
      final placeMarks = await placemarkFromCoordinates(lat, lng);
      if (placeMarks.isNotEmpty) {
        final place = placeMarks.first;
        final parts = [
          if (place.street != null && place.street!.isNotEmpty) place.street,
          if (place.subLocality != null && place.subLocality!.isNotEmpty) place.subLocality,
          if (place.locality != null && place.locality!.isNotEmpty) place.locality,
          if (place.country != null && place.country!.isNotEmpty) place.country,
        ];
        return parts.isNotEmpty ? parts.join(', ') : "${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}";
      }
    } on Exception catch (_) {}
    return "${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}";
  }
}

class LocationServiceException implements Exception {}

class LocationPermissionException implements Exception {}
