import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class VisitCompletionView extends StatelessWidget {
  const VisitCompletionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF13354E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Visit Completion",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
             onPressed: () {},
             child: const Text("Save", style: TextStyle(color: Color(0xFF13354E), fontWeight: FontWeight.w800)),
          ),
          wGap12,
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildReadinessBar(),
            hGap32,
            _buildOutcomeSection(),
            hGap24,
            _buildInputField("Primary Reason for Outcome", "All objectives met"),
            hGap24,
            Text(
              "Priority Actions",
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E)),
            ),
            hGap16,
            _buildPriorityItem(
              Icons.warning_amber_rounded,
              "Escalation Required",
              "Flag for immediate clinical follow-up",
              const Color(0xFFFEF2F2),
              const Color(0xFFEF4444),
              isSwitch: true,
            ),
            hGap12,
            _buildPriorityItem(
              Icons.medication_outlined,
              "Medication Reconciliation",
              "Updated 3 prescriptions",
              const Color(0xFFF8FAFC),
              const Color(0xFF13354E),
              isChecked: true,
            ),
            hGap12,
            _buildPriorityItem(
              Icons.assignment_outlined,
              "Plan of Care Update",
              "Requires signature",
              const Color(0xFFF8FAFC),
              const Color(0xFF13354E),
              isChecked: false,
            ),
            hGap32,
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/visitSummary'),
              icon: const Icon(Icons.edit_note),
              label: const Text("Sign and Submit"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF13354E),
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 60.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
              ),
            ),
            hGap12,
            OutlinedButton(
               onPressed: () {},
               style: OutlinedButton.styleFrom(
                  minimumSize: Size(double.infinity, 60.h),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
               ),
               child: const Text("Save as Draft", style: TextStyle(color: Color(0xFF13354E), fontWeight: FontWeight.w800)),
            ),
            hGap20,
            Center(
               child: Text(
                 "By signing, you confirm that the documented care reflects the visit provided.",
                 style: TextStyle(fontSize: 11.sp, color: const Color(0xFF94A3B8)),
                 textAlign: TextAlign.center,
               ),
            ),
            hGap40,
            _buildProviderPortalCard(),
            hGap60,
          ],
        ),
      ),
    );
  }

  Widget _buildReadinessBar() {
     return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text("Documentation Readiness", style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700, color: const Color(0xFF64748B))),
                 Text("100%", style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
              ],
           ),
           hGap8,
           LinearProgressIndicator(
              value: 1,
              backgroundColor: const Color(0xFFF1F5F9),
              color: const Color(0xFF13354E),
              borderRadius: BorderRadius.circular(10.r),
              minHeight: 8,
           ),
        ],
     );
  }

  Widget _buildOutcomeSection() {
     return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text("Visit Outcome", style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
           hGap16,
           Row(
              children: [
                 Expanded(child: _buildChoiceChip("Complete", true)),
                 wGap12,
                 Expanded(child: _buildChoiceChip("Incomplete", false)),
              ],
           ),
        ],
     );
  }

  Widget _buildChoiceChip(String label, bool isSelected) {
     return Container(
        height: 56.h,
        decoration: BoxDecoration(
           color: isSelected ? const Color(0xFF13354E) : const Color(0xFFF1F5F9),
           borderRadius: BorderRadius.circular(12.r),
        ),
        child: Center(
           child: Text(
             label,
             style: TextStyle(
               fontSize: 16.sp,
               fontWeight: FontWeight.w800,
               color: isSelected ? Colors.white : const Color(0xFF64748B),
             ),
           ),
        ),
     );
  }

  Widget _buildInputField(String label, String value) {
     return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(label, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700, color: const Color(0xFF64748B))),
           hGap8,
           Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                 color: Colors.white,
                 borderRadius: BorderRadius.circular(12.r),
                 border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                    Text(value, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700, color: const Color(0xFF13354E))),
                    const Icon(Icons.expand_more, color: Color(0xFF94A3B8)),
                 ],
              ),
           ),
        ],
     );
  }

  Widget _buildPriorityItem(IconData icon, String title, String subtitle, Color bgColor, Color iconColor, {bool isSwitch = false, bool? isChecked}) {
     return Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
           color: bgColor,
           borderRadius: BorderRadius.circular(20.r),
           border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Row(
           children: [
              Container(
                 padding: EdgeInsets.all(10.r),
                 decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.r)),
                 child: Icon(icon, color: iconColor, size: 20),
              ),
              wGap16,
              Expanded(
                 child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(title, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
                       Text(subtitle, style: TextStyle(fontSize: 12.sp, color: iconColor.withValues(alpha: 0.8), fontWeight: FontWeight.w600)),
                    ],
                 ),
              ),
              if (isSwitch)
                Switch(value: false, onChanged: (v){}, activeThumbColor: const Color(0xFF13354E)),
              if (isChecked != null)
                Icon(isChecked ? Icons.check_circle : Icons.circle_outlined, color: isChecked ? const Color(0xFF13354E) : const Color(0xFFCBD5E1), size: 24),
           ],
        ),
     );
  }

  Widget _buildProviderPortalCard() {
     return Container(
        padding: EdgeInsets.all(24.r),
        decoration: BoxDecoration(
           gradient: const LinearGradient(colors: [Color(0xFFE2E8F0), Color(0xFFF8FAFC)]),
           borderRadius: BorderRadius.circular(24.r),
        ),
        child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
              Text("PROVIDER PORTAL", style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E), letterSpacing: 0.5)),
              hGap4,
              Text("Healthcare Management System", style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E).withValues(alpha: 0.7))),
           ],
        ),
     );
  }
}
