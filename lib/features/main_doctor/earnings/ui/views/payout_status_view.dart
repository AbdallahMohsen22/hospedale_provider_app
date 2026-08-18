import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/data/models/earnings_model.dart';

class PayoutStatusView extends StatelessWidget {
  const PayoutStatusView({required this.result, super.key});
  final PayoutRequestResult result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ResponsiveScaffoldBody(
          child: Padding(
            padding: EdgeInsets.all(24.r),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
                    onPressed: () =>
                        Navigator.of(context).popUntil((r) => r.isFirst),
                  ),
                ),
                hGap24,
                Container(
                  width: 100.w,
                  height: 100.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 64.w,
                      height: 64.w,
                      decoration: const BoxDecoration(
                        color: Color(0xFF13354E),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.account_balance_wallet,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ),
                hGap24,
                Text(
                  context.tr.payout_requested,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF13354E),
                  ),
                ),
                hGap8,
                Text(
                  context.tr.payout_requested_desc,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B)),
                ),
                hGap32,
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    children: [
                      _row(context.tr.amount_label, '\$${result.amount.toStringAsFixed(2)}'),
                      const Divider(height: 24),
                      _row(context.tr.destination_label, result.destinationLabel),
                      const Divider(height: 24),
                      _row(context.tr.estimated_arrival, result.estimatedArrival),
                    ],
                  ),
                ),
                hGap24,
                LinearProgressIndicator(
                  value: 0.4,
                  minHeight: 6.h,
                  backgroundColor: const Color(0xFFE2E8F0),
                  color: const Color(0xFF13354E),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                hGap8,
                Text(
                  context.tr.processing_request_caps,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF94A3B8),
                    letterSpacing: 1,
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () =>
                      Navigator.of(context).popUntil((r) => r.isFirst),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF13354E),
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 56.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    context.tr.done_label,
                    style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF64748B), fontSize: 13)),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF13354E),
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
