import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/models/nurse_visit_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_state.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

const _activeStatuses = {'en_route', 'arrived', 'in_progress'};

enum _RouteFilter { today, upcoming, urgent }

/// "My Route" - the nurse's day of home-visit stops, backed by the real
/// GET /nurse/visits endpoint (shared with the Visits tab via
/// NurseVisitsCubit).
class NurseRoutesView extends StatefulWidget {
  const NurseRoutesView({super.key});

  @override
  State<NurseRoutesView> createState() => _NurseRoutesViewState();
}

class _NurseRoutesViewState extends State<NurseRoutesView> {
  _RouteFilter _filter = _RouteFilter.today;
  double? _myLat;
  double? _myLng;
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    _loadMyLocation();
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _loadMyLocation() async {
    try {
      final location = await di<LocationService>().getLocation();
      if (!mounted) return;
      setState(() {
        _myLat = location.latitude;
        _myLng = location.longitude;
      });
      if (_mapController != null && _myLat != null && _myLng != null) {
        _mapController!.animateCamera(
          CameraUpdate.newLatLng(LatLng(_myLat!, _myLng!)),
        );
      }
    } catch (_) {
      // Distance chips simply stay hidden without a location fix.
    }
  }

  Future<void> _optimizeRoute() async {
    if (_myLat == null || _myLng == null) {
      await _loadMyLocation();
    }
    if (!mounted) return;
    if (_myLat == null || _myLng == null) {
      AppHelper.showToast(context.tr.could_not_launch_maps, isError: true);
      return;
    }
    context.read<NurseVisitsCubit>().optimizeRoute(
      latitude: _myLat!,
      longitude: _myLng!,
    );
  }

  Set<Marker> _buildMarkers(List<NurseVisitListItem> stops) {
    final markers = <Marker>{};
    if (_myLat != null && _myLng != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('me'),
          position: LatLng(_myLat!, _myLng!),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueViolet,
          ),
          infoWindow: InfoWindow(title: context.tr.my_route_label),
        ),
      );
    }
    for (var i = 0; i < stops.length; i++) {
      final stop = stops[i];
      final lat = double.tryParse(stop.latitudeText ?? '');
      final lng = double.tryParse(stop.longitudeText ?? '');
      if (lat == null || lng == null) continue;
      final status = stop.status?.toLowerCase();
      final hue = status == 'completed'
          ? BitmapDescriptor.hueGreen
          : _activeStatuses.contains(status)
          ? BitmapDescriptor.hueAzure
          : BitmapDescriptor.hueRed;
      markers.add(
        Marker(
          markerId: MarkerId('stop_${stop.id ?? i}'),
          position: LatLng(lat, lng),
          icon: BitmapDescriptor.defaultMarkerWithHue(hue),
          infoWindow: InfoWindow(
            title: "#${i + 1} ${stop.patientName ?? context.tr.patient}",
            snippet: stop.serviceName,
          ),
          onTap: stop.id == null
              ? null
              : () => context.pushNamed(
                  nurseVisitDetailPageRoute,
                  arguments: stop.id,
                ),
        ),
      );
    }
    return markers;
  }

  Set<Polyline> _buildPolyline(List<NurseVisitListItem> stops) {
    final points = <LatLng>[];
    if (_myLat != null && _myLng != null) {
      points.add(LatLng(_myLat!, _myLng!));
    }
    for (final stop in stops) {
      final lat = double.tryParse(stop.latitudeText ?? '');
      final lng = double.tryParse(stop.longitudeText ?? '');
      if (lat != null && lng != null) points.add(LatLng(lat, lng));
    }
    if (points.length < 2) return {};
    return {
      Polyline(
        polylineId: const PolylineId('route'),
        points: points,
        color: context.customColors.brandPrimary,
        width: 3,
      ),
    };
  }

  void _fitMapToStops(List<NurseVisitListItem> stops) {
    final controller = _mapController;
    if (controller == null) return;
    final points = <LatLng>[];
    if (_myLat != null && _myLng != null) {
      points.add(LatLng(_myLat!, _myLng!));
    }
    for (final stop in stops) {
      final lat = double.tryParse(stop.latitudeText ?? '');
      final lng = double.tryParse(stop.longitudeText ?? '');
      if (lat != null && lng != null) points.add(LatLng(lat, lng));
    }
    if (points.isEmpty) return;
    if (points.length == 1) {
      controller.animateCamera(CameraUpdate.newLatLng(points.first));
      return;
    }
    var minLat = points.first.latitude;
    var maxLat = points.first.latitude;
    var minLng = points.first.longitude;
    var maxLng = points.first.longitude;
    for (final p in points) {
      if (p.latitude < minLat) minLat = p.latitude;
      if (p.latitude > maxLat) maxLat = p.latitude;
      if (p.longitude < minLng) minLng = p.longitude;
      if (p.longitude > maxLng) maxLng = p.longitude;
    }
    controller.animateCamera(
      CameraUpdate.newLatLngBounds(
        LatLngBounds(
          southwest: LatLng(minLat, minLng),
          northeast: LatLng(maxLat, maxLng),
        ),
        60,
      ),
    );
  }

  double? _distanceMiles(String? lat, String? lng) {
    final targetLat = double.tryParse(lat ?? '');
    final targetLng = double.tryParse(lng ?? '');
    if (_myLat == null ||
        _myLng == null ||
        targetLat == null ||
        targetLng == null) {
      return null;
    }
    const earthRadiusMiles = 3958.8;
    double degToRad(double deg) => deg * (math.pi / 180);
    final dLat = degToRad(targetLat - _myLat!);
    final dLon = degToRad(targetLng - _myLng!);
    final a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(degToRad(_myLat!)) *
            math.cos(degToRad(targetLat)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusMiles * c;
  }

  Future<void> _launchMap(String lat, String lng) async {
    final url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        AppHelper.showToast(context.tr.could_not_launch_maps, isError: true);
      }
    }
  }

  List<NurseVisitListItem> _sorted(List<NurseVisitListItem> visits) {
    final list = [...visits];
    list.sort((a, b) {
      final aTime = a.scheduledDateTime;
      final bTime = b.scheduledDateTime;
      if (aTime == null && bTime == null) return 0;
      if (aTime == null) return 1;
      if (bTime == null) return -1;
      return aTime.compareTo(bTime);
    });
    return list;
  }

  List<NurseVisitListItem> _filtered(List<NurseVisitListItem> visits) {
    final now = DateTime.now();
    return visits.where((visit) {
      final scheduledAt = visit.scheduledDateTime;
      switch (_filter) {
        case _RouteFilter.today:
          return scheduledAt == null ||
              (scheduledAt.year == now.year &&
                  scheduledAt.month == now.month &&
                  scheduledAt.day == now.day);
        case _RouteFilter.upcoming:
          return scheduledAt != null &&
              scheduledAt.isAfter(DateTime(now.year, now.month, now.day + 1));
        case _RouteFilter.urgent:
          return visit.priority?.toLowerCase() == 'urgent';
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NurseVisitsCubit, NurseVisitsState>(
      listener: (context, state) {
        state.maybeWhen(
          optimizeRouteSuccess: AppHelper.showToast,
          optimizeRouteError: (m) => AppHelper.showToast(m, isError: true),
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: context.customColors.scaffoldBackground,
        body: SafeArea(
          child: BlocBuilder<NurseVisitsCubit, NurseVisitsState>(
            buildWhen: (previous, current) => current.maybeMap(
              visitsLoading: (_) => true,
              visitsSuccess: (_) => true,
              visitsError: (_) => true,
              orElse: () => false,
            ),
            builder: (context, state) {
              return state.maybeWhen(
                visitsLoading: () => AppSkeletonizer(
                  enabled: true,
                  child: ResponsiveScaffoldBody(
                    child: ListView(
                      padding: EdgeInsets.all(16.w),
                      children: [
                        AppSkeletonCard(margin: EdgeInsets.only(bottom: 12.h)),
                        AppSkeletonCard(margin: EdgeInsets.only(bottom: 12.h)),
                        AppSkeletonCard(margin: EdgeInsets.only(bottom: 12.h)),
                      ],
                    ),
                  ),
                ),
                visitsError: (message) => Center(child: Text(message)),
                visitsSuccess: (visits) {
                  final allStops = _sorted(visits);
                  final isTracking = allStops.any(
                    (v) => _activeStatuses.contains(v.status?.toLowerCase()),
                  );
                  return ResponsiveScaffoldBody(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildHeader(context, isTracking),
                          hGap16,
                          _buildRouteMap(context, allStops),
                          hGap16,
                          _buildRouteProgress(context, allStops),
                          hGap16,
                          if (allStops.isNotEmpty)
                            _buildNextVisitCard(context, allStops.first),
                          hGap16,
                          _buildFilterTabs(context),
                          hGap12,
                          ..._buildStopList(context, _filtered(allStops)),
                          hGap100,
                        ],
                      ),
                    ),
                  );
                },
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isTracking) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${DateFormat('EEEE, MMM d').format(DateTime.now())} • ${isTracking ? context.tr.tracking_active_label : context.tr.tracking_inactive_label}",
                style: TextStyle(
                  fontSize: 11.sp,
                  color: isTracking
                      ? context.customColors.success
                      : context.customColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              hGap4,
              Text(
                context.tr.my_route_label,
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        BlocBuilder<NurseVisitsCubit, NurseVisitsState>(
          buildWhen: (previous, current) => current.maybeMap(
            optimizeRouteLoading: (_) => true,
            optimizeRouteSuccess: (_) => true,
            optimizeRouteError: (_) => true,
            orElse: () => false,
          ),
          builder: (context, state) {
            final isOptimizing = state.maybeWhen(
              optimizeRouteLoading: () => true,
              orElse: () => false,
            );
            return OutlinedButton.icon(
              onPressed: isOptimizing ? null : _optimizeRoute,
              icon: isOptimizing
                  ? SizedBox(
                      width: 15.sp,
                      height: 15.sp,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Icon(Icons.refresh_rounded, size: 15.sp),
              label: Text(
                context.tr.optimize_label,
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w700),
              ),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                foregroundColor: context.customColors.textPrimary,
                side: BorderSide(color: context.customColors.borderStrong),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRouteMap(BuildContext context, List<NurseVisitListItem> stops) {
    final hasAnyCoords = stops.any(
      (s) => s.latitudeText != null && s.longitudeText != null,
    );
    if (!hasAnyCoords && _myLat == null) {
      return Container(
        width: double.infinity,
        height: 160.h,
        decoration: BoxDecoration(
          color: context.customColors.accentBlueBg,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Center(
          child: Icon(
            Icons.map_outlined,
            size: 40.sp,
            color: context.customColors.accentBlue.withValues(alpha: 0.5),
          ),
        ),
      );
    }
    final initialPos = _myLat != null && _myLng != null
        ? LatLng(_myLat!, _myLng!)
        : (() {
            final first = stops.firstWhere(
              (s) => s.latitudeText != null && s.longitudeText != null,
              orElse: () => stops.first,
            );
            return LatLng(
              double.tryParse(first.latitudeText ?? '') ?? 0,
              double.tryParse(first.longitudeText ?? '') ?? 0,
            );
          })();
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: SizedBox(
        width: double.infinity,
        height: 200.h,
        child: Stack(
          children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: initialPos,
                zoom: 12,
              ),
              onMapCreated: (controller) {
                _mapController = controller;
                _fitMapToStops(stops);
              },
              markers: _buildMarkers(stops),
              polylines: _buildPolyline(stops),
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              mapToolbarEnabled: false,
            ),
            Positioned(
              right: 12.w,
              bottom: 12.h,
              child: Column(
                children: [
                  _mapButton(Icons.my_location, _loadMyLocation),
                  hGap8,
                  _mapButton(
                    Icons.zoom_in,
                    () => _mapController?.animateCamera(
                      CameraUpdate.zoomIn(),
                    ),
                  ),
                  hGap8,
                  _mapButton(
                    Icons.zoom_out,
                    () => _mapController?.animateCamera(
                      CameraUpdate.zoomOut(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mapButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 6,
            ),
          ],
        ),
        child: Icon(icon, size: 16.sp, color: context.customColors.textPrimary),
      ),
    );
  }

  Widget _buildRouteProgress(
    BuildContext context,
    List<NurseVisitListItem> stops,
  ) {
    final total = stops.length;
    final completed = stops
        .where((v) => v.status?.toLowerCase() == 'completed')
        .length;
    final remaining = total - completed;
    double? totalDistance;
    if (_myLat != null && _myLng != null && stops.isNotEmpty) {
      var sum = 0.0;
      var anyMissing = false;
      for (final stop in stops) {
        final d = _distanceMiles(stop.latitudeText, stop.longitudeText);
        if (d == null) {
          anyMissing = true;
          break;
        }
        sum += d;
      }
      if (!anyMissing) totalDistance = sum;
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.route_progress_label,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          hGap12,
          Row(
            children: [
              Expanded(
                child: _progressTile(
                  context.tr.total_visits_label,
                  total.toString(),
                ),
              ),
              wGap8,
              Expanded(
                child: _progressTile(
                  context.tr.remaining_label,
                  remaining.toString(),
                  highlight: remaining > 0,
                ),
              ),
            ],
          ),
          hGap8,
          Row(
            children: [
              Expanded(
                child: _progressTile(
                  context.tr.est_time_label,
                  '0.0 mi',
                ),
              ),
              wGap8,
              Expanded(
                child: _progressTile(
                  context.tr.total_distance_label,
                  totalDistance != null
                      ? "${totalDistance.toStringAsFixed(1)} mi"
                      : '0.0 mi',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _progressTile(String label, String value, {bool highlight = false}) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: highlight
            ? context.customColors.accentBlueBg
            : context.customColors.surfaceMuted,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              color: context.customColors.textMuted,
            ),
          ),
          hGap4,
          Text(
            value,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: highlight
                  ? context.customColors.accentBlue
                  : context.customColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextVisitCard(BuildContext context, NurseVisitListItem stop) {
    final isActive = _activeStatuses.contains(stop.status?.toLowerCase());
    final distance = _distanceMiles(stop.latitudeText, stop.longitudeText);
    final timeLabel = stop.timeFormatted ?? stop.scheduledTime;
    final hasCoords = stop.latitudeText != null && stop.longitudeText != null;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.brandPrimary,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Text(
              isActive
                  ? context.tr.en_route_label.toUpperCase()
                  : context.tr.next_visit_label.toUpperCase(),
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.onBrandPrimary,
              ),
            ),
          ),
          hGap8,
          Text(
            stop.patientName ?? context.tr.patient,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.onBrandPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          hGap4,
          Row(
            children: [
              Icon(
                Icons.access_time_filled_rounded,
                size: 13.sp,
                color: context.customColors.onBrandPrimary.withValues(
                  alpha: 0.7,
                ),
              ),
              wGap4,
              Text(
                (timeLabel != null && timeLabel.isNotEmpty)
                    ? timeLabel
                    : context.tr.not_scheduled,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.customColors.onBrandPrimary.withValues(
                    alpha: 0.8,
                  ),
                ),
              ),
              if (distance != null) ...[
                wGap12,
                Icon(
                  Icons.directions_car_filled_rounded,
                  size: 13.sp,
                  color: context.customColors.onBrandPrimary.withValues(
                    alpha: 0.7,
                  ),
                ),
                wGap4,
                Text(
                  "${distance.toStringAsFixed(1)} ${context.tr.mi_away_suffix}",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.customColors.onBrandPrimary.withValues(
                      alpha: 0.8,
                    ),
                  ),
                ),
              ],
            ],
          ),
          hGap16,
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: hasCoords
                      ? () => _launchMap(
                          stop.latitudeText!,
                          stop.longitudeText!,
                        )
                      : null,
                  icon: Icon(
                    Icons.navigation_rounded,
                    size: 15.sp,
                    color: context.customColors.onBrandPrimary,
                  ),
                  label: Text(
                    context.tr.navigate_label,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.onBrandPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    side: BorderSide(
                      color: context.customColors.onBrandPrimary.withValues(
                        alpha: 0.4,
                      ),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                ),
              ),
              wGap12,
              Expanded(
                child: OutlinedButton(
                  onPressed: stop.id == null
                      ? null
                      : () => context.pushNamed(
                          nurseVisitDetailPageRoute,
                          arguments: stop.id,
                        ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: context.customColors.onBrandPrimary,
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  child: Text(
                    isActive
                        ? context.tr.start_visit_label
                        : context.tr.view_details_label,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: context.customColors.brandPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs(BuildContext context) {
    final tabs = {
      _RouteFilter.today: context.tr.today_tab,
      _RouteFilter.upcoming: context.tr.upcoming_tab,
      _RouteFilter.urgent: context.tr.urgent_tab,
    };
    return Row(
      children: tabs.entries.map((entry) {
        final isSelected = _filter == entry.key;
        return Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: GestureDetector(
            onTap: () => setState(() => _filter = entry.key),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? context.customColors.brandPrimary
                    : context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                entry.value,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: isSelected
                      ? context.customColors.onBrandPrimary
                      : context.customColors.textSecondary,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  List<Widget> _buildStopList(
    BuildContext context,
    List<NurseVisitListItem> stops,
  ) {
    if (stops.isEmpty) {
      return [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 24.h),
          child: Center(
            child: Text(
              context.tr.no_stops_for_filter,
              style: TextStyle(
                fontSize: 13.sp,
                color: context.customColors.textMuted,
              ),
            ),
          ),
        ),
      ];
    }
    return List.generate(stops.length, (index) {
      final stop = stops[index];
      final isActive = _activeStatuses.contains(stop.status?.toLowerCase());
      final timeLabel = stop.timeFormatted ?? stop.scheduledTime;
      final distance = _distanceMiles(stop.latitudeText, stop.longitudeText);

      return InkWell(
        onTap: stop.id == null
            ? null
            : () => context.pushNamed(
                nurseVisitDetailPageRoute,
                arguments: stop.id,
              ),
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          margin: EdgeInsets.only(bottom: 10.h),
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: context.customColors.surface,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: isActive
                  ? context.customColors.brandPrimary
                  : context.customColors.border,
              width: isActive ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 14.r,
                backgroundColor: isActive
                    ? context.customColors.brandPrimary
                    : context.customColors.surfaceMuted,
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w800,
                    color: isActive
                        ? context.customColors.onBrandPrimary
                        : context.customColors.textPrimary,
                  ),
                ),
              ),
              wGap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            stop.patientName ?? context.tr.patient,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                              color: context.customColors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isActive)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: context.customColors.accentBlueBg,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Text(
                              context.tr.en_route_label,
                              style: TextStyle(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w800,
                                color: context.customColors.accentBlue,
                              ),
                            ),
                          ),
                      ],
                    ),
                    Text(
                      "${stop.serviceName ?? context.tr.service_label} • ${(timeLabel != null && timeLabel.isNotEmpty) ? timeLabel : context.tr.not_scheduled}",
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: context.customColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (distance != null)
                Text(
                  "${distance.toStringAsFixed(1)} mi",
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textMuted,
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }
}
