import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class VisitSummaryView extends StatelessWidget {
  const VisitSummaryView({this.data, super.key});

  final Map<String, dynamic>? data;

  String? _field(List<String> keys) {
    for (final key in keys) {
      final value = data?[key];
      if (value != null && value.toString().isNotEmpty) {
        return value.toString();
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: context.customColors.textPrimary),
          onPressed: () => context.pushNamedAndRemoveUntil(
            homeDoctorPageRoute,
            predicate: (r) => false,
          ),
        ),
        title: Text(
          context.tr.visit_summary_title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: context.customColors.successBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle,
                size: 60,
                color: context.customColors.success,
              ),
            ),
            hGap20,
            Text(
              context.tr.visit_successful,
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            hGap12,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Text(
                context.tr.visit_summary_desc,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: context.customColors.textSecondary,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            hGap40,
            //_buildEarningsCard(context),
            hGap24,
            if (_field(['follow_up', 'follow_up_triggered']) != null) ...[
              _buildFollowUpTrigger(context),
              hGap32,
            ],
            _buildVisitDetails(context),
            hGap40,
            ElevatedButton.icon(
              onPressed: () => context.pushNamedAndRemoveUntil(
                bottomNavBarPageRoute,
                predicate: (r) => false,
              ),
              icon: const Icon(Icons.dashboard_outlined),
              label: Text(context.tr.back_to_dashboard),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.customColors.brandPrimary,
                foregroundColor: context.customColors.onBrandPrimary,
                minimumSize: Size(double.infinity, 60.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
                ),
              ),
            ),
            hGap60,
          ],
        ),
      ),
    );
  }

  Widget _buildEarningsCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
          ),
        ],
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.earnings_label_caps,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textSecondary,
                  letterSpacing: 0.5,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: context.customColors.successBg,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  context.tr.processed_caps,
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.success,
                  ),
                ),
              ),
            ],
          ),
          hGap16,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                _field(['amount', 'earnings', 'payment_amount']) ?? '--',
                style: TextStyle(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              wGap4,
              Text(
                _field(['currency']) ?? context.tr.nis_currency,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.textMuted,
                ),
              ),
            ],
          ),
          hGap16,
          Divider(color: context.customColors.border),
          hGap16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.payment_status,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: context.customColors.textSecondary,
                ),
              ),
              Row(
                children: [
                  Icon(
                    Icons.wallet,
                    size: 16,
                    color: context.customColors.textPrimary,
                  ),
                  wGap8,
                  Text(
                    context.tr.sent_to_wallet,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFollowUpTrigger(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.borderStrong.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Row(
        children: [
          Icon(Icons.event_note, color: context.customColors.textPrimary),
          wGap16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.follow_up_triggered,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  context.tr.follow_up_desc,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.customColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVisitDetails(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.visit_details,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
        hGap16,
        if (_field(['patient_name', 'patient']) != null)
          _buildDetailItem(
            context,
            context.tr.patient_label,
            _field(['patient_name', 'patient'])!,
          ),
        _buildDetailItem(
          context,
          context.tr.visit_id_label,
          '#${_field(['visit_id', 'visitId', 'id']) ?? '--'}',
        ),
        if (_field(['duration', 'duration_minutes']) != null)
          _buildDetailItem(
            context,
            context.tr.duration_label,
            "${_field(['duration', 'duration_minutes'])} ${context.tr.min_label}",
          ),
      ],
    );
  }

  Widget _buildDetailItem(BuildContext context, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              color: context.customColors.textMuted,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
