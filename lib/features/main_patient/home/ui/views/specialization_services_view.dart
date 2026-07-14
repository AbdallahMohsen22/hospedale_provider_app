import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/specialization_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_state.dart';

class SpecializationServicesView extends StatefulWidget {
  final SpecializationModel specialization;

  const SpecializationServicesView({super.key, required this.specialization});

  @override
  State<SpecializationServicesView> createState() =>
      _SpecializationServicesViewState();
}

class _SpecializationServicesViewState
    extends State<SpecializationServicesView> {
  List<ServiceModel> _services = [];

  @override
  void initState() {
    super.initState();
    context.read<PatientHomeCubit>().getServices(
          categoryId: widget.specialization.id,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PatientHomeCubit, PatientHomeState>(
      listener: (context, state) {
        state.whenOrNull(
          getServicesSuccess: (services) {
            setState(() {
              _services = services;
            });
          },
          getServicesError: (message) {
            AppHelper.showToast(message, isError: true);
          },
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          getServicesLoading: () => true,
          orElse: () => false,
        );

        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          body: CustomScrollView(
            slivers: [
              _buildSliverAppBar(context),
              SliverPadding(
                padding: EdgeInsets.all(16.r),
                sliver: isLoading && _services.isEmpty
                    ? SliverToBoxAdapter(child: _buildLoadingGrid())
                    : _services.isEmpty
                        ? SliverToBoxAdapter(child: _buildEmptyState())
                        : SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) =>
                                  _buildServiceCard(context, _services[index]),
                              childCount: _services.length,
                            ),
                          ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 160.h,
      floating: false,
      pinned: true,
      backgroundColor: AppColors.primaryColor,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryColor,
                AppColors.primaryColor.withValues(alpha: 0.7),
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: _buildSpecializationIcon(),
                  ),
                  hGap12,
                  Text(
                    widget.specialization.localizedName ?? '',
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.3,
                    ),
                  ),
                  hGap4,
                  Text(
                    context.tr.available_services,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white.withValues(alpha: 0.75),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        title: Text(
          widget.specialization.localizedName ?? '',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        titlePadding:
            EdgeInsetsDirectional.only(start: 56.w, bottom: 14.h),
      ),
    );
  }

  Widget _buildSpecializationIcon() {
    final iconUrl = widget.specialization.icon;
    if (iconUrl != null && iconUrl.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: '${ApiConstants.imageUrl}$iconUrl',
        width: 32.w,
        height: 32.w,
        errorWidget: (_, __, ___) => Icon(
          Icons.local_hospital_outlined,
          color: Colors.white,
          size: 28.sp,
        ),
      );
    }
    return Icon(Icons.local_hospital_outlined, color: Colors.white, size: 28.sp);
  }

  Widget _buildServiceCard(BuildContext context, ServiceModel service) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          oneServiceDetailsPageRoute,
          arguments: service.id,
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 14.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Icon(
                      _getServiceIcon(service.icon),
                      color: AppColors.primaryColor,
                      size: 26.sp,
                    ),
                  ),
                  wGap12,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          service.localizedName ?? '',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        hGap4,
                        Text(
                          service.localizedCategoryName ?? '',
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 10.w, vertical: 5.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      '${service.price} ${context.tr.nis_currency}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF10B981),
                      ),
                    ),
                  ),
                ],
              ),
              if (service.localizedDescription?.isNotEmpty ?? false) ...[
                hGap12,
                Text(
                  service.localizedDescription ?? '',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF64748B),
                    height: 1.5,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              hGap15,
              Row(
                children: [
                  _buildBadge(
                    icon: Icons.schedule_outlined,
                    label: service.durationHuman ?? '',
                    color: const Color(0xFF6366F1),
                  ),
                  wGap8,
                  if (service.deliveryType != null)
                    _buildBadge(
                      icon: service.deliveryType == 'home'
                          ? Icons.home_outlined
                          : Icons.local_hospital_outlined,
                      label: service.deliveryType!,
                      color: const Color(0xFF0EA5E9),
                    ),
                  wGap8,
                  if (service.classification != null)
                    _buildBadge(
                      icon: service.classification == 'private'
                          ? Icons.lock_outline
                          : Icons.public,
                      label: service.classification!,
                      color: service.classification == 'private'
                          ? const Color(0xFFF59E0B)
                          : const Color(0xFF10B981),
                    ),
                  const Spacer(),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      context.tr.view_details,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBadge({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          wGap4,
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

  Widget _buildLoadingGrid() {
    return Column(
      children: List.generate(
        4,
        (index) => Container(
          margin: EdgeInsets.only(bottom: 14.h),
          height: 140.h,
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

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.only(top: 80.h),
        child: Column(
          children: [
            Icon(
              Icons.medical_services_outlined,
              size: 64.sp,
              color: const Color(0xFFCBD5E1),
            ),
            hGap16,
            Text(
              context.tr.no_services_available,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF94A3B8),
              ),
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
}
