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
      backgroundColor: Colors.white,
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
                  decoration: const BoxDecoration(color: Color(0xFF13354E), shape: BoxShape.circle),
                  child: const Icon(Icons.check, color: Colors.white, size: 40),
                ),
                hGap24,
                Text(
                  context.tr.request_submitted_successfully,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E)),
                ),
                hGap8,
                Text(
                  context.tr.request_submitted_desc,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B)),
                ),
                hGap24,
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.r),
                  decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(20.r)),
                  child: Column(
                    children: [
                      _row(context.tr.request_id_label, result.requestId),
                      const Divider(height: 24),
                      _row(context.tr.service_type_label, result.serviceType),
                      const Divider(height: 24),
                      _row(context.tr.date_label, result.date),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(context.tr.status_label, style: const TextStyle(color: Color(0xFF64748B), fontSize: 13)),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                            decoration: BoxDecoration(color: const Color(0xFFDBEAFE), borderRadius: BorderRadius.circular(20.r)),
                            child: Text(
                              '• ${result.status}',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF2563EB)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF13354E),
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 56.h),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                  ),
                  child: Text(context.tr.back_to_dashboard, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700)),
                ),
                hGap12,
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    context.tr.view_request_details,
                    style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w700, color: const Color(0xFF13354E)),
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
        Text(value, style: const TextStyle(color: Color(0xFF13354E), fontSize: 14, fontWeight: FontWeight.w800)),
      ],
    );
  }
}
