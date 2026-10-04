import 'dart:async';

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
    // `location.getLocation()` waits for an actual GPS/network fix and has
    // no built-in timeout - indoors, on an emulator, or with a weak signal
    // it can simply never resolve. Without this timeout, every caller that
    // awaits it (e.g. HomeDoctorView's live-map card) gets stuck in its
    // loading state forever, since neither the success nor the error branch
    // of its try/catch ever runs.
    return location.getLocation().timeout(
      const Duration(seconds: 15),
      onTimeout: () => throw LocationTimeoutException(),
    );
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
          if (place.subLocality != null && place.subLocality!.isNotEmpty)
            place.subLocality,
          if (place.locality != null && place.locality!.isNotEmpty)
            place.locality,
          if (place.country != null && place.country!.isNotEmpty) place.country,
        ];
        return parts.isNotEmpty
            ? parts.join(', ')
            : "${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}";
      }
    } on Exception catch (_) {}
    return "${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}";
  }
}

class LocationServiceException implements Exception {}

class LocationPermissionException implements Exception {}

/// Thrown when `location.getLocation()` can't acquire a GPS/network fix
/// within a reasonable time (see [LocationService.getLocation]) - distinct
/// from [LocationServiceException] (location services off) and
/// [LocationPermissionException] (permission denied), both of which fail
/// immediately rather than hang.
class LocationTimeoutException implements Exception {}
