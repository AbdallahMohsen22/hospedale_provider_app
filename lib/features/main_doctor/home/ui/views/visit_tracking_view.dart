import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_details_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_tracking_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';
import 'package:hospedale_provider_app/features/shared/call/ui/views/video_call_view.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

class VisitTrackingView extends StatefulWidget {
  const VisitTrackingView({required this.visitId, super.key});
  final int visitId;

  @override
  State<VisitTrackingView> createState() => _VisitTrackingViewState();
}

class _VisitTrackingViewState extends State<VisitTrackingView> {
  VisitTrackingData? trackingData;
  VisitDetailsData? visitDetails;
  String currentStatus = 'en_route';
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};
  String? _loadError;

  String _normStatus() {
    // Use visitDetails.status as primary source (tracking API deserialization fails)
    // Fall back to currentStatus if visitDetails is not available
    final s = visitDetails?.status ?? currentStatus;
    logI('DEBUG: Using status from visitDetails - visitDetails?.status=$s');
    return s.replaceAll('_', ' ').trim().toLowerCase();
  }

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() {
    setState(() => _loadError = null);
    context.read<AssignmentsCubit>().getVisitTracking(widget.visitId);
    context.read<AssignmentsCubit>().getVisitDetails(widget.visitId);
  }

  Future<void> _launchMap(String lat, String lng) async {
    final url = 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      AppHelper.showToast(context.tr.could_not_launch_maps, isError: true);
    }
  }

  Future<void> _markArrived() async {
    try {
      final locService = di<LocationService>();
      final locData = await locService.getLocation();
      if (locData.latitude != null && locData.longitude != null) {
        context.read<AssignmentsCubit>().markAsArrived(
          widget.visitId,
          locData.latitude!,
          locData.longitude!,
        );
      }
    } catch (e) {
      AppHelper.showToast(context.tr.loc_access_required, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AssignmentsCubit, AssignmentsState>(
      listener: (context, state) {
        state.maybeWhen(
          getVisitTrackingSuccess: (data) {
            logI('DEBUG: getVisitTrackingSuccess - data.status=${data.status}');
            setState(() {
              trackingData = data;
              _updateMarkers();
            });
          },
          getVisitDetailsSuccess: (data) {
            setState(() {
              visitDetails = data;
              _updateMarkers();
            });
          },
          markAsArrivedSuccess: (data) {
            AppHelper.showToast(context.tr.marked_as_arrived);
            // Hand off to Visit Execution for check-in/verification and
            // treatment, instead of continuing the start/complete flow here.
            Navigator.pushReplacementNamed(
              context,
              visitExecutionPageRoute,
              arguments: widget.visitId,
            );
          },
          startTreatmentSuccess: (data) {
            AppHelper.showToast(context.tr.treatment_started);
            _refreshData();
          },
          completeTreatmentSuccess: (data) {
            AppHelper.showToast(context.tr.treatment_completed);
            _refreshData();
          },
          markAsArrivedError: (msg) => AppHelper.showToast(msg, isError: true),
          startTreatmentError: (msg) => AppHelper.showToast(msg, isError: true),
          completeTreatmentError: (msg) =>
              AppHelper.showToast(msg, isError: true),
          // The visit either couldn't be found or isn't assigned to this
          // doctor - there's nothing useful to keep polling for, so stop
          // and show a clear explanation instead of leaving the screen on
          // "---" placeholders indefinitely.
          getVisitTrackingError: (msg) {
            if (visitDetails == null) setState(() => _loadError = msg);
          },
          getVisitDetailsError: (msg) {
            setState(() => _loadError = msg);
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          getVisitTrackingLoading: () => true,
          getVisitDetailsLoading: () => true,
          markAsArrivedLoading: () => true,
          startTreatmentLoading: () => true,
          completeTreatmentLoading: () => true,
          orElse: () => false,
        );

        return Scaffold(
          backgroundColor: context.customColors.surface,
          appBar: AppBar(
            backgroundColor: context.customColors.surface,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: context.customColors.textPrimary,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Column(
              children: [
                Text(
                  context.tr.visit_tracking_title,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  context.tr.hospedale_platform,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textMuted,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: Icon(
                  Icons.refresh,
                  color: context.customColors.textPrimary,
                ),
                onPressed: _refreshData,
              ),
              wGap8,
            ],
          ),
          body: _loadError != null && visitDetails == null
              ? _buildNotFoundState()
              : isLoading && trackingData == null
              ? _buildTrackingSkeleton()
              : ResponsiveScaffoldBody(
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        hGap16,
                        _buildCurrentAppointmentCard(),
                        hGap16,
                        (visitDetails?.isOnlineConsultation ?? false)
                            ? _buildOnlineConsultationSection()
                            : _buildMapSection(),
                        hGap24,
                        _buildTrackingTimeline(isLoading),
                        hGap24,
                        _buildBottomActions(isLoading),
                        hGap32,
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildNotFoundState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 56.sp,
              color: context.customColors.hintDisabled,
            ),
            hGap16,
            Text(
              context.tr.visit_not_found_title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            hGap8,
            Text(
              context.tr.visit_not_found_desc,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.sp,
                color: context.customColors.textSecondary,
                height: 1.4,
              ),
            ),
            hGap24,
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _refreshData,
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(double.infinity, 48.h),
                      foregroundColor: context.customColors.textPrimary,
                      side: BorderSide(
                        color: context.customColors.borderStrong,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(context.tr.retry),
                  ),
                ),
                wGap12,
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 48.h),
                      backgroundColor: context.customColors.brandPrimary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(context.tr.back_label),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingSkeleton() {
    return AppSkeletonizer(
      enabled: true,
      child: Column(
        children: [
          hGap16,
          Container(
            margin: EdgeInsets.symmetric(horizontal: 24.w),
            padding: EdgeInsets.all(20.r),
            decoration: BoxDecoration(
              color: context.customColors.brandPrimary,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Bone.text(width: 90),
                      hGap8,
                      const Bone.text(width: 160, fontSize: 22),
                      hGap8,
                      const Bone.text(width: 110),
                    ],
                  ),
                ),
                Bone.circle(size: 40.r),
              ],
            ),
          ),
          hGap16,
          Expanded(
            flex: 4,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 24.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.r),
                color: context.customColors.surfaceMuted,
                border: Border.all(color: context.customColors.borderStrong),
              ),
              child: Bone(
                width: double.infinity,
                height: double.infinity,
                borderRadius: BorderRadius.circular(24.r),
              ),
            ),
          ),
          hGap24,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              children: [
                for (var i = 0; i < 5; i++) ...[
                  if (i > 0)
                    Expanded(
                      child: Bone(height: 2.h, width: double.infinity),
                    ),
                  Column(
                    children: [
                      Bone.circle(size: 20.r),
                      hGap4,
                      const Bone.text(width: 40),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const Spacer(),
          hGap32,
        ],
      ),
    );
  }

  Widget _buildCurrentAppointmentCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.brandPrimary,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.patient_info_label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                Text(
                  visitDetails?.patient?.fullName ?? "---",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                Text(
                  visitDetails?.service?.name ?? "---",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          CircleAvatar(
            backgroundColor: Colors.white.withValues(alpha: 0.1),
            child: const Icon(Icons.person, color: Colors.white),
          ),
        ],
      ),
    );
  }

  void _updateMarkers() {
    final markers = <Marker>{};
    LatLng? patientPos;
    LatLng? providerPos;

    if (visitDetails?.latitude != null && visitDetails?.longitude != null) {
      final lat = double.tryParse(visitDetails!.latitude!) ?? 0.0;
      final lng = double.tryParse(visitDetails!.longitude!) ?? 0.0;
      patientPos = LatLng(lat, lng);
      markers.add(
        Marker(
          markerId: const MarkerId('patient'),
          position: patientPos,
          infoWindow: InfoWindow(
            title: visitDetails?.patient?.fullName ?? 'Patient',
            snippet: _formatAddress(visitDetails?.address),
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      );
    }

    if (trackingData?.providerLat != null &&
        trackingData?.providerLng != null) {
      final lat = double.tryParse(trackingData!.providerLat!) ?? 0.0;
      final lng = double.tryParse(trackingData!.providerLng!) ?? 0.0;
      providerPos = LatLng(lat, lng);
      markers.add(
        Marker(
          markerId: const MarkerId('doctor'),
          position: providerPos,
          infoWindow: InfoWindow(title: context.tr.my_current_location),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueAzure,
          ),
        ),
      );
    }

    setState(() {
      _markers = markers;
    });

    if (_mapController != null) {
      if (providerPos != null && patientPos != null) {
        _mapController!.animateCamera(
          CameraUpdate.newLatLngBounds(
            LatLngBounds(
              southwest: LatLng(
                providerPos.latitude < patientPos.latitude
                    ? providerPos.latitude
                    : patientPos.latitude,
                providerPos.longitude < patientPos.longitude
                    ? providerPos.longitude
                    : patientPos.longitude,
              ),
              northeast: LatLng(
                providerPos.latitude > patientPos.latitude
                    ? providerPos.latitude
                    : patientPos.latitude,
                providerPos.longitude > patientPos.longitude
                    ? providerPos.longitude
                    : patientPos.longitude,
              ),
            ),
            50,
          ),
        );
      } else if (patientPos != null) {
        _mapController!.animateCamera(CameraUpdate.newLatLng(patientPos));
      }
    }
  }

  String _formatAddress(AddressModel? address) {
    if (address == null) return "---";
    final parts = [
      if (address.houseNumber?.isNotEmpty ?? false)
        "House ${address.houseNumber}",
      if (address.apartmentNumber?.isNotEmpty ?? false)
        "Apt ${address.apartmentNumber}",
      if (address.street?.isNotEmpty ?? false) address.street,
      if (address.city?.isNotEmpty ?? false) address.city,
    ];
    return parts.join(", ");
  }

  Widget _buildMapSection() {
    var initialPos = const LatLng(30.0444, 31.2357);
    if (visitDetails?.latitude != null && visitDetails?.longitude != null) {
      initialPos = LatLng(
        double.tryParse(visitDetails!.latitude!) ?? 30.0444,
        double.tryParse(visitDetails!.longitude!) ?? 31.2357,
      );
    }

    return SizedBox(
      height: 320.h,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 24.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          color: context.customColors.surfaceMuted,
          border: Border.all(color: context.customColors.borderStrong),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24.r),
          child: Stack(
            children: [
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: initialPos,
                  zoom: 14,
                ),
                onMapCreated: (controller) {
                  _mapController = controller;
                  _updateMarkers();
                },
                markers: _markers,
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                mapToolbarEnabled: false,
              ),
              Positioned(
                top: 16.h,
                left: 16.w,
                right: 16.w,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildMapInfoCard(
                            Icons.location_on,
                            context.tr.patient_address_caps,
                            _formatAddress(visitDetails?.address),
                          ),
                        ),
                      ],
                    ),
                    hGap8,
                    Row(
                      children: [
                        _buildSmallStatusCard(
                          Icons.radar,
                          context.tr.status_label_caps,
                          currentStatus.replaceAll('_', ' ').toUpperCase(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 16.h,
                right: 16.w,
                child: FloatingActionButton.small(
                  onPressed: () {
                    if (visitDetails?.latitude != null &&
                        visitDetails?.longitude != null) {
                      _mapController?.animateCamera(
                        CameraUpdate.newLatLngZoom(
                          LatLng(
                            double.parse(visitDetails!.latitude!),
                            double.parse(visitDetails!.longitude!),
                          ),
                          16,
                        ),
                      );
                    }
                  },
                  backgroundColor: context.customColors.surface,
                  child: Icon(
                    Icons.my_location,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Online consultations have no coordinates to track (their `address` is
  /// `{"type": "virtual", ...}`, `latitude`/`longitude` are null), so this
  /// replaces the map for them - same flex slot, same card language, but
  /// its one job is getting the doctor into the call via [VideoCallView].
  /// Joining before the backend's join window opens is handled there (see
  /// CallCubit.getCallToken), not duplicated here.
  Widget _buildOnlineConsultationSection() {
    final patient = visitDetails?.patient;
    final modeLabel = visitDetails?.appointmentModeInfo?.localizedLabel(
      Localizations.localeOf(context).languageCode,
    );

    return SizedBox(
      height: 320.h,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 24.w),
        padding: EdgeInsets.all(24.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          color: context.customColors.surfaceMuted,
          border: Border.all(color: context.customColors.borderStrong),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: context.customColors.brandPrimary.withValues(
                    alpha: 0.1,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.videocam_rounded,
                  size: 40.sp,
                  color: context.customColors.brandPrimary,
                ),
              ),
              hGap16,
              Text(
                modeLabel ?? context.tr.online_consultation_label,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              hGap4,
              Text(
                patient?.fullName ?? context.tr.patient,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: context.customColors.textSecondary,
                ),
              ),
              hGap24,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => context.pushNamed(
                    videoCallPageRoute,
                    arguments: VideoCallRouteArgs(
                      bookingId: visitDetails?.id ?? widget.visitId,
                      otherPartyName: patient?.fullName,
                    ),
                  ),
                  icon: const Icon(Icons.video_call_rounded),
                  label: Text(context.tr.join_consultation_action),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.customColors.success,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSmallStatusCard(IconData icon, String label, String value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: context.customColors.textPrimary),
          wGap8,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textMuted,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMapInfoCard(IconData icon, String label, String value) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: context.customColors.textPrimary),
          wGap8,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.tr.patient_address_caps,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textMuted,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingTimeline(bool isLoading) {
    final status = _normStatus();
    const isAssigned = true;
    final isEnRoute =
        status == 'en route' ||
        status == 'arrived' ||
        status == 'in treatment' ||
        status == 'completed';
    final isArrived =
        status == 'arrived' ||
        status == 'in treatment' ||
        status == 'completed';
    final isTreating = status == 'in treatment' || status == 'completed';
    final isCompleted = status == 'completed';

    // Only one step is ever the immediate next manual transition - you
    // can't jump ahead (e.g. straight to "Completed" from "Assigned").
    // "Assigned"/"En Route" have no separate manual action: accepting the
    // assignment already implies en route, so there's nothing to confirm.
    final VoidCallback? nextAction;
    final bool arrivedIsNext;
    final bool treatingIsNext;
    final bool completedIsNext;
    if (!isArrived) {
      nextAction = isLoading ? null : _confirmMarkArrived;
      arrivedIsNext = true;
      treatingIsNext = false;
      completedIsNext = false;
    } else if (!isTreating) {
      nextAction = isLoading ? null : _confirmStartTreatment;
      arrivedIsNext = false;
      treatingIsNext = true;
      completedIsNext = false;
    } else if (!isCompleted) {
      nextAction = isLoading ? null : _confirmCompleteTreatment;
      arrivedIsNext = false;
      treatingIsNext = false;
      completedIsNext = true;
    } else {
      nextAction = null;
      arrivedIsNext = false;
      treatingIsNext = false;
      completedIsNext = false;
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.visit_progress,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: context.customColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  status.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          hGap24,
          Row(
            children: [
              _buildTimelineStep(
                icon: Icons.check_circle,
                label: context.tr.assigned_label,
                isActive: isAssigned,
                onTap: () => AppHelper.showToast(
                  context.tr.status_updates_automatically,
                ),
              ),
              _buildTimelineProgress(isEnRoute),
              _buildTimelineStep(
                icon: Icons.directions_car,
                label: context.tr.en_route_label,
                isActive: isEnRoute,
                onTap: () => AppHelper.showToast(
                  context.tr.status_updates_automatically,
                ),
              ),
              _buildTimelineProgress(isArrived),
              _buildTimelineStep(
                icon: Icons.location_on,
                label: context.tr.arrived_label,
                isActive: isArrived,
                isNext: arrivedIsNext,
                onTap: isArrived
                    ? null
                    : (arrivedIsNext
                          ? nextAction
                          : () => AppHelper.showToast(
                              context.tr.complete_previous_step_first,
                            )),
              ),
              _buildTimelineProgress(isTreating),
              _buildTimelineStep(
                icon: Icons.medical_services,
                label: context.tr.treating_label,
                isActive: isTreating,
                isNext: treatingIsNext,
                onTap: isTreating
                    ? null
                    : (treatingIsNext
                          ? nextAction
                          : () => AppHelper.showToast(
                              context.tr.complete_previous_step_first,
                            )),
              ),
              _buildTimelineProgress(isCompleted),
              _buildTimelineStep(
                icon: Icons.check_circle_outline,
                label: context.tr.completed_label,
                isActive: isCompleted,
                isNext: completedIsNext,
                onTap: isCompleted
                    ? null
                    : (completedIsNext
                          ? nextAction
                          : () => AppHelper.showToast(
                              context.tr.complete_previous_step_first,
                            )),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep({
    required IconData icon,
    required String label,
    required bool isActive,
    bool isNext = false,
    VoidCallback? onTap,
  }) {
    final color = isActive
        ? context.customColors.brandPrimary
        : (isNext
              ? context.customColors.accentBlue
              : context.customColors.borderStrong);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(isNext ? 4.r : 0),
              decoration: isNext
                  ? BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: context.customColors.accentBlue,
                        width: 1.5,
                      ),
                    )
                  : null,
              child: Icon(icon, size: 20, color: color),
            ),
            hGap4,
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w800,
                color: isActive
                    ? context.customColors.textPrimary
                    : (isNext
                          ? context.customColors.accentBlue
                          : context.customColors.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool> _confirmDialog(String title, String desc) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: context.customColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
        content: Text(
          desc,
          style: TextStyle(
            fontSize: 13.sp,
            color: context.customColors.textSecondary,
          ),
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(
              context.tr.cancel,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: context.customColors.textSecondary,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: context.customColors.brandPrimary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(context.tr.confirm),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _confirmMarkArrived() async {
    final confirmed = await _confirmDialog(
      context.tr.mark_arrived,
      context.tr.confirm_mark_arrived_desc,
    );
    if (confirmed) await _markArrived();
  }

  Future<void> _confirmStartTreatment() async {
    final confirmed = await _confirmDialog(
      context.tr.start_treatment,
      context.tr.confirm_start_treatment_desc,
    );
    if (confirmed && mounted) {
      context.read<AssignmentsCubit>().startTreatment(widget.visitId);
    }
  }

  Future<void> _confirmCompleteTreatment() async {
    final confirmed = await _confirmDialog(
      context.tr.complete_assessment,
      context.tr.confirm_complete_treatment_desc,
    );
    if (confirmed && mounted) {
      context.read<AssignmentsCubit>().completeTreatment(widget.visitId);
    }
  }

  Widget _buildTimelineProgress(bool isActive) {
    return Expanded(
      child: Container(
        height: 2.h,
        color: isActive
            ? context.customColors.brandPrimary
            : context.customColors.borderStrong,
      ),
    );
  }

  Widget _buildBottomActions(bool isLoading) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          Row(
            children: [
              // No coordinates to open for an online consultation - see
              // _buildOnlineConsultationSection.
              if (!(visitDetails?.isOnlineConsultation ?? false)) ...[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      if (visitDetails?.latitude != null &&
                          visitDetails?.longitude != null) {
                        _launchMap(
                          visitDetails!.latitude!,
                          visitDetails!.longitude!,
                        );
                      }
                    },
                    icon: const Icon(Icons.explore_outlined),
                    label: Text(context.tr.open_maps),
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(double.infinity, 56.h),
                      foregroundColor: context.customColors.textPrimary,
                      side: BorderSide(
                        color: context.customColors.borderStrong,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                    ),
                  ),
                ),
                wGap12,
              ],
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    if (visitDetails?.patient?.phone != null) {
                      launchUrl(
                        Uri.parse("tel:${visitDetails!.patient!.phone}"),
                      );
                    }
                  },
                  icon: const Icon(Icons.phone_outlined),
                  label: Text(context.tr.call_patient),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(double.infinity, 56.h),
                    foregroundColor: context.customColors.textPrimary,
                    side: BorderSide(color: context.customColors.borderStrong),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                  ),
                ),
              ),
            ],
          ),
          hGap16,
          if (_normStatus() == 'assigned')
            ElevatedButton.icon(
              onPressed: isLoading ? null : _markArrived,
              icon: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.person_pin_circle_outlined),
              label: Text(context.tr.mark_arrived),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 56.h),
                backgroundColor: context.customColors.brandPrimary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
                ),
                elevation: 0,
              ),
            ),
          if (_normStatus() == 'arrived' ||
              _normStatus() == 'in treatment') ...[
            ElevatedButton.icon(
              onPressed: () => context.pushNamed(
                visitExecutionPageRoute,
                arguments: widget.visitId,
              ),
              icon: const Icon(Icons.medical_information_outlined),
              label: Text(context.tr.visit_execution_title),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 56.h),
                backgroundColor: context.customColors.brandPrimary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
                ),
                elevation: 0,
              ),
            ),
            hGap16,
          ],
          if (_normStatus() == 'arrived')
            ElevatedButton.icon(
              onPressed: isLoading
                  ? null
                  : () => context.read<AssignmentsCubit>().startTreatment(
                      widget.visitId,
                    ),
              icon: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.play_circle_outline),
              label: Text(context.tr.start_treatment),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 56.h),
                backgroundColor: context.customColors.success,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
                ),
                elevation: 0,
              ),
            ),
          if (_normStatus() == 'in treatment')
            ElevatedButton.icon(
              onPressed: isLoading
                  ? null
                  : () => context.read<AssignmentsCubit>().completeTreatment(
                      widget.visitId,
                    ),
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
              label: Text(context.tr.complete_assessment),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 56.h),
                backgroundColor: context.customColors.brandPrimary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
                ),
                elevation: 0,
              ),
            ),
          if (_normStatus() == 'completed')
            ElevatedButton.icon(
              onPressed: () {
                // Home's cubits live inside NavBar's IndexedStack and are
                // created once, so a plain pop() returns to that same
                // stale instance - clearing the stack and remounting
                // NavBar forces every Home cubit to reload fresh data,
                // matching the pattern used by VisitSummaryView.
                context.pushNamedAndRemoveUntil(
                  bottomNavBarPageRoute,
                  predicate: (route) => false,
                );
              },
              icon: const Icon(Icons.check_circle),
              label: Text(context.tr.visit_completed),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 56.h),
                backgroundColor: context.customColors.success,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
                ),
                elevation: 0,
              ),
            ),
        ],
      ),
    );
  }
}
