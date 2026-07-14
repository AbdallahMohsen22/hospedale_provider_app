import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/saved_location_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/saved_locations_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/saved_locations_state.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/location_picker_map.dart';

class SavedLocationsView extends StatefulWidget {
  const SavedLocationsView({super.key});

  @override
  State<SavedLocationsView> createState() => _SavedLocationsViewState();
}

class _SavedLocationsViewState extends State<SavedLocationsView> {
  GoogleMapController? _mapController;

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(context, context.tr.saved_locations),
      body: BlocConsumer<SavedLocationsCubit, SavedLocationsState>(
        listener: (context, state) {
          state.whenOrNull(
            addSuccess: (addedLocation) {
              AppHelper.showToast(context.tr.success);
              // Reload locations list
              context.read<SavedLocationsCubit>().getSavedLocations();
            },
            error: (message) {
              AppHelper.showToast(message, isError: true);
            },
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const Center(
              child: CircularProgressIndicator(color: Color(0xFF13354E)),
            ),
            success: (locations) => _buildBody(context, locations),
            error: (message) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    message,
                    style: TextStyle(fontSize: 16.sp, color: Colors.red),
                  ),
                  hGap16,
                  ElevatedButton(
                    onPressed: () =>
                        context.read<SavedLocationsCubit>().getSavedLocations(),
                    child: Text(context.tr.retry),
                  ),
                ],
              ),
            ),
            orElse: () => const Center(
              child: CircularProgressIndicator(color: Color(0xFF13354E)),
            ),
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, String title) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: Container(
        margin: EdgeInsets.all(8.r),
        decoration: const BoxDecoration(
          color: Color(0xFFF1F5F9),
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xFF13354E),
            size: 18,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF13354E),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, List<SavedLocationData> locations) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildMapSnippet(locations),
          Padding(
            padding: EdgeInsets.all(24.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.my_saved_locations,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF13354E),
                  ),
                ),
                hGap24,
                if (locations.isEmpty)
                  _buildEmptyState()
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: locations.length,
                    separatorBuilder: (_, __) => hGap16,
                    itemBuilder: (context, index) {
                      final loc = locations[index];
                      return _buildAddressCard(context, loc);
                    },
                  ),
                hGap24,
                _buildAddAddressButton(context),
                hGap32,
                _buildVerificationBanner(),
                hGap40,
                _buildActionButtons(context),
                hGap40,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.location_off_outlined,
            size: 48.sp,
            color: const Color(0xFF94A3B8),
          ),
          hGap16,
          Text(
            context.tr.no_saved_locations,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF64748B),
            ),
          ),
          hGap8,
          Text(
            context.tr.add_locations_desc,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.sp,
              color: const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapSnippet(List<SavedLocationData> locations) {
    final defaultLoc = locations.firstWhere(
      (l) => l.isDefault ?? false,
      orElse: () =>
          locations.isNotEmpty ? locations.first : SavedLocationData(),
    );

    final latVal = double.tryParse(defaultLoc.latitude ?? '');
    final lngVal = double.tryParse(defaultLoc.longitude ?? '');
    final targetPos = (latVal != null && lngVal != null)
        ? LatLng(latVal, lngVal)
        : null;
    final initialPos = targetPos ?? const LatLng(30.0444, 31.2357);

    if (_mapController != null && targetPos != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _mapController!.animateCamera(CameraUpdate.newLatLng(targetPos));
      });
    }

    final markers = <Marker>{};
    if (targetPos != null) {
      markers.add(
        Marker(
          markerId: MarkerId(defaultLoc.id?.toString() ?? 'default'),
          position: targetPos,
          infoWindow: InfoWindow(
            title: defaultLoc.label ?? context.tr.primary_address,
            snippet: defaultLoc.address,
          ),
        ),
      );
    }

    return Container(
      height: 200.h,
      width: double.infinity,
      color: const Color(0xFFF1F5F9),
      child: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: initialPos,
              zoom: 14,
            ),
            onMapCreated: (controller) {
              _mapController = controller;
              if (targetPos != null) {
                controller.animateCamera(CameraUpdate.newLatLng(targetPos));
              }
            },
            markers: markers,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
          ),
          Positioned(
            top: 20.h,
            left: 20.w,
            right: 20.w,
            child: Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr.primary_address,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                  hGap4,
                  Text(
                    defaultLoc.address ?? context.tr.no_primary_address,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1E293B),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressCard(BuildContext context, SavedLocationData loc) {
    final isPrimary = loc.isDefault ?? false;
    IconData getIcon(String? label) {
      final lbl = (label ?? '').toLowerCase();
      if (lbl.contains('home') ||
          lbl.contains('منزل') ||
          lbl.contains('بيت') ||
          lbl.contains('בית')) {
        return Icons.home_outlined;
      }
      if (lbl.contains('work') ||
          lbl.contains('office') ||
          lbl.contains('عمل') ||
          lbl.contains('مكتب') ||
          lbl.contains('עבודה') ||
          lbl.contains('משרד')) {
        return Icons.business_outlined;
      }
      return Icons.location_on_outlined;
    }

    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isPrimary ? const Color(0xFF13354E) : const Color(0xFFF1F5F9),
          width: isPrimary ? 2 : 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(getIcon(loc.label), color: const Color(0xFF13354E)),
              ),
              wGap16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          loc.label ?? "",
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF13354E),
                          ),
                        ),
                        wGap8,
                        const Spacer(),
                        if (isPrimary)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Text(
                              context.tr.primary.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w900,
                                color: const Color(0xFF13354E),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                      ],
                    ),
                    hGap8,
                    Text(
                      loc.address ?? "",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF64748B),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          hGap20,
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          hGap16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    isPrimary
                        ? Icons.verified_rounded
                        : Icons.circle_outlined,
                    size: 18,
                    color: isPrimary
                        ? AppColors.primaryColor
                        : const Color(0xFFCBD5E1),
                  ),
                  wGap8,
                  Text(
                    context.tr.set_as_primary,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: isPrimary
                          ? AppColors.primaryColor
                          : const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
              Switch.adaptive(
                value: isPrimary,
                activeThumbColor: Colors.white,
                activeTrackColor: AppColors.primaryColor,
                inactiveThumbColor: const Color(0xFFCBD5E1),
                inactiveTrackColor: const Color(0xFFE2E8F0),
                onChanged: (value) {
                  if (value && !isPrimary && loc.id != null) {
                    context.read<SavedLocationsCubit>().updateLocalDefault(
                      loc.id!,
                    );
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddAddressButton(BuildContext context) {
    return InkWell(
      onTap: () => _showAddLocationDialog(context),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xFFCBD5E1), width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.add_location_alt_outlined,
              color: Color(0xFF13354E),
            ),
            wGap12,
            Text(
              context.tr.add_new_address,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF13354E),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerificationBanner() {
    return Row(
      children: [
        SizedBox(
          width: 80.w,
          child: Stack(
            children: [
              CircleAvatar(radius: 16.r, backgroundColor: Colors.amber[100]),
              Positioned(
                left: 20.w,
                child: CircleAvatar(
                  radius: 16.r,
                  backgroundColor: Colors.teal[100],
                ),
              ),
              Positioned(
                left: 40.w,
                child: CircleAvatar(
                  radius: 16.r,
                  backgroundColor: Colors.blue[100],
                ),
              ),
            ],
          ),
        ),
        wGap16,
        Expanded(
          child: Text(
            context.tr.address_verification_desc,
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF94A3B8),
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF13354E),
          padding: EdgeInsets.symmetric(vertical: 22.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          elevation: 4,
          shadowColor: const Color(0xFF13354E).withValues(alpha: 0.5),
        ),
        child: Text(
          context.tr.done_btn,
          style: TextStyle(
            fontSize: 18.sp,
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }

  void _showAddLocationDialog(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final labelCtrl = TextEditingController();
    final addressCtrl = TextEditingController();
    var isDefault = false;
    double? latitude;
    double? longitude;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) {
        return StatefulBuilder(
          builder: (sheetContext, setModalState) {
            return Container(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
                top: 24.r,
                left: 24.r,
                right: 24.r,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28.r),
                  topRight: Radius.circular(28.r),
                ),
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.tr.add_saved_location_title,
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF13354E),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(modalContext),
                          ),
                        ],
                      ),
                      hGap16,
                      CustomFormField(
                        controller: labelCtrl,
                        hint: context.tr.label_hint,
                        validator: (val) => val == null || val.trim().isEmpty
                            ? context.tr.label_required
                            : null,
                      ),
                      hGap12,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: CustomFormField(
                              controller: addressCtrl,
                              hint: context.tr.address_hint,
                              maxLines: 2,
                              validator: (val) =>
                                  val == null || val.trim().isEmpty
                                  ? context.tr.address_required
                                  : null,
                            ),
                          ),
                          wGap8,
                          IconButton(
                            onPressed: () async {
                              LatLng? initialLatLng;
                              if (latitude != null && longitude != null) {
                                initialLatLng = LatLng(latitude!, longitude!);
                              }
                              final result =
                                  await Navigator.push<LocationPickerResult>(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LocationPickerMap(
                                        initialLocation: initialLatLng,
                                      ),
                                    ),
                                  );
                              if (result != null) {
                                setModalState(() {
                                  latitude = result.latLng.latitude;
                                  longitude = result.latLng.longitude;
                                  addressCtrl.text = result.address;
                                });
                              }
                            },
                            icon: const Icon(
                              Icons.location_on,
                              color: Color(0xFF13354E),
                            ),
                            tooltip: context.tr.select_location,
                          ),
                        ],
                      ),
                      hGap16,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.tr.set_as_primary_loc,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                          Switch.adaptive(
                            value: isDefault,
                            activeThumbColor: AppColors.primaryColor,
                            activeTrackColor: AppColors.primaryColor.withValues(
                              alpha: 0.4,
                            ),
                            inactiveThumbColor: const Color(0xFFCBD5E1),
                            inactiveTrackColor: const Color(0xFFE2E8F0),
                            onChanged: (val) =>
                                setModalState(() => isDefault = val),
                          ),
                        ],
                      ),
                      hGap24,
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (formKey.currentState?.validate() ?? false) {
                              context
                                  .read<SavedLocationsCubit>()
                                  .addSavedLocation(
                                    label: labelCtrl.text.trim(),
                                    address: addressCtrl.text.trim(),
                                    latitude: latitude?.toString(),
                                    longitude: longitude?.toString(),
                                    isDefault: isDefault ? 1 : 0,
                                  );
                              Navigator.pop(modalContext);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF13354E),
                            padding: EdgeInsets.symmetric(vertical: 18.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                          ),
                          child: Text(
                            context.tr.save_location_btn,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                      hGap32,
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
