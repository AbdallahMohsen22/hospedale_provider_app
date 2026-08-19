import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/data/models/service_request_model.dart';

class RequestSubmittedView extends StatelessWidget {
  const RequestSubmittedView({required this.result, super.key});
  final ServiceRequestResult result;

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
                const Spacer(),
                Container(
                  width: 90.w,
                  height: 90.w,
                  decoration: BoxDecoration(
                    color: context.customColors.brandPrimary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 40),
                ),
                hGap24,
                Text(
                  context.tr.request_submitted_successfully,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                hGap8,
                Text(
                  context.tr.request_submitted_desc,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: context.customColors.textSecondary,
                  ),
                ),
                hGap24,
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
                        context.tr.request_id_label,
                        result.requestId,
                      ), // visit_id
                      const Divider(height: 24),
                      _row(
                        context,
                        context.tr.service_type_label,
                        result.serviceType,
                      ), // service name
                      const Divider(height: 24),
                      _row(
                        context,
                        context.tr.date_label,
                        result.date,
                      ), // scheduled time (created_at
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.tr.status_label,
                            style: TextStyle(
                              color: context.customColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: context.customColors.accentBlueBg,
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Text(
                              '• ${result.status}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: context.customColors.accentBlue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () =>
                      Navigator.of(context).popUntil((r) => r.isFirst),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.customColors.brandPrimary,
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 56.h),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  child: Text(
                    context.tr.back_to_dashboard,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                hGap12,
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    context.tr.view_request_details,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      color: context.customColors.textPrimary,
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
