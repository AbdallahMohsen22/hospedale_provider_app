import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_state.dart';

class OneServiceDetailsView extends StatefulWidget {
  final int serviceId;

  const OneServiceDetailsView({super.key, required this.serviceId});

  @override
  State<OneServiceDetailsView> createState() => _OneServiceDetailsViewState();
}

class _OneServiceDetailsViewState extends State<OneServiceDetailsView> {
  @override
  void initState() {
    super.initState();
    context.read<PatientHomeCubit>().getServiceDetails(widget.serviceId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PatientHomeCubit, PatientHomeState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          getServiceDetailsLoading: () => true,
          orElse: () => false,
        );
        final errorMsg = state.maybeWhen(
          getServiceDetailsError: (msg) => msg,
          orElse: () => null,
        );
        final service = state.maybeWhen(
          getServiceDetailsSuccess: (s) => s,
          orElse: () => null,
        );

        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          body: isLoading
              ? _buildLoadingState()
              : errorMsg != null
              ? _buildErrorState(errorMsg)
              : service != null
              ? _buildContent(context, service)
              : _buildLoadingState(),
        );
      },
    );
  }

  Widget _buildLoadingState() {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.h,
            pinned: true,
            backgroundColor: AppColors.primaryColor,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
              ),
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
              ),
            ),
          ),
          const SliverFillRemaining(
            child: Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 60.sp,
                color: const Color(0xFFCBD5E1),
              ),
              hGap16,
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
              hGap24,
              ElevatedButton.icon(
                onPressed: () => context
                    .read<PatientHomeCubit>()
                    .getServiceDetails(widget.serviceId),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, ServiceModel service) {
    return CustomScrollView(
      slivers: [
        _buildSliverAppBar(service),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPriceCard(context, service),
                hGap20,
                _buildDescriptionCard(context, service),
                hGap16,
                _buildDetailsGrid(context, service),
                hGap20,
                //_buildBookButton(context, service),
                //hGap100,
              ],
            ),
          ),
        ),
      ],
    );
  }

  SliverAppBar _buildSliverAppBar(ServiceModel service) {
    return SliverAppBar(
      expandedHeight: 200.h,
      floating: false,
      pinned: true,
      backgroundColor: AppColors.primaryColor,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryColor,
                Color(0xFF1E5F8C),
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
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(14.r),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(18.r),
                        ),
                        child: Icon(
                          _getServiceIcon(service.icon),
                          color: Colors.white,
                          size: 32.sp,
                        ),
                      ),
                      wGap15,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (service.localizedCategoryName != null)
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 3.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Text(
                                  service.localizedCategoryName!,
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                    color: Colors.white.withValues(alpha: 0.9),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            hGap5,
                            Text(
                              service.localizedName ?? '',
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: -0.3,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        /*title: Text(
          service.localizedName ?? '',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
          overflow: TextOverflow.ellipsis,
        ),*/
        titlePadding: EdgeInsetsDirectional.only(start: 56.w, bottom: 14.h),
      ),
    );
  }

  Widget _buildPriceCard(BuildContext context, ServiceModel service) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F4C75), Color(0xFF1B6CA8)],
        ),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.service_price,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
              hGap4,
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${service.price}',
                    style: TextStyle(
                      fontSize: 36.sp,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                  wGap5,
                  Padding(
                    padding: EdgeInsets.only(bottom: 4.h),
                    child: Text(
                      context.tr.nis_currency,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildInfoChip(
                icon: Icons.schedule_rounded,
                label: service.durationHuman ?? '',
                textColor: Colors.white,
                bgColor: Colors.white.withValues(alpha: 0.15),
              ),
              hGap8,
              _buildInfoChip(
                icon: service.frequencyType == 'recurring'
                    ? Icons.repeat_rounded
                    : Icons.looks_one_rounded,
                label: _translateFrequency(context, service.frequencyType),
                textColor: Colors.white,
                bgColor: Colors.white.withValues(alpha: 0.15),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionCard(BuildContext context, ServiceModel service) {
    final description = service.localizedDescription;
    if (description == null || description.isEmpty) return const SizedBox();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(6.r),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.info_outline_rounded,
                  color: AppColors.primaryColor,
                  size: 18.sp,
                ),
              ),
              wGap10,
              Text(
                context.tr.description,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),
          hGap12,
          Text(
            description,
            style: TextStyle(
              fontSize: 13.sp,
              color: const Color(0xFF475569),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsGrid(BuildContext context, ServiceModel service) {
    final details = <Map<String, dynamic>>[
      {
        'label': context.tr.category,
        'value': service.localizedCategoryName ?? '-',
        'icon': Icons.category_outlined,
        'color': const Color(0xFF6366F1),
      },
      {
        'label': context.tr.delivery_type,
        'value': _translateDeliveryType(context, service.deliveryType),
        'icon': service.deliveryType == 'home'
            ? Icons.home_outlined
            : Icons.local_hospital_outlined,
        'color': const Color(0xFF0EA5E9),
      },
      {
        'label': context.tr.classification,
        'value': _translateClassification(context, service.classification),
        'icon': service.classification == 'private'
            ? Icons.lock_outline_rounded
            : Icons.public_rounded,
        'color': service.classification == 'private'
            ? const Color(0xFFF59E0B)
            : const Color(0xFF10B981),
      },
      {
        'label': context.tr.frequency,
        'value': _translateFrequency(context, service.frequencyType),
        'icon': Icons.repeat_rounded,
        'color': const Color(0xFFEC4899),
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        childAspectRatio: 1.8,
      ),
      itemCount: details.length,
      itemBuilder: (context, index) {
        final detail = details[index];
        final color = detail['color'] as Color;
        return Container(
          padding: EdgeInsets.all(14.r),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  detail['icon'] as IconData,
                  color: color,
                  size: 18.sp,
                ),
              ),
              wGap10,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      detail['label'] as String,
                      style: TextStyle(
                        fontSize: 9.sp,
                        color: const Color(0xFF94A3B8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      detail['value'] as String,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBookButton(BuildContext context, ServiceModel service) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            firstBookingPageRoute,
            arguments: service.localizedName ?? '',
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          elevation: 4,
          shadowColor: AppColors.primaryColor.withValues(alpha: 0.4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.calendar_today_rounded, size: 18),
            wGap10,
            Text(
              context.tr.book_now,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required Color textColor,
    required Color bgColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          wGap4,
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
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

  String _translateDeliveryType(BuildContext context, String? type) {
    if (type == 'home') return context.tr.delivery_home;
    if (type == 'clinic') return context.tr.delivery_clinic;
    return type ?? '-';
  }

  String _translateClassification(
    BuildContext context,
    String? classification,
  ) {
    if (classification == 'private') return context.tr.class_private;
    if (classification == 'public') return context.tr.class_public;
    return classification ?? '-';
  }

  String _translateFrequency(BuildContext context, String? frequency) {
    if (frequency == 'one-time') return context.tr.freq_onetime;
    if (frequency == 'recurring') return context.tr.freq_recurring;
    return frequency ?? '-';
  }
}
