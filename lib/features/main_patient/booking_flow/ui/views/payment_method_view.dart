import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/quick_booking_request_body.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_state.dart';

class PaymentMethodView extends StatefulWidget {
  const PaymentMethodView({super.key, this.bookingData});
  final Map<String, dynamic>? bookingData;

  @override
  State<PaymentMethodView> createState() => _PaymentMethodViewState();
}

class _PaymentMethodViewState extends State<PaymentMethodView> {
  int _selectedMethod = 3; // Default to Cash as per typical request flows

  Future<void> _onContinuePressed() async {
    if (widget.bookingData == null) return;

    // Use pre-populated coordinates if available (e.g. from saved locations)
    double? lat;
    double? lng;
    if (widget.bookingData!['latitude'] != null &&
        widget.bookingData!['longitude'] != null) {
      lat = double.tryParse(widget.bookingData!['latitude'].toString());
      lng = double.tryParse(widget.bookingData!['longitude'].toString());
    } else {
      try {
        final locationData = await LocationService().getLocation();
        lat = locationData.latitude;
        lng = locationData.longitude;
      } on Exception catch (_) {
        // Location unavailable – the server will report a validation error.
      }
    }

    if (!mounted) return;

    final scheduledAt = formatApiScheduledAtFrom(
      widget.bookingData!['scheduled_at'],
    );
    final scheduledDateTime = parseApiDateTime(scheduledAt);
    if (scheduledDateTime == null || !isScheduledAtInFuture(scheduledDateTime)) {
      AppHelper.showToast(context.tr.time_future, isError: true);
      return;
    }

    final service = widget.bookingData!['service'] as ServiceModel;
    final categoryName = (service.categoryName ?? "").toLowerCase();
    final serviceName = (service.name ?? "").toLowerCase();

    final body = QuickBookingRequestBody(
      serviceId: service.id!,
      scheduledAt: scheduledAt,
      arrivalMode: widget.bookingData!['arrival_mode'],
      priority: widget.bookingData!['priority'],
      address: widget.bookingData!['address'],
      notes: widget.bookingData!['notes'],
      latitude: lat,
      longitude: lng,
    );

    if (!mounted) return;
    final cubit = context.read<PatientHomeCubit>();

    if (categoryName.contains("nurse") || serviceName.contains("nurse")) {
      unawaited(cubit.bookNurseVisit(body));
    } else if (categoryName.contains("imaging") ||
        serviceName.contains("imaging")) {
      unawaited(cubit.bookImagingVisit(body));
    } else if (categoryName.contains("orthopedist") ||
        serviceName.contains("ortho")) {
      unawaited(cubit.bookOrthopedistVisit(body));
    } else if (categoryName.contains("home care") ||
        serviceName.contains("care")) {
      unawaited(cubit.bookHomeCare(body));
    } else {
      // Default to doctor visit (bookings endpoint)
      unawaited(cubit.bookWithDoctor(body));
    }
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.bookingData?['service'] as ServiceModel?;
    final price = service?.price?.toString() ?? "0.00";

    return BlocListener<PatientHomeCubit, PatientHomeState>(
      listener: (context, state) {
        state.whenOrNull(
          bookingSuccess: (response) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              paymentSuccessPageRoute,
              (route) => route.isFirst,
              arguments: response,
            );
          },
          bookingError: (message) {
            AppHelper.showToast(message, isError: true);
          },
        );
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: _buildAppBar(context, context.tr.payment_method_title),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(20.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.choose_payment_header,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                ),
              ),
              hGap8,
              Text(
                context.tr.choose_payment_subtitle,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
              hGap24,
              _buildPaymentOption(
                index: 0,
                icon: Icons.credit_card,
                title: context.tr.visa_label,
                subtitle: "",
              ),
              /*hGap16,
              _buildPaymentOption(
                index: 1,
                icon: Icons.currency_bitcoin,
                title: "Bit",
                subtitle: "Fast & Secure Mobile Pay",
              ),*/
              /*hGap16,
              _buildPaymentOption(
                index: 2,
                icon: Icons.apple,
                title: "Apple Pay",
                subtitle: "Instant verification",
              ),*/
              hGap16,
              _buildPaymentOption(
                index: 3,
                icon: Icons.money,
                title: context.tr.cash_label,
                subtitle: context.tr.cash_subtitle,
              ),
              hGap24,
              //_buildAddCardButton(),
              //hGap32,
              _buildEncryptionBadge(),
              hGap40,
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomBar(context, price),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, String title) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leadingWidth: 80.w,
      leading: InkWell(
        onTap: () => Navigator.pop(context),
        child: Row(
          children: [
            wGap12,
            const Icon(
              Icons.arrow_back_ios,
              color: Color(0xFF13354E),
              size: 18,
            ),
            Text(
              context.tr.back_label,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF13354E),
              ),
            ),
          ],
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
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: const Color(0xFFF1F5F9), height: 1),
      ),
    );
  }

  Widget _buildPaymentOption({
    required int index,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final isSelected = _selectedMethod == index;
    return InkWell(
      onTap: () => setState(() => _selectedMethod = index),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF13354E)
                : const Color(0xFFF1F5F9),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: const Color(0xFF13354E).withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(icon, color: const Color(0xFF13354E)),
            ),
            wGap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF13354E),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF13354E)
                      : const Color(0xFFCBD5E1),
                  width: isSelected ? 6 : 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddCardButton() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFFCBD5E1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.add_circle_outline, color: Color(0xFF13354E)),
          wGap12,
          Text(
            context.tr.add_new_card,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF13354E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEncryptionBadge() {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock_outline, size: 14, color: Color(0xFF64748B)),
            wGap8,
            Text(
              context.tr.secure_encrypted_badge,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF64748B),
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, String price) {
    return BlocBuilder<PatientHomeCubit, PatientHomeState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          bookingLoading: () => true,
          orElse: () => false,
        );

        return Container(
          padding: EdgeInsets.all(24.r),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Color(0xFFF1F5F9))),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.tr.booking_total_label,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                        Text(
                          "$price ${context.tr.nis_currency}",
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF13354E),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      context.tr.tax_included_label,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFFCBD5E1),
                      ),
                    ),
                  ],
                ),
                hGap20,
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : _onContinuePressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF13354E),
                      padding: EdgeInsets.symmetric(vertical: 18.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      elevation: 2,
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            context.tr.continue_to_booking,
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
        );
      },
    );
  }
}
