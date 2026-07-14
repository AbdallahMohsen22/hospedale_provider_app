import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/quick_booking_response_model.dart';
import 'package:intl/intl.dart';

class PaymentSuccessView extends StatelessWidget {
  const PaymentSuccessView({super.key, this.response});
  final QuickBookingResponseModel? response;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final bookingData = response?.data;
    final totalAmount = bookingData?.service?.price ?? "0.00";
    final serviceName =
        bookingData?.service?.name ?? tr.service_label;
    final bookingId = bookingData?.id?.toString() ?? "0";

    var addressStr = tr.no_address_provided;
    if (bookingData?.address != null && bookingData!.address!.isNotEmpty) {
      try {
        final addressJson = jsonDecode(bookingData.address![0]);
        addressStr =
            "${addressJson['house_number']}, ${addressJson['street']}, ${addressJson['city']}";
      } catch (_) {
        addressStr = bookingData.address![0];
      }
    }

    final bookedOnText = tr.payment_booked_on(
      DateFormat('MMM dd, yyyy • HH:mm', Intl.getCurrentLocale())
          .format(DateTime.now()),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              hGap40,
              _buildSuccessIcon(),
              hGap24,
              Text(
                tr.payment_success_title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                ),
              ),
              hGap8,
              Text(
                tr.payment_success_subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
              hGap24,
              _buildPaymentBadge("$totalAmount ${tr.nis_currency}"),
              hGap32,
              _buildProviderCard(context),
              hGap24,
              _buildReceiptCard(
                context,
                bookingId,
                serviceName,
                totalAmount,
                addressStr,
                bookedOnText,
              ),
              hGap32,
              _buildActionButtons(context),
              hGap24,
              _buildFooter(context),
              hGap40,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIcon() {
    return Container(
      width: 80.w,
      height: 80.h,
      decoration: const BoxDecoration(
        color: Color(0xFF10B981),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color(0x3310B981),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: const Icon(Icons.check, color: Colors.white, size: 40),
    );
  }

  Widget _buildPaymentBadge(String amount) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Text(
        amount,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w800,
          color: const Color(0xFF13354E),
        ),
      ),
    );
  }

  Widget _buildProviderCard(BuildContext context) {
    final tr = context.tr;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF13354E),
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: const [
          BoxShadow(
            color: Color(0x2213354E),
            blurRadius: 15,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 140.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF2DD4BF).withValues(alpha: 0.2),
              borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            ),
            child: const Center(
              child: Icon(
                Icons.location_on,
                color: Color(0xFF2DD4BF),
                size: 40,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24.r,
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.person, color: Color(0xFF13354E)),
                ),
                wGap12,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr.status_label.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: Colors.white.withValues(alpha: 0.6),
                          letterSpacing: 0.5,
                        ),
                      ),
                      hGap4,
                      Text(
                        response?.data?.statusLabel ?? tr.requested_status,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                wGap8,
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        tr.payment_dispatch_label,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: Colors.white.withValues(alpha: 0.6),
                        ),
                        textAlign: TextAlign.end,
                      ),
                      Text(
                        tr.pending,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFF2DD4BF),
                        ),
                        textAlign: TextAlign.end,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReceiptCard(
    BuildContext context,
    String bookingId,
    String serviceName,
    String total,
    String address,
    String bookedOnText,
  ) {
    final tr = context.tr;
    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  tr.payment_booking_summary,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF13354E),
                  ),
                ),
              ),
              wGap8,
              Text(
                tr.payment_booking_ref(bookingId),
                style: TextStyle(
                  fontSize: 12.sp,
                  color: const Color(0xFF94A3B8),
                ),
              ),
            ],
          ),
          hGap24,
          _buildReceiptRow(
            serviceName,
            "$total ${tr.nis_currency}",
          ),
          hGap12,
          _buildReceiptRow(
            tr.service_fee,
            "0.00 ${tr.nis_currency}",
          ),
          hGap20,
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          hGap20,
          Row(
            children: [
              Expanded(
                child: Text(
                  tr.payment_total_amount_label,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF13354E),
                  ),
                ),
              ),
              wGap8,
              Text(
                "$total ${tr.nis_currency}",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF13354E),
                ),
              ),
            ],
          ),
          hGap16,
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${tr.address_label}:",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF13354E),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  address,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF64748B),
                  ),
                ),
                hGap8,
                Text(
                  bookedOnText,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: const Color(0xFFCBD5E1),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReceiptRow(String label, String value, {bool isOffer = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13.sp,
                color: isOffer ? const Color(0xFF10B981) : const Color(0xFF64748B),
                fontWeight: isOffer ? FontWeight.w700 : FontWeight.w500,
                height: 1.3,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          wGap12,
          Text(
            value,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: isOffer ? const Color(0xFF10B981) : const Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final tr = context.tr;
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              bottomNavBarPageRoute,
              (route) => false,
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF13354E),
              padding: EdgeInsets.symmetric(vertical: 20.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              elevation: 4,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.home, color: Colors.white, size: 20),
                wGap12,
                Flexible(
                  child: Text(
                    tr.payment_back_to_home,
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        hGap16,
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                bottomNavBarPageRoute,
                (route) => false,
                arguments: 1,
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFE2E8F0)),
              padding: EdgeInsets.symmetric(vertical: 18.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.list_alt,
                  color: Color(0xFF13354E),
                  size: 20,
                ),
                wGap12,
                Flexible(
                  child: Text(
                    tr.payment_view_my_bookings,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: const Color(0xFF13354E),
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    final tr = context.tr;
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          tr.payment_questions_booking,
          style: TextStyle(fontSize: 13.sp, color: const Color(0xFF94A3B8)),
          textAlign: TextAlign.center,
        ),
        Text(
          " ${tr.payment_contact_support}",
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
            decoration: TextDecoration.underline,
          ),
        ),
      ],
    );
  }
}
