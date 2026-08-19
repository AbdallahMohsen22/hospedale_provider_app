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
      backgroundColor: context.customColors.surface,
      body: SafeArea(
        child: ResponsiveScaffoldBody(
          child: Padding(
            padding: EdgeInsets.all(24.r),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      color: context.customColors.textPrimary,
                    ),
                    onPressed: () =>
                        Navigator.of(context).popUntil((r) => r.isFirst),
                  ),
                ),
                hGap24,
                Container(
                  width: 100.w,
                  height: 100.w,
                  decoration: BoxDecoration(
                    color: context.customColors.accentBlueBg,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 64.w,
                      height: 64.w,
                      decoration: BoxDecoration(
                        color: context.customColors.brandPrimary,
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
                    color: context.customColors.textPrimary,
                  ),
                ),
                hGap8,
                Text(
                  context.tr.payout_requested_desc,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: context.customColors.textSecondary,
                  ),
                ),
                hGap32,
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.r),
                  decoration: BoxDecoration(
                    color: context.customColors.scaffoldBackground,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    children: [
                      _row(
                        context,
                        context.tr.amount_label,
                        '\$${result.amount.toStringAsFixed(2)}',
                      ),
                      const Divider(height: 24),
                      _row(
                        context,
                        context.tr.destination_label,
                        result.destinationLabel,
                      ),
                      const Divider(height: 24),
                      _row(
                        context,
                        context.tr.estimated_arrival,
                        result.estimatedArrival,
                      ),
                    ],
                  ),
                ),
                hGap24,
                LinearProgressIndicator(
                  value: 0.4,
                  minHeight: 6.h,
                  backgroundColor: context.customColors.borderStrong,
                  color: context.customColors.brandPrimary,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                hGap8,
                Text(
                  context.tr.processing_request_caps,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textMuted,
                    letterSpacing: 1,
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () =>
                      Navigator.of(context).popUntil((r) => r.isFirst),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.customColors.brandPrimary,
                    foregroundColor: context.customColors.onBrandPrimary,
                    minimumSize: Size(double.infinity, 56.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    context.tr.done_label,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: context.customColors.textSecondary,
            fontSize: 13,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: context.customColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
