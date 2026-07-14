import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';

class LocationPickerResult {
  LocationPickerResult({required this.latLng, required this.address});

  final LatLng latLng;
  final String address;
}

class LocationPickerMap extends StatefulWidget {
  const LocationPickerMap({super.key, this.initialLocation});

  final LatLng? initialLocation;

  @override
  State<LocationPickerMap> createState() => _LocationPickerMapState();
}

class _LocationPickerMapState extends State<LocationPickerMap> {
  GoogleMapController? _mapController;
  final _locationService = LocationService();
  final _addressController = TextEditingController();

  LatLng? _currentLatLng;
  bool _isLoading = false;
  bool _isGeocoding = false;
  bool _isCameraMoving = false;

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialLocation != null) {
      _currentLatLng = widget.initialLocation;
      unawaited(_reverseGeocode());
    } else {
      _isLoading = true;
      unawaited(_loadCurrentLocation());
    }
  }

  Future<void> _loadCurrentLocation() async {
    try {
      final locData = await _locationService.getLocation();
      final newLatLng = LatLng(locData.latitude!, locData.longitude!);
      _currentLatLng = newLatLng;

      if (_mapController != null) {
        await _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: newLatLng, zoom: 16),
          ),
        );
      }
      setState(() {
        _isLoading = false;
      });
      await _reverseGeocode();
    } on Exception catch (_) {
      // Fallback location e.g. Cairo, Egypt if location fetch failed
      const fallbackLatLng = LatLng(30.0444, 31.2357);
      _currentLatLng = fallbackLatLng;
      if (_mapController != null) {
        await _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            const CameraPosition(target: fallbackLatLng, zoom: 16),
          ),
        );
      }
      setState(() {
        _isLoading = false;
      });
      await _reverseGeocode();
    }
  }

  Future<void> _reverseGeocode() async {
    if (_currentLatLng == null) return;
    setState(() {
      _isGeocoding = true;
    });
    try {
      final address = await _locationService.getReadableAddress(
        _currentLatLng!.latitude,
        _currentLatLng!.longitude,
      );
      if (mounted) {
        setState(() {
          _addressController.text = address;
          _isGeocoding = false;
        });
      }
    } on Exception catch (_) {
      if (mounted) {
        final fallback =
            "${_currentLatLng!.latitude.toStringAsFixed(4)}, ${_currentLatLng!.longitude.toStringAsFixed(4)}";
        setState(() {
          _addressController.text = fallback;
          _isGeocoding = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            color: Color(0xFF13354E),
          ),
        ),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _currentLatLng!,
              zoom: 16,
            ),
            onMapCreated: (controller) {
              _mapController = controller;
            },
            onCameraMoveStarted: () {
              setState(() {
                _isCameraMoving = true;
              });
            },
            onCameraMove: (position) {
              _currentLatLng = position.target;
            },
            onCameraIdle: () {
              setState(() {
                _isCameraMoving = false;
              });
              unawaited(_reverseGeocode());
            },
            onTap: (newLatLng) {
              _mapController?.animateCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(target: newLatLng, zoom: 16),
                ),
              );
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
          ),
          // Center Pin Icon with Floating Animation
          Center(
            child: SizedBox(
              width: 100.w,
              height: 100.h,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Animated Shadow Dot under the pin
                  Positioned(
                    bottom: 46.h,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: _isCameraMoving ? 6.r : 14.r,
                      height: 3.r,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                  ),
                  // Animated Pin Icon that floats up on move
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 150),
                    curve: Curves.easeOut,
                    bottom: _isCameraMoving ? 62.h : 48.h,
                    child: Icon(
                      Icons.location_on,
                      size: 48.sp,
                      color: const Color(0xFF13354E),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Back Button
          Positioned(
            top: MediaQuery.of(context).padding.top + 16.h,
            left: 16.w,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              radius: 22.r,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
          // Custom Styled Map Zoom and GPS Controls Dock
          Positioned(
            bottom: 220.h,
            right: 16.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Zoom In
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 20.r,
                  child: IconButton(
                    icon: const Icon(Icons.add, color: Color(0xFF13354E), size: 20),
                    onPressed: () {
                      unawaited(_mapController?.animateCamera(CameraUpdate.zoomIn()));
                    },
                  ),
                ),
                hGap8,
                // Zoom Out
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 20.r,
                  child: IconButton(
                    icon: const Icon(Icons.remove, color: Color(0xFF13354E), size: 20),
                    onPressed: () {
                      unawaited(_mapController?.animateCamera(CameraUpdate.zoomOut()));
                    },
                  ),
                ),
                hGap8,
                // GPS Locate
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 20.r,
                  child: IconButton(
                    icon: const Icon(Icons.my_location, color: Color(0xFF13354E), size: 20),
                    onPressed: () {
                      unawaited(_loadCurrentLocation());
                    },
                  ),
                ),
              ],
            ),
          ),
          // Bottom Address Card
          Positioned(
            bottom: 24.h,
            left: 16.w,
            right: 16.w,
            child: Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr.select_location,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF13354E),
                    ),
                  ),
                  hGap12,
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        color: Colors.grey.shade500,
                        size: 20.sp,
                      ),
                      wGap8,
                      Expanded(
                        child: _isGeocoding
                            ? Row(
                                children: [
                                  SizedBox(
                                    width: 14.r,
                                    height: 14.r,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Color(0xFF13354E),
                                    ),
                                  ),
                                  wGap8,
                                  Text(
                                    context.tr.loading_address,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              )
                            : TextFormField(
                                controller: _addressController,
                                maxLines: null,
                                keyboardType: TextInputType.multiline,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                ),
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF1E293B),
                                ),
                              ),
                      ),
                    ],
                  ),
                  hGap20,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isGeocoding
                          ? null
                          : () {
                              final text = _addressController.text.trim();
                              if (text.isNotEmpty) {
                                Navigator.pop(
                                  context,
                                  LocationPickerResult(
                                    latLng: _currentLatLng!,
                                    address: text,
                                  ),
                                );
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF13354E),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                      ),
                      child: Text(
                        context.tr.confirm_location,
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
