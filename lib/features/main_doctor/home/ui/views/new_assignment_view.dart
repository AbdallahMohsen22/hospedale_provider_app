import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/available_assignments_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class NewAssignmentView extends StatefulWidget {
  const NewAssignmentView({required this.assignment, super.key});
  final AssignmentModel assignment;

  @override
  State<NewAssignmentView> createState() => _NewAssignmentViewState();
}

class _NewAssignmentViewState extends State<NewAssignmentView> {
  Timer? _countdownTimer;
  Duration? _remaining;
  double? _distanceMiles;
  bool _locating = false;

  @override
  void initState() {
    super.initState();
    _initCountdown();
    _computeDistance();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _initCountdown() {
    final expiresAt = widget.assignment.expiresAt;
    if (expiresAt == null) return;
    final expiry = DateTime.tryParse(expiresAt);
    if (expiry == null) return;

    void tick() {
      final remaining = expiry.difference(DateTime.now());
      if (!mounted) return;
      setState(
        () => _remaining = remaining.isNegative ? Duration.zero : remaining,
      );
    }

    tick();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  Future<void> _computeDistance() async {
    final visit = widget.assignment.visit;
    final lat = double.tryParse(visit?.latitude ?? '');
    final lng = double.tryParse(visit?.longitude ?? '');
    if (lat == null || lng == null) return;

    setState(() => _locating = true);
    try {
      final position = await di<LocationService>().getLocation();
      final myLat = position.latitude;
      final myLng = position.longitude;
      if (myLat == null || myLng == null) return;
      final miles = _haversineMiles(myLat, myLng, lat, lng);
      if (!mounted) return;
      setState(() => _distanceMiles = miles);
    } catch (_) {
      // Location unavailable/denied - distance row just stays hidden.
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  double _haversineMiles(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadiusMiles = 3958.8;
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);
    final a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_degToRad(lat1)) *
            math.cos(_degToRad(lat2)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusMiles * c;
  }

  double _degToRad(double deg) => deg * (math.pi / 180);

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

  @override
  Widget build(BuildContext context) {
    final assignment = widget.assignment;
    final visit = assignment.visit;
    final patient = visit?.patient;
    final service = visit?.service;
    final address = visit?.address;

    DateTime? scheduledAt;
    if (visit?.scheduledAt != null) {
      scheduledAt = DateTime.parse(visit!.scheduledAt!);
    }

    return BlocListener<AssignmentsCubit, AssignmentsState>(
      listener: (context, state) {
        state.maybeWhen(
          acceptAssignmentSuccess: (message) {
            AppHelper.showToast(message);
            Navigator.pop(context, true);
          },
          declineAssignmentSuccess: (message) {
            AppHelper.showToast(message);
            Navigator.pop(context, true);
          },
          acceptAssignmentError: (message) =>
              AppHelper.showToast(message, isError: true),
          declineAssignmentError: (message) =>
              AppHelper.showToast(message, isError: true),
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: context.customColors.scaffoldBackground,
        appBar: AppBar(
          backgroundColor: context.customColors.scaffoldBackground,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: context.customColors.textPrimary,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr.new_assignment_title,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              _buildExpiryBanner(context),
              _buildScheduledTime(context, scheduledAt),
              hGap20,
              _buildPriorityBadge(context, visit?.priority),
              hGap20,
              _buildCompensationCard(context, service?.price),
              hGap32,
              _buildSectionHeader(
                Icons.person_outline,
                context.tr.patient_information_label,
              ),
              hGap16,
              _buildPatientCard(context, patient, service),
              hGap32,
              _buildSectionHeader(
                Icons.location_on_outlined,
                context.tr.location_label_caps,
              ),
              hGap16,
              _buildLocationCard(context, visit, address),
              if (visit?.notes != null && visit!.notes!.isNotEmpty) ...[
                hGap32,
                _buildSectionHeader(Icons.notes, context.tr.clinical_notes),
                hGap16,
                _buildNotesCard(visit.notes!),
              ],
              hGap100, // Bottom buttons space
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomActions(context),
      ),
    );
  }

  Widget _buildExpiryBanner(BuildContext context) {
    final remaining = _remaining;
    if (remaining == null) return const SizedBox.shrink();
    final minutes = remaining.inMinutes
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    final seconds = remaining.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    final isCritical = remaining.inSeconds <= 60;
    final color = isCritical
        ? context.customColors.dangerStrong
        : context.customColors.warning;
    final bg = isCritical
        ? context.customColors.dangerBg
        : context.customColors.warningBg;
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.timer_outlined, color: color, size: 16),
            wGap8,
            Text(
              context.tr.expiring_soon_caps,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w800,
                color: color,
                letterSpacing: 0.5,
              ),
            ),
            wGap8,
            Text(
              '$minutes:$seconds',
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduledTime(BuildContext context, DateTime? scheduledAt) {
    if (scheduledAt == null) return const SizedBox.shrink();
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.tr.scheduled_for,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textPrimary,
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: context.customColors.textPrimary,
                ),
                wGap8,
                Text(
                  DateFormat('EEE, MMM d • h:mm a').format(scheduledAt),
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ],
            ),
          ],
        ),
        hGap12,
        Container(
          height: 4.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: context.customColors.borderStrong,
            borderRadius: BorderRadius.circular(2.r),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: 1,
            child: Container(
              decoration: BoxDecoration(
                color: context.customColors.brandPrimary,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriorityBadge(BuildContext context, String? priority) {
    if (priority == null) return const SizedBox.shrink();
    final isHigh =
        priority.toLowerCase() == 'high' || priority.toLowerCase() == 'urgent';
    if (!isHigh) {
      return Row(
        children: [
          Icon(
            Icons.priority_high,
            color: context.customColors.textPrimary,
            size: 16,
          ),
          wGap8,
          Text(
            "${priority.toUpperCase()} ${context.tr.priority_assignment_caps}",
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
              letterSpacing: 0.5,
            ),
          ),
        ],
      );
    }
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: context.customColors.dangerBg,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.customColors.dangerBg),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: context.customColors.dangerStrong,
            size: 18,
          ),
          wGap8,
          Text(
            "${priority.toUpperCase()} ${context.tr.priority_assignment_caps}",
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.dangerStrong,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompensationCard(BuildContext context, String? price) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.h),
      decoration: BoxDecoration(
        color: context.customColors.surfaceMuted.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Text(
            context.tr.estimated_compensation,
            style: TextStyle(
              fontSize: 14.sp,
              color: context.customColors.textSecondary,
            ),
          ),
          hGap8,
          Text(
            "${price ?? '0.00'} ${context.tr.nis_currency}",
            style: TextStyle(
              fontSize: 36.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: context.customColors.textPrimary, size: 20),
        wGap12,
        Text(
          title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: context.customColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildPatientCard(
    BuildContext context,
    PatientModel? patient,
    ServiceModel? service,
  ) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patient?.fullName ?? context.tr.patient,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    Text(
                      "${patient?.age ?? ''} ${context.tr.yrs_old} • ${patient?.gender ?? ''}",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: context.customColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              if (patient?.phone != null)
                IconButton(
                  onPressed: () {}, // TODO: Implement call
                  icon: Icon(
                    Icons.phone_in_talk,
                    color: context.customColors.success,
                  ),
                ),
            ],
          ),
          hGap20,
          _buildPatientDetailRow(
            Icons.medical_services_outlined,
            context.tr.service_requested_label,
            service?.name ?? "N/A",
          ),
          if (service?.durationMinutes != null) ...[
            hGap16,
            _buildPatientDetailRow(
              Icons.timer_outlined,
              context.tr.duration_label,
              "${service!.durationMinutes} ${context.tr.minutes_label}",
            ),
          ],
          if (_locating || _distanceMiles != null) ...[
            hGap16,
            _buildPatientDetailRow(
              Icons.social_distance_outlined,
              context.tr.distance_label,
              _locating
                  ? context.tr.locating_you
                  : "${_distanceMiles!.toStringAsFixed(1)} ${context.tr.miles_away}",
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPatientDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: context.customColors.surfaceMuted,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(icon, color: context.customColors.textPrimary, size: 18),
        ),
        wGap16,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.customColors.textMuted,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLocationCard(
    BuildContext context,
    VisitModel? visit,
    AddressModel? address,
  ) {
    final lat = double.tryParse(visit?.latitude ?? '');
    final lng = double.tryParse(visit?.longitude ?? '');
    final hasCoords = lat != null && lng != null;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            child: SizedBox(
              height: 200.h,
              child: hasCoords
                  ? Stack(
                      alignment: Alignment.center,
                      children: [
                        GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target: LatLng(lat, lng),
                            zoom: 15,
                          ),
                          markers: {
                            Marker(
                              markerId: const MarkerId('visit_location'),
                              position: LatLng(lat, lng),
                              icon: BitmapDescriptor.defaultMarkerWithHue(
                                BitmapDescriptor.hueRed,
                              ),
                            ),
                          },
                          zoomControlsEnabled: false,
                          zoomGesturesEnabled: false,
                          scrollGesturesEnabled: false,
                          rotateGesturesEnabled: false,
                          tiltGesturesEnabled: false,
                          myLocationButtonEnabled: false,
                          mapToolbarEnabled: false,
                          liteModeEnabled: true,
                        ),
                        // Transparent tap target on top of the (gesture-
                        // disabled) preview map - opens full navigation
                        // in the Google Maps app.
                        Positioned.fill(
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => _launchMap(
                                visit!.latitude!,
                                visit.longitude!,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 12.h,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 8.h,
                            ),
                            decoration: BoxDecoration(
                              color: context.customColors.surface,
                              borderRadius: BorderRadius.circular(20.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.near_me_outlined,
                                  size: 14,
                                  color: context.customColors.textPrimary,
                                ),
                                wGap5,
                                Text(
                                  context.tr.tap_for_directions,
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w700,
                                    color: context.customColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : Container(
                      color: context.customColors.surfaceMuted,
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.location_off_outlined,
                        size: 32.sp,
                        color: context.customColors.hintDisabled,
                      ),
                    ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${address?.street ?? ''}, ${address?.houseNumber ?? ''}",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textPrimary,
                  ),
                ),
                hGap4,
                Text(
                  "${address?.city ?? ''}${address?.apartmentNumber != null ? ' • ${context.tr.apartment_label} ${address?.apartmentNumber}' : ''}",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: context.customColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesCard(String notes) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.borderStrong),
      ),
      child: Text(
        notes,
        style: TextStyle(
          fontSize: 14.sp,
          color: context.customColors.textPrimary,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return BlocBuilder<AssignmentsCubit, AssignmentsState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          acceptAssignmentLoading: () => true,
          declineAssignmentLoading: () => true,
          orElse: () => false,
        );

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: isLoading
                    ? null
                    : () {
                        if (widget.assignment.assignmentId != null) {
                          context.read<AssignmentsCubit>().acceptAssignment(
                            widget.assignment.assignmentId!,
                          );
                        }
                      },
                icon: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.check_circle_outline),
                label: Text(context.tr.accept_assignment),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 60.h),
                  backgroundColor: context.customColors.brandPrimary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  elevation: 0,
                ),
              ),
              hGap12,
              TextButton.icon(
                onPressed: isLoading
                    ? null
                    : () {
                        if (widget.assignment.assignmentId != null) {
                          context.read<AssignmentsCubit>().declineAssignment(
                            widget.assignment.assignmentId!,
                          );
                        }
                      },
                icon: const Icon(Icons.close),
                label: Text(context.tr.decline_label),
                style: TextButton.styleFrom(
                  minimumSize: Size(double.infinity, 60.h),
                  foregroundColor: context.customColors.textSecondary,
                  backgroundColor: context.customColors.borderStrong,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
