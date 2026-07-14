import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class VisitSummaryView extends StatelessWidget {
  const VisitSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF13354E)),
          onPressed: () => context.pushNamedAndRemoveUntil(homeDoctorPageRoute, predicate: (r) => false),
        ),
        title: Text(
          context.tr.visit_summary_title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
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
              decoration: const BoxDecoration(color: Color(0xFFECFDF5), shape: BoxShape.circle),
              child: const Icon(Icons.check_circle, size: 60, color: Color(0xFF10B981)),
            ),
            hGap20,
            Text(
              context.tr.visit_successful,
              style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E)),
            ),
            hGap12,
            Padding(
               padding: EdgeInsets.symmetric(horizontal: 24.w),
               child: Text(
                 context.tr.visit_summary_desc,
                 style: TextStyle(fontSize: 16.sp, color: const Color(0xFF64748B), height: 1.4),
                 textAlign: TextAlign.center,
               ),
            ),
            hGap40,
            _buildEarningsCard(context),
            hGap24,
            _buildFollowUpTrigger(context),
            hGap32,
            _buildVisitDetails(context),
            hGap32,
            _buildMapSection(context),
            hGap40,
            ElevatedButton.icon(
              onPressed: () => context.pushNamedAndRemoveUntil(bottomNavBarPageRoute, predicate: (r) => false),
              icon: const Icon(Icons.dashboard_outlined),
              label: Text(context.tr.back_to_dashboard),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF13354E),
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 60.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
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
           color: Colors.white,
           borderRadius: BorderRadius.circular(24.r),
           boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10)],
           border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Column(
           children: [
              Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                    Text(context.tr.earnings_label_caps, style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w800, color: const Color(0xFF64748B), letterSpacing: 0.5)),
                    Container(
                       padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                       decoration: BoxDecoration(color: const Color(0xFFD1FAE5), borderRadius: BorderRadius.circular(8.r)),
                       child: Text(context.tr.processed_caps, style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w800, color: const Color(0xFF059669))),
                    ),
                 ],
              ),
              hGap16,
              Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 crossAxisAlignment: CrossAxisAlignment.baseline,
                 textBaseline: TextBaseline.alphabetic,
                 children: [
                    Text(r"$145.00", style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
                    wGap4,
                    Text("USD", style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700, color: const Color(0xFF94A3B8))),
                 ],
              ),
              hGap16,
              const Divider(color: Color(0xFFF1F5F9)),
              hGap16,
              Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                    Text(context.tr.payment_status, style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B))),
                    Row(
                       children: [
                          const Icon(Icons.wallet, size: 16, color: Color(0xFF13354E)),
                          wGap8,
                          Text(context.tr.sent_to_wallet, style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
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
           color: const Color(0xFFE2E8F0).withValues(alpha: 0.5),
           borderRadius: BorderRadius.circular(20.r),
           border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Row(
           children: [
              const Icon(Icons.event_note, color: Color(0xFF13354E)),
              wGap16,
              Expanded(
                 child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(context.tr.follow_up_triggered, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
                       Text(
                         context.tr.follow_up_desc,
                         style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B), height: 1.4),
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
           Text(context.tr.visit_details, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
           hGap16,
           _buildDetailItem(context.tr.patient_label, "Sarah Jenkins"),
           _buildDetailItem(context.tr.visit_id_label, "#HOSP-7729-X"),
           _buildDetailItem(context.tr.duration_label, "42 ${context.tr.min_label}"),
        ],
     );
  }

  Widget _buildDetailItem(String label, String value) {
     return Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
              Text(label, style: TextStyle(fontSize: 14.sp, color: const Color(0xFF94A3B8))),
              Text(value, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
           ],
        ),
     );
  }

  Widget _buildMapSection(BuildContext context) {
     return ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Stack(
           alignment: Alignment.center,
           children: [
              Image.asset(
                 "assets/images/map_placeholder.png", // Assuming existence or using a generic map look
                 width: double.infinity,
                 height: 150.h,
                 fit: BoxFit.cover,
              ),
              Container(
                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                 decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.r), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10)]),
                 child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                       const Icon(Icons.location_on, color: Color(0xFF13354E), size: 16),
                       wGap8,
                       Text("San Francisco", style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
                    ],
                 ),
              ),
           ],
        ),
     );
  }
}
