import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/booking_model.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/checkout_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/logic/bookings_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/logic/bookings_state.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class OneBookingDetailsView extends StatefulWidget {
  const OneBookingDetailsView({required this.bookingId, super.key});
  final int bookingId;

  @override
  State<OneBookingDetailsView> createState() => _OneBookingDetailsViewState();
}

class _OneBookingDetailsViewState extends State<OneBookingDetailsView> {
  @override
  void initState() {
    super.initState();
    context.read<BookingsCubit>().getBookingDetails(widget.bookingId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: BlocConsumer<BookingsCubit, BookingsState>(
        listener: (context, state) {
          state.whenOrNull(
            cancelBookingSuccess: (message) {
              AppHelper.showToast(message);
              Navigator.pop(context);
            },
            cancelBookingError: (message) {
              AppHelper.showToast(message, isError: true);
            },
            checkoutPaymentSuccess: (response) async {
              await _handleCheckoutPaymentSuccess(response);
            },
            checkoutPaymentError: (message) {
              AppHelper.showToast(message, isError: true);
            },
            reviewBookingSuccess: (message) {
              AppHelper.showToast(message);
              Navigator.pop(context); // close the bottom sheet
            },
            reviewBookingError: (message) {
              AppHelper.showToast(message, isError: true);
            },
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            getBookingDetailsLoading: () =>
                const Center(child: CircularProgressIndicator()),
            getBookingDetailsError: (message) => Center(child: Text(message)),
            getBookingDetailsSuccess: (booking) =>
                _buildDetailsBody(booking, state),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildDetailsBody(BookingModel booking, BookingsState state) {
    final scheduledDate = booking.scheduledAt != null
        ? DateTime.parse(booking.scheduledAt!)
        : null;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 180.h,
          pinned: true,
          backgroundColor: AppColors.primaryColor,
          flexibleSpace: FlexibleSpaceBar(
            background: ColoredBox(
              color: AppColors.primaryColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  hGap40,
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _getServiceIcon(booking.service?.icon),
                      color: Colors.white,
                      size: 32.sp,
                    ),
                  ),
                  hGap16,
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(booking.statusColor),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      booking.statusLabel ?? context.tr.requested_status,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSection(
                  title: context.tr.service_info,
                  child: Column(
                    children: [
                      _buildDetailRow(
                        icon: Icons.medical_services_outlined,
                        label: context.tr.service_label,
                        value:
                            booking.service?.localizedName ??
                            context.tr.na_value,
                      ),
                      hGap16,
                      _buildDetailRow(
                        icon: Icons.payments_outlined,
                        label: context.tr.price_label,
                        value:
                            "${booking.service?.price} ${context.tr.nis_currency}",
                        valueColor: const Color(0xFF10B981),
                      ),
                      hGap16,
                      _buildDetailRow(
                        icon: Icons.timer_outlined,
                        label: context.tr.duration_label,
                        value:
                            "${booking.service?.durationMinutes} ${context.tr.mins_label}",
                      ),
                    ],
                  ),
                ),
                hGap16,
                _buildSection(
                  title: context.tr.schedule_label,
                  child: Column(
                    children: [
                      _buildDetailRow(
                        icon: Icons.calendar_today_outlined,
                        label: context.tr.date_label,
                        value: scheduledDate != null
                            ? DateFormat(
                                "EEEE, dd MMM yyyy",
                              ).format(scheduledDate)
                            : context.tr.na_value,
                      ),
                      hGap16,
                      _buildDetailRow(
                        icon: Icons.access_time_outlined,
                        label: context.tr.time_label,
                        value: scheduledDate != null
                            ? DateFormat("hh:mm a").format(scheduledDate)
                            : context.tr.na_value,
                      ),
                    ],
                  ),
                ),
                hGap16,
                _buildDoctorSection(booking.assignedStaff),
                hGap16,
                _buildPaymentSection(booking, state),
                hGap16,
                _buildSection(
                  title: context.tr.location_label,
                  child: _buildAddressSection(booking.address, booking),
                ),
                if (booking.notes != null && booking.notes!.isNotEmpty) ...[
                  hGap16,
                  _buildSection(
                    title: context.tr.notes_label,
                    child: Text(
                      booking.notes!,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFF64748B),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
                hGap40,
                if (booking.status == 'requested')
                  CustomButton(
                    label: context.tr.cancel_booking,
                    loading: state.maybeWhen(
                      cancelBookingLoading: () => true,
                      orElse: () => false,
                    ),
                    onPressed: () {
                      context.read<BookingsCubit>().cancelBooking(booking.id!);
                    },
                    backgroundColor: Colors.white,
                    borderColor: Colors.red,
                    foregroundColor: Colors.red,
                  ),
                if (booking.status == 'completed' && booking.feedback == null)
                  CustomButton(
                    label: context.tr.review_booking,
                    loading: state.maybeWhen(
                      reviewBookingLoading: () => true,
                      orElse: () => false,
                    ),
                    onPressed: () {
                      _showReviewBottomSheet(context, booking.id!);
                    },
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: Colors.white,
                  ),
                hGap100,
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
            ),
          ),
          hGap16,
          child,
        ],
      ),
    );
  }

  Widget _buildDoctorSection(StaffModel? staff) {
    return _buildSection(
      title: context.tr.doctor_info,
      child: staff == null
          ? Row(
              children: [
                const Icon(
                  Icons.info_outline,
                  color: Color(0xFF64748B),
                  size: 20,
                ),
                wGap12,
                Expanded(
                  child: Text(
                    context.tr.no_doctor_accepted,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ),
              ],
            )
          : Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20.r,
                      backgroundColor: const Color(0xFFF1F5F9),
                      backgroundImage: staff.avatar != null
                          ? NetworkImage(staff.avatar!)
                          : null,
                      child: staff.avatar == null
                          ? const Icon(
                              Icons.person,
                              color: AppColors.primaryColor,
                            )
                          : null,
                    ),
                    wGap12,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            staff.name ?? context.tr.na_value,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          Text(
                            staff.specialization ??
                                context.tr.general_practitioner,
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
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Color(0xFFF59E0B),
                            size: 14,
                          ),
                          wGap4,
                          Text(
                            staff.rating ?? "0.0",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFF59E0B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }

  Widget _buildPaymentSection(BookingModel booking, BookingsState state) {
    final payment = booking.payment;
    return _buildSection(
      title: context.tr.payment_info,
      child: payment == null
          ? Column(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Color(0xFFEF4444),
                      size: 20,
                    ),
                    wGap12,
                    Expanded(
                      child: Text(
                        context.tr.not_paid_yet,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFEF4444),
                        ),
                      ),
                    ),
                  ],
                ),
                hGap16,
                CustomButton(
                  label: context.tr.pay_now,
                  foregroundColor: Colors.white,
                  loading: state.maybeWhen(
                    checkoutPaymentLoading: () => true,
                    orElse: () => false,
                  ),
                  onPressed: () => _showPaymentMethodBS(booking),
                ),
              ],
            )
          : Column(
              children: [
                _buildDetailRow(
                  icon: Icons.account_balance_wallet_outlined,
                  label: context.tr.amount_label,
                  value: "${payment.amount} ${context.tr.nis_currency}",
                  valueColor: const Color(0xFF10B981),
                ),
                hGap16,
                _buildDetailRow(
                  icon: Icons.credit_card_outlined,
                  label: context.tr.payment_method_label,
                  value: payment.method?.toUpperCase() ?? context.tr.na_value,
                ),
                hGap16,
                _buildDetailRow(
                  icon: Icons.check_circle_outline,
                  label: context.tr.status_label,
                  value: payment.status?.toUpperCase() ?? context.tr.na_value,
                  valueColor: payment.status == 'paid'
                      ? const Color(0xFF10B981)
                      : const Color(0xFFEF4444),
                ),
                if (payment.status == 'pending' &&
                    payment.method?.toLowerCase() == 'card') ...[
                  hGap16,
                  CustomButton(
                    label: context.tr.complete_payment,
                    foregroundColor: Colors.white,
                    loading: state.maybeWhen(
                      checkoutPaymentLoading: () => true,
                      orElse: () => false,
                    ),
                    onPressed: () => _checkoutWithCard(booking),
                  ),
                ],
              ],
            ),
    );
  }

  void _checkoutWithCard(BookingModel booking) {
    context.read<BookingsCubit>().checkoutPayment(
      visitId: booking.id!,
      method: 'card',
      amount: booking.service?.price ?? paymentAmount(booking),
    );
  }

  String paymentAmount(BookingModel booking) {
    return booking.payment?.amount ?? booking.service?.price ?? '0.00';
  }

  Future<void> _handleCheckoutPaymentSuccess(
    CheckoutResponseModel response,
  ) async {
    final paymentUrl = response.data?.paymentUrl;
    final isCardPayment =
        response.data?.payment?.method?.toLowerCase() == 'card';

    if (isCardPayment && paymentUrl != null && paymentUrl.isNotEmpty) {
      final opened = await IntentUtils.openPaymentWebView(paymentUrl);
      if (!mounted) return;
      await context.read<BookingsCubit>().getBookingDetails(widget.bookingId);
      if (!opened) {
        AppHelper.showToast(
          response.message ?? context.tr.payment_checkout,
          isError: true,
        );
      }
      return;
    }

    AppHelper.showToast(
      response.message ?? context.tr.payment_success,
    );
  }

  void _showPaymentMethodBS(BookingModel booking) {
    final bookingsCubit = context.read<BookingsCubit>();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr.select_payment_method,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            hGap20,
            _buildPaymentMethodItem(
              icon: Icons.credit_card,
              title: context.tr.card_method,
              subtitle: context.tr.card_method_desc,
              onTap: () {
                Navigator.pop(context);
                _checkoutWithCard(booking);
              },
            ),
            hGap16,
            _buildPaymentMethodItem(
              icon: Icons.money,
              title: context.tr.cash_method,
              subtitle: context.tr.cash_method_desc,
              onTap: () {
                Navigator.pop(context);
                bookingsCubit.checkoutPayment(
                  visitId: booking.id!,
                  method: "cash",
                  amount: booking.service?.price ?? "0.00",
                );
              },
            ),
            hGap20,
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE2E8F0)),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: const BoxDecoration(
                color: Color(0xFFF1F5F9),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primaryColor),
            ),
            wGap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(0xFF64748B),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(icon, size: 18, color: AppColors.primaryColor),
        ),
        wGap12,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: valueColor ?? AppColors.primaryColor,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAddressSection(dynamic address, BookingModel booking) {
    if (address == null) return Text(context.tr.no_address_provided);

    // Case 1: Address is a Map (Direct object)
    if (address is Map) {
      final map = Map<String, dynamic>.from(address);
      return _buildParsedAddress(map, booking);
    }

    // Case 2: Address is a List
    if (address is List) {
      if (address.isEmpty) return Text(context.tr.no_address_provided);
      final first = address.first;

      // Case 2.1: First element is a JSON string
      if (first is String && first.startsWith('{')) {
        try {
          final map = Map<String, dynamic>.from(jsonDecode(first));
          return _buildParsedAddress(map, booking);
        } catch (_) {
          return _buildRawAddress(first, booking);
        }
      }

      // Case 2.2: First element is a plain string
      if (first is String) {
        return _buildRawAddress(first, booking);
      }
    }

    return Text(context.tr.no_address_provided);
  }

  Widget _buildParsedAddress(Map<String, dynamic> map, BookingModel booking) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: Color(0xFF64748B),
                    size: 16,
                  ),
                  wGap8,
                  Expanded(
                    child: Text(
                      "${map['street'] ?? ''}, ${map['city'] ?? ''}",
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              if ((map['house_number'] != null && map['house_number'].toString().trim().isNotEmpty) ||
                  (map['apartment_number'] != null && map['apartment_number'].toString().trim().isNotEmpty)) ...[
                hGap8,
                Padding(
                  padding: EdgeInsets.only(left: 24.w),
                  child: Text(
                    [
                      if (map['house_number'] != null && map['house_number'].toString().trim().isNotEmpty)
                        "${context.tr.house_label} ${map['house_number']}",
                      if (map['apartment_number'] != null && map['apartment_number'].toString().trim().isNotEmpty)
                        "${context.tr.apartment_label} ${map['apartment_number']}",
                    ].join(', '),
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ),
              ],
              if (map['house_code'] != null &&
                  map['house_code'].toString().isNotEmpty) ...[
                hGap4,
                Padding(
                  padding: EdgeInsets.only(left: 24.w),
                  child: Text(
                    "${context.tr.gate_code_label}: ${map['house_code']}",
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (booking.latitude != null && booking.longitude != null) ...[
          wGap16,
          _buildMapButton(booking.latitude!, booking.longitude!),
        ],
      ],
    );
  }

  Widget _buildRawAddress(String address, BookingModel booking) {
    return Row(
      children: [
        const Icon(Icons.location_on, color: Color(0xFF64748B), size: 16),
        wGap8,
        Expanded(
          child: Text(
            address,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
          ),
        ),
        if (booking.latitude != null && booking.longitude != null) ...[
          wGap16,
          _buildMapButton(booking.latitude!, booking.longitude!),
        ],
      ],
    );
  }

  Color _getStatusColor(String? colorName) {
    switch (colorName) {
      case 'yellow':
        return const Color(0xFFF59E0B);
      case 'green':
        return const Color(0xFF10B981);
      case 'red':
        return const Color(0xFFEF4444);
      case 'blue':
        return const Color(0xFF3B82F6);
      default:
        return const Color(0xFF64748B);
    }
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

  void _showReviewBottomSheet(BuildContext context, int bookingId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (sheetContext) {
        return BlocProvider.value(
          value: context.read<BookingsCubit>(),
          child: _BookingReviewBottomSheet(bookingId: bookingId),
        );
      },
    );
  }

  Widget _buildMapButton(String lat, String lng) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _launchMap(lat, lng),
        borderRadius: BorderRadius.circular(12.r),
        child: Column(
          children: [
            Text(
              context.tr.my_location,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Icon(
                Icons.location_on,
                color: AppColors.primaryColor,
                size: 20.r,
              ),
            ),
          ],
        ),
      ),
    );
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
}

class _BookingReviewBottomSheet extends StatefulWidget {
  const _BookingReviewBottomSheet({required this.bookingId});
  final int bookingId;

  @override
  State<_BookingReviewBottomSheet> createState() =>
      __BookingReviewBottomSheetState();
}

class __BookingReviewBottomSheetState extends State<_BookingReviewBottomSheet> {
  int rating = 0;
  int wouldRecommend = 1; // 1 for Yes, 0 for No
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              hGap16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.tr.rate_experience,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF13354E),
                    ),
                  ),
                  IconButton(
                    icon: Container(
                      padding: EdgeInsets.all(4.r),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF1F5F9),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Color(0xFF64748B),
                        size: 16,
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              hGap24,
              Align(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    final starIndex = index + 1;
                    final isFilled = index < rating;
                    return GestureDetector(
                      onTap: () => setState(() => rating = starIndex),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: AnimatedScale(
                          scale: isFilled ? 1.1 : 1.0,
                          duration: const Duration(milliseconds: 150),
                          child: Icon(
                            isFilled
                                ? Icons.star_rounded
                                : Icons.star_border_rounded,
                            size: 48.sp,
                            color: isFilled
                                ? const Color(0xFFFBBF24)
                                : const Color(0xFFCBD5E1),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              hGap32,
              Text(
                context.tr.would_recommend,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF13354E),
                ),
              ),
              hGap12,
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => wouldRecommend = 1),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        decoration: BoxDecoration(
                          color: wouldRecommend == 1
                              ? const Color(0xFFECFDF5)
                              : Colors.white,
                          border: Border.all(
                            color: wouldRecommend == 1
                                ? const Color(0xFF10B981)
                                : const Color(0xFFE2E8F0),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.thumb_up_alt_outlined,
                              color: wouldRecommend == 1
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFF64748B),
                              size: 18.sp,
                            ),
                            wGap8,
                            Text(
                              context.tr.yes_label,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700,
                                color: wouldRecommend == 1
                                    ? const Color(0xFF065F46)
                                    : const Color(0xFF475569),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  wGap16,
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => wouldRecommend = 0),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        decoration: BoxDecoration(
                          color: wouldRecommend == 0
                              ? const Color(0xFFFEF2F2)
                              : Colors.white,
                          border: Border.all(
                            color: wouldRecommend == 0
                                ? const Color(0xFFEF4444)
                                : const Color(0xFFE2E8F0),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.thumb_down_alt_outlined,
                              color: wouldRecommend == 0
                                  ? const Color(0xFFEF4444)
                                  : const Color(0xFF64748B),
                              size: 18.sp,
                            ),
                            wGap8,
                            Text(
                              context.tr.no_label,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700,
                                color: wouldRecommend == 0
                                    ? const Color(0xFF991B1B)
                                    : const Color(0xFF475569),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              hGap32,
              Text(
                context.tr.comments_optional,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF13354E),
                ),
              ),
              hGap12,
              TextFormField(
                controller: _commentController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: context.tr.write_something,
                  hintStyle: TextStyle(
                    color: const Color(0xFF94A3B8),
                    fontSize: 13.sp,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF8FAFC),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: const BorderSide(
                      color: AppColors.primaryColor,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: EdgeInsets.all(16.r),
                ),
              ),
              hGap32,
              BlocBuilder<BookingsCubit, BookingsState>(
                builder: (context, state) {
                  final isLoading = state.maybeWhen(
                    reviewBookingLoading: () => true,
                    orElse: () => false,
                  );
                  return CustomButton(
                    label: context.tr.submit_review,
                    loading: isLoading,
                    onPressed: () {
                      if (rating == 0) {
                        AppHelper.showToast(
                          context.tr.rate_experience,
                          isError: true,
                        );
                        return;
                      }
                      context.read<BookingsCubit>().reviewBooking(
                        id: widget.bookingId,
                        rating: rating,
                        comment: _commentController.text,
                        wouldRecommend: wouldRecommend,
                      );
                    },
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: Colors.white,
                  );
                },
              ),
              hGap16,
            ],
          ),
        ),
      ),
    );
  }
}
