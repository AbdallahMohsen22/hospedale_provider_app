import 'dart:async';
import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_state.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/quick_booking_request_body.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/specialization_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_state.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/saved_location_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/saved_locations_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/saved_locations_state.dart';

class PatientHomeView extends StatefulWidget {
  const PatientHomeView({super.key});

  @override
  State<PatientHomeView> createState() => _PatientHomeViewState();
}

class _PatientHomeViewState extends State<PatientHomeView> {
  int? _selectedServiceId;
  List<ServiceModel> _services = [];
  List<SpecializationModel> _specializations = [];
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _houseNumberController = TextEditingController();
  final TextEditingController _apartmentNumberController =
      TextEditingController();
  final TextEditingController _houseCodeController = TextEditingController();
  SavedLocationData? _selectedSavedLocation;

  @override
  void initState() {
    super.initState();
    context.read<PatientHomeCubit>().getSpecializations();
    context.read<PatientHomeCubit>().getServices();
  }

  @override
  void dispose() {
    _notesController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _houseNumberController.dispose();
    _apartmentNumberController.dispose();
    _houseCodeController.dispose();
    super.dispose();
  }

  Future<void> _onQuickBookPressed() async {
    if (_selectedServiceId == null) {
      AppHelper.showToast(context.tr.select_service_first, isError: true);
      return;
    }

    if (_selectedSavedLocation == null) {
      AppHelper.showToast(context.tr.please_select_saved_location, isError: true);
      return;
    }

    final lat = double.tryParse(_selectedSavedLocation!.latitude ?? '');
    final lng = double.tryParse(_selectedSavedLocation!.longitude ?? '');

    if (!mounted) return;

    // Add 10 minutes to current time to avoid "must be after now" validation error
    final scheduledTime = DateTime.now().add(const Duration(minutes: 10));
    final formattedDate = formatApiDateTime(scheduledTime);

    final addressObj = {
      "street": _selectedSavedLocation!.address ?? "",
      "city": "",
      "house_number": "",
      "apartment_number": "",
      "house_code": "",
    };

    final body = QuickBookingRequestBody(
      serviceId: _selectedServiceId!,
      scheduledAt: formattedDate,
      arrivalMode: "immediate",
      priority: "normal",
      address: [jsonEncode(addressObj)],
      notes: _notesController.text.isEmpty ? null : _notesController.text,
      latitude: lat,
      longitude: lng,
    );

    if (!mounted) return;
    unawaited(context.read<PatientHomeCubit>().quickBooking(body));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PatientHomeCubit, PatientHomeState>(
      listener: (context, state) {
        state.whenOrNull(
          getSpecializationsSuccess: (specializations) {
            setState(() {
              _specializations = specializations;
            });
          },
          getServicesSuccess: (services) {
            setState(() {
              _services = services;
            });
          },
          quickBookingSuccess: (response) {
            AppHelper.showToast(
              response.message ?? context.tr.booking_successful,
            );
            setState(() {
              _selectedServiceId = null;
              _selectedSavedLocation = null;
              _notesController.clear();
              _streetController.clear();
              _cityController.clear();
              _houseNumberController.clear();
              _apartmentNumberController.clear();
              _houseCodeController.clear();
            });
          },
          quickBookingError: (message) {
            AppHelper.showToast(message, isError: true);
          },
          getServicesError: (message) {
            AppHelper.showToast(message, isError: true);
          },
          getSpecializationsError: (message) {
            AppHelper.showToast(message, isError: true);
          },
        );
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  hGap12,
                  _buildHeader(context),
                  hGap16,
                  _buildServiceGrid(context),
                  hGap12,

                  /// call patientBookHomeCareApi
                  /// Will get all services
                  /*_buildWideServiceCard(
                    context,
                    title: context.tr.home_care,
                    icon: Icons.home_outlined,
                  ),*/
                  hGap24,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.tr.quick_book,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      if (_selectedServiceId != null)
                        TextButton(
                          onPressed: () => setState(() {
                            _selectedServiceId = null;
                            _selectedSavedLocation = null;
                          }),
                          child: Text(
                            context.tr.clear,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.red,
                            ),
                          ),
                        ),
                    ],
                  ),
                  hGap16,
                  _buildQuickBookSection(state),

                  ///Address and Saved Locations Section
                  if (_selectedServiceId != null) ...[
                    hGap24,
                    Text(
                      context.tr.address_details,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    hGap12,
                    _buildSavedLocationsSelector(),
                    hGap12,
                    hGap12,
                    CustomFormField(
                      controller: _notesController,
                      hint: context.tr.special_notes_hint,
                      maxLines: 2,
                      preIcon: const Icon(Icons.note_alt_outlined, size: 20),
                    ),
                    hGap24,
                    CustomButton(
                      label: context.tr.confirm_quick_booking,
                      foregroundColor: AppColors.white,
                      loading: state.maybeWhen(
                        quickBookingLoading: () => true,
                        orElse: () => false,
                      ),
                      onPressed: _onQuickBookPressed,
                    ),
                  ],
                  hGap24,
                  _buildHealthInsuranceCard(),
                  hGap100,
                ],
              ),
            ),
          ),
          /*floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButton: _buildTrackingStatus(),*/
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, state) {
        final user = state.maybeWhen(
          loaded: (user) => user,
          orElse: () => null,
        );
        return Row(
          children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: const Color(0xFFE2E8F0),
              backgroundImage: user?.avatar != null
                  ? NetworkImage(user!.avatar!)
                  : null,
              child: user?.avatar == null
                  ? Icon(
                      Icons.person,
                      color: const Color(0xFF64748B),
                      size: 24.sp,
                    )
                  : null,
            ),
            wGap12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr.welcome_back,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          user?.name ?? context.tr.patient,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      wGap8,
                      /*Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.check_circle,
                              size: 14,
                              color: Color(0xFFF59E0B),
                            ),
                            wGap4,
                            Text(
                              context.tr.platinum,
                              style: TextStyle(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),*/
                    ],
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => Navigator.pushNamed(context, notificationsPageRoute),
              borderRadius: BorderRadius.circular(25.r),
              child: Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.notifications_none,
                  color: Color(0xFF13354E),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildServiceGrid(BuildContext context) {
    final isLoading = context.watch<PatientHomeCubit>().state.maybeWhen(
      getSpecializationsLoading: () => true,
      orElse: () => false,
    );

    if (isLoading && _specializations.isEmpty) {
      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 16.h,
        crossAxisSpacing: 16.w,
        childAspectRatio: 1.2,
        children: List.generate(
          4,
          (index) => Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Center(child: CircularProgressIndicator()),
          ),
        ),
      );
    }

    if (_specializations.isEmpty) {
      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 16.h,
        crossAxisSpacing: 16.w,
        childAspectRatio: 1.2,
        children: [
          _buildServiceCard(
            context,
            title: context.tr.doctor_visit,
            icon: Icons.medical_services_outlined,
            isDark: true,
          ),
          _buildServiceCard(
            context,
            title: context.tr.nurse_visit,
            icon: Icons.personal_injury_outlined,
          ),
          _buildServiceCard(
            context,
            title: context.tr.physical_therapy,
            icon: Icons.accessibility_new_outlined,
          ),
          _buildServiceCard(
            context,
            title: context.tr.imaging,
            icon: Icons.biotech_outlined,
          ),
        ],
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16.h,
        crossAxisSpacing: 16.w,
        childAspectRatio: 1.2,
      ),
      itemCount: _specializations.length,
      itemBuilder: (context, index) {
        final spec = _specializations[index];
        final isDark = index == 0;
        return _buildSpecializationCard(context, spec, isDark: isDark);
      },
    );
  }

  Widget _buildSpecializationCard(
    BuildContext context,
    SpecializationModel spec, {
    bool isDark = false,
  }) {
    final bgColor = isDark ? AppColors.primaryColor : Colors.white;
    final textColor = isDark ? Colors.white : AppColors.primaryColor;
    final iconBgColor = isDark
        ? Colors.white.withValues(alpha: 0.15)
        : const Color(0xFFF1F5F9);
    final iconColor = isDark ? Colors.white : AppColors.primaryColor;
    final displayName = _getOldTranslation(context, spec.name);

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          firstBookingPageRoute,
          arguments: {
            'category_id': spec.id,
            'category_title': displayName,
          },
        );
      },
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: _buildSpecIconWidget(spec.icon, spec.name, iconColor),
            ),
            const Spacer(),
            Text(
              displayName,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            hGap10,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: isDark ? Colors.white : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                context.tr.book_now,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecIconWidget(
    String? iconPath,
    String? specName,
    Color iconColor,
  ) {
    final fallbackIcon = _getOldIcon(specName);
    if (iconPath != null && iconPath.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: '${ApiConstants.imageUrl}$iconPath',
        width: 24.w,
        height: 24.w,
        color: iconColor,
        errorWidget: (_, __, ___) => Icon(
          fallbackIcon,
          color: iconColor,
          size: 22.sp,
        ),
      );
    }
    return Icon(
      fallbackIcon,
      color: iconColor,
      size: 22.sp,
    );
  }

  IconData _getOldIcon(String? name) {
    final lower = (name ?? '').toLowerCase();
    if (lower.contains('doctor')) {
      return Icons.medical_services_outlined;
    } else if (lower.contains('nurse') || lower.contains('nursing')) {
      return Icons.personal_injury_outlined;
    } else if (lower.contains('physiotherapy') ||
        lower.contains('rehabilitation') ||
        lower.contains('orthopedist')) {
      return Icons.accessibility_new_outlined;
    } else if (lower.contains('imaging') ||
        lower.contains('x-ray') ||
        lower.contains('echo')) {
      return Icons.biotech_outlined;
    }
    return Icons.local_hospital_outlined;
  }

  String _getOldTranslation(BuildContext context, String? name) {
    final lower = (name ?? '').toLowerCase();
    if (lower.contains('doctor')) {
      return context.tr.doctor_visit;
    } else if (lower.contains('nurse') || lower.contains('nursing')) {
      return context.tr.nurse_visit;
    } else if (lower.contains('physical therapy') ||
        lower.contains('rehabilitation') ||
        lower.contains('orthopedist')) {
      return context.tr.physical_therapy;
    } else if (lower.contains('imaging') ||
        lower.contains('x-ray') ||
        lower.contains('echo')) {
      return context.tr.imaging;
    } else if (lower.contains('home hospitalization') ||
        lower.contains('home care') ||
        lower.contains('Home Care')) {
      return context.tr.home_hospitalization;
    }
    final spec = _specializations.firstWhere(
      (s) => s.name == name,
      orElse: () => SpecializationModel(name: name),
    );
    return spec.localizedName ?? name ?? '';
  }

  Widget _buildServiceCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    bool isDark = false,
  }) {
    final color = isDark ? AppColors.primaryColor : Colors.white;
    final textColor = isDark ? Colors.white : AppColors.primaryColor;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.1)
                  : const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              icon,
              color: isDark ? Colors.white : AppColors.primaryColor,
            ),
          ),
          const Spacer(),
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: textColor,
            ),
          ),
          hGap12,

          InkWell(
            onTap: () => Navigator.pushNamed(
              context,
              firstBookingPageRoute,
              arguments: title,
            ),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isDark ? Colors.white : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                context.tr.book_now,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWideServiceCard(
    BuildContext context, {
    required String title,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(icon, color: AppColors.primaryColor, size: 32.sp),
          ),
          wGap20,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor,
                  ),
                ),
                hGap8,
                InkWell(
                  onTap: () => Navigator.pushNamed(
                    context,
                    firstBookingPageRoute,
                    arguments: title,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      context.tr.book_now,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickBookSection(PatientHomeState state) {
    final isLoading = state.maybeWhen(
      getServicesLoading: () => true,
      orElse: () => false,
    );
    final errorMsg = state.maybeWhen(
      getServicesError: (msg) => msg,
      orElse: () => null,
    );

    if (isLoading && _services.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMsg != null && _services.isEmpty) {
      return Center(child: Text(errorMsg));
    }

    if (_services.isEmpty) {
      return Center(child: Text(context.tr.no_services_available));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _services.map(_buildQuickBookItem).toList(),
      ),
    );
  }

  Widget _buildQuickBookItem(ServiceModel service) {
    final isSelected = _selectedServiceId == service.id;
    return InkWell(
      onTap: () => setState(() => _selectedServiceId = service.id),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: 220.w,
        margin: EdgeInsets.only(right: 16.w),
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor.withValues(alpha: 0.1)
              : const Color(0xFFF1F5F9).withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : const Color(0xFFE2E8F0),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              _getServiceIcon(service.icon),
              color: isSelected
                  ? AppColors.primaryColor
                  : const Color(0xFF64748B),
              size: 24,
            ),
            wGap12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.localizedCategoryName ?? context.tr.service_label,
                    style: TextStyle(
                      fontSize: 9.sp,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  Text(
                    service.localizedName ?? "",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    "${service.price} ${context.tr.nis_currency}",
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF10B981),
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Color(0xFF13354E), size: 20)
            else
              Container(
                padding: EdgeInsets.all(4.r),
                decoration: const BoxDecoration(
                  color: Color(0xFF13354E),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 16),
              ),
          ],
        ),
      ),
    );
  }

  IconData _getServiceIcon(String? iconName) {
    switch (iconName) {
      case 'settings_overscan':
        return Icons.settings_overscan;
      case 'dynamic_feed':
        return Icons.dynamic_feed;
      case 'stethoscope':
        return Icons.medical_services_outlined;
      case 'medical_services':
        return Icons.medical_services;
      case 'vaccines':
        return Icons.vaccines;
      case 'biotech':
        return Icons.biotech;
      case 'accessibility':
        return Icons.accessibility;
      case 'healing':
        return Icons.healing;
      case 'child_care':
        return Icons.child_care;
      case 'elderly':
        return Icons.elderly;
      default:
        return Icons.medical_services_outlined;
    }
  }

  Widget _buildHealthInsuranceCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.health_insurance,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          hGap12,
          Text(
            context.tr.health_insurance_desc,
            style: TextStyle(
              fontSize: 11.sp,
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingStatus() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      padding: EdgeInsets.all(16.r),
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
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundColor: const Color(0xFFF1F5F9),
                child: const Icon(
                  Icons.person_3_outlined,
                  color: Color(0xFF13354E),
                ),
              ),
              wGap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          context.tr.on_the_way,
                          style: TextStyle(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF10B981),
                          ),
                        ),
                        wGap4,
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFF10B981),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      context.tr.nurse_away("Amelie", "8"),
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: const Icon(
                  Icons.phone_outlined,
                  color: Color(0xFF13354E),
                  size: 20,
                ),
              ),
            ],
          ),
          hGap12,
          Container(
            height: 4.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(2.r),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.6,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavedLocationsSelector() {
    return BlocBuilder<SavedLocationsCubit, SavedLocationsState>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (locations) {
            if (locations.isEmpty) {
              return Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.tr.no_saved_locations_found,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                    hGap12,
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, savedLocationsPageRoute);
                      },
                      icon: const Icon(Icons.add_location_alt_outlined, size: 18),
                      label: Text(context.tr.add_new_location),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 60.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: locations.length,
                    separatorBuilder: (_, __) => wGap12,
                    itemBuilder: (context, index) {
                      final loc = locations[index];
                      final isSelected = _selectedSavedLocation?.id == loc.id;
                      IconData getIcon(String? label) {
                        final lbl = (label ?? '').toLowerCase();
                        if (lbl.contains('home')) return Icons.home_outlined;
                        if (lbl.contains('work') || lbl.contains('office')) {
                          return Icons.business_outlined;
                        }
                        return Icons.location_on_outlined;
                      }

                      return InkWell(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              _selectedSavedLocation = null;
                            } else {
                              _selectedSavedLocation = loc;
                            }
                          });
                        },
                        borderRadius: BorderRadius.circular(16.r),
                        child: Container(
                          width: 140.w,
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryColor.withValues(alpha: 0.1)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primaryColor
                                  : const Color(0xFFE2E8F0),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                getIcon(loc.label),
                                color: isSelected
                                    ? AppColors.primaryColor
                                    : const Color(0xFF64748B),
                                size: 20.sp,
                              ),
                              wGap8,
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      loc.label ?? "",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryColor,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (loc.isDefault ?? false)
                                      Text(
                                        "Primary",
                                        style: TextStyle(
                                          fontSize: 9.sp,
                                          fontWeight: FontWeight.w600,
                                          color: const Color(0xFF64748B),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                const Icon(
                                  Icons.check_circle,
                                  color: Color(0xFF13354E),
                                  size: 16,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                hGap12,
              ],
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
