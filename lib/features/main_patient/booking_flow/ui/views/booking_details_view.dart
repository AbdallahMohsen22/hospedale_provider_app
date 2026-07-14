import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_state.dart';

class BookingDetailsView extends StatefulWidget {
  const BookingDetailsView({super.key, this.categoryTitle, this.categoryId});
  final String? categoryTitle;
  final int? categoryId;

  @override
  State<BookingDetailsView> createState() => _BookingDetailsViewState();
}

class _BookingDetailsViewState extends State<BookingDetailsView> {
  ServiceModel? _selectedService;

  @override
  void initState() {
    super.initState();
    // Ensure services are loaded
    context.read<PatientHomeCubit>().getServices(categoryId: widget.categoryId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PatientHomeCubit, PatientHomeState>(
      builder: (context, state) {
        final allServices = state.maybeWhen(
          getServicesSuccess: (services) => services,
          orElse: () => <ServiceModel>[],
        );

        final filteredServices = widget.categoryId != null
            ? allServices.where((s) => s.categoryId == widget.categoryId).toList()
            : (widget.categoryTitle != null
                ? allServices.where((s) {
                    final categoryMatch =
                        s.categoryName?.toLowerCase() ==
                        widget.categoryTitle?.toLowerCase();
                    final nameMatch =
                        s.name?.toLowerCase().contains(
                          widget.categoryTitle!.toLowerCase().split(' ')[0],
                        ) ??
                        false;
                    return categoryMatch || nameMatch;
                  }).toList()
                : allServices);

        // If filtering results in empty list but we have services, maybe show all or common ones
        final displayServices =
            filteredServices.isEmpty && allServices.isNotEmpty
            ? allServices
            : filteredServices;

        final isLoading = state.maybeWhen(
          getServicesLoading: () => true,
          orElse: () => false,
        );

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: _buildAppBar(
            context,
            widget.categoryTitle ?? context.tr.book_visit,
          ),
          body: isLoading && displayServices.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: EdgeInsets.all(20.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeroImage(),
                      hGap24,
                      Text(
                        context.tr.available_services,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF13354E),
                        ),
                      ),
                      hGap16,
                      ...displayServices.map(_buildServiceItem),
                      if (displayServices.isEmpty)
                        Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 40.h),
                            child: Text(
                              context.tr.no_services_moment,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        ),
                      hGap32,
                    ],
                  ),
                ),
          bottomNavigationBar: _buildBottomBar(context),
        );
      },
    );
  }

  Widget _buildServiceItem(ServiceModel service) {
    final isSelected = _selectedService?.id == service.id;
    return InkWell(
      onTap: () => setState(() => _selectedService = service),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF13354E).withValues(alpha: 0.05)
              : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF13354E)
                : const Color(0xFFF1F5F9),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    _getServiceIcon(service.icon),
                    color: const Color(0xFF13354E),
                    size: 24.sp,
                  ),
                ),
                wGap16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service.localizedName ?? "",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF13354E),
                        ),
                      ),
                      hGap4,
                      Text(
                        service.localizedDescription ??
                            context.tr.service_details_assessment,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF64748B),
                        ),
                        maxLines: isSelected ? null : 2,
                        overflow: isSelected ? null : TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                wGap8,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "${service.price} ${context.tr.nis_currency}",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF10B981),
                      ),
                    ),
                    Text(
                      service.durationHuman ?? "",
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (isSelected) ...[
              hGap16,
              const Divider(color: Color(0xFFF1F5F9), height: 1),
              hGap12,
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: [
                  if (service.localizedCategoryName != null)
                    _buildDetailBadge(
                      Icons.category_outlined,
                      service.localizedCategoryName!,
                      const Color(0xFF6366F1),
                    ),
                  if (service.deliveryType != null)
                    _buildDetailBadge(
                      service.deliveryType == 'home'
                          ? Icons.home_outlined
                          : Icons.local_hospital_outlined,
                      '${context.tr.delivery_type}: ${_translateDeliveryType(context, service.deliveryType)}',
                      const Color(0xFF0EA5E9),
                    ),
                  if (service.classification != null)
                    _buildDetailBadge(
                      service.classification == 'private'
                          ? Icons.lock_outline_rounded
                          : Icons.public_rounded,
                      '${context.tr.classification}: ${_translateClassification(context, service.classification)}',
                      service.classification == 'private'
                          ? const Color(0xFFF59E0B)
                          : const Color(0xFF10B981),
                    ),
                  if (service.frequencyType != null)
                    _buildDetailBadge(
                      Icons.repeat_rounded,
                      '${context.tr.frequency}: ${_translateFrequency(context, service.frequencyType)}',
                      const Color(0xFFEC4899),
                    ),
                ],
              ),
              hGap16,
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      oneServiceDetailsPageRoute,
                      arguments: service.id,
                    );
                  },
                  icon: const Icon(Icons.info_outline_rounded, size: 16),
                  label: Text(context.tr.view_details),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF13354E),
                    side: const BorderSide(color: Color(0xFF13354E)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailBadge(IconData icon, String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: color.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14.sp, color: color),
          wGap5,
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  String _translateDeliveryType(BuildContext context, String? type) {
    if (type == 'home') return context.tr.delivery_home;
    if (type == 'clinic') return context.tr.delivery_clinic;
    return type ?? '-';
  }

  String _translateClassification(BuildContext context, String? classification) {
    if (classification == 'private') return context.tr.class_private;
    if (classification == 'public') return context.tr.class_public;
    return classification ?? '-';
  }

  String _translateFrequency(BuildContext context, String? frequency) {
    if (frequency == 'one-time') return context.tr.freq_onetime;
    if (frequency == 'recurring') return context.tr.freq_recurring;
    return frequency ?? '-';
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

  PreferredSizeWidget _buildAppBar(BuildContext context, String title) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF13354E),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: const Color(0xFFF1F5F9), height: 1),
      ),
    );
  }

  Widget _buildHeroImage() {
    var assetPath = "assets/images/doctor_visit.png";
    if (widget.categoryTitle?.contains("Nurse") ?? false) {
      assetPath = "assets/images/nurse_visit.png";
    } else if (widget.categoryTitle?.contains("Imaging") ?? false) {
      assetPath = "assets/images/imaging_visit.png";
    }

    return Container(
      width: double.infinity,
      height: 180.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Image.asset(
        assetPath,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: const Icon(Icons.medical_services_outlined, size: 50),
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
        border: const Border(top: BorderSide(color: Color(0xFFF1F5F9))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.booking_total,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
                Text(
                  _selectedService != null
                      ? "${_selectedService!.price} ${context.tr.nis_currency}"
                      : "0.00 ${context.tr.nis_currency}",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF13354E),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: _selectedService == null
                  ? null
                  : () => Navigator.pushNamed(
                      context,
                      secondBookingPageRoute,
                      arguments: _selectedService,
                    ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF13354E),
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                disabledBackgroundColor: Colors.grey.shade300,
              ),
              child: Text(
                context.tr.request_visit,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
