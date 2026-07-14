import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class IVTreatmentReportView extends StatefulWidget {
  const IVTreatmentReportView({super.key});

  @override
  State<IVTreatmentReportView> createState() => _IVTreatmentReportViewState();
}

class _IVTreatmentReportViewState extends State<IVTreatmentReportView> {
  String _selectedFluid = "Normal Saline";
  String _selectedSite = "R. Forearm";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 16, color: Color(0xFF13354E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "IV Treatment Report",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text("Save Draft", style: TextStyle(color: Color(0xFF13354E))),
          ),
          wGap12,
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPatientHeader(),
            hGap24,
            _buildSectionLabel("IV FLUID TYPE"),
            hGap12,
            _buildFluidSelection(),
            hGap24,
            Row(
              children: [
                Expanded(child: _buildInputSection("BATCH NUMBER", "B-2023-X9")),
                wGap16,
                Expanded(child: _buildInputSection("DRIP RATE (GTT/MIN)", "60")),
              ],
            ),
            hGap24,
            _buildSectionLabel("INSERTION SITE"),
            hGap12,
            _buildInsertionSiteGrid(),
            hGap24,
            _buildSectionLabel("VITAL SIGNS MONITORING", rightText: "Captured: 14:20 PM"),
            hGap12,
            _buildVitalsSummary(),
            hGap24,
            _buildSectionLabel("NURSE SIGNATURE"),
            hGap12,
            _buildSignaturePad(),
            hGap12,
            const Center(
              child: Text(
                "By signing, I verify that the IV treatment was administered per protocols.",
                style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8)),
              ),
            ),
            hGap100,
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomButton(),
    );
  }

  Widget _buildPatientHeader() {
     return Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
           color: Colors.white,
           borderRadius: BorderRadius.circular(20.r),
           boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
        ),
        child: Column(
           children: [
              Row(
                 children: [
                    CircleAvatar(
                       radius: 28.r,
                       backgroundColor: const Color(0xFFE2E8F0),
                       child: const Icon(Icons.person, color: Color(0xFF64748B)),
                    ),
                    wGap16,
                    Expanded(
                       child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             Text("Sarah Jenkins", style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
                             Text("ID: #88291-PT | 42 yrs", style: TextStyle(fontSize: 13.sp, color: const Color(0xFF94A3B8))),
                          ],
                       ),
                    ),
                    Container(
                       padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                       decoration: BoxDecoration(color: const Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(8.r)),
                       child: Column(
                          children: [
                             Text("ALLERGY:", style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w800, color: const Color(0xFFEF4444))),
                             Text("PENICILLIN", style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w800, color: const Color(0xFFEF4444))),
                          ],
                       ),
                    ),
                 ],
              ),
              const Divider(height: 32),
              Row(
                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                 children: [
                    _buildStat("WEIGHT", "68 kg"),
                    _buildStat("LAST BP", "120/80", valueColor: const Color(0xFF10B981)),
                    _buildStat("HISTORY", "Chronic Fatigue"),
                 ],
              ),
           ],
        ),
     );
  }

  Widget _buildStat(String label, String value, {Color? valueColor}) {
     return Column(
        children: [
           Text(label, style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w800, color: const Color(0xFF94A3B8))),
           Text(value, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800, color: valueColor ?? const Color(0xFF13354E))),
        ],
     );
  }

  Widget _buildSectionLabel(String label, {String? rightText}) {
     return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
           Text(label, style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w800, color: const Color(0xFF64748B))),
           if (rightText != null)
             Text(rightText, style: TextStyle(fontSize: 10.sp, color: const Color(0xFF94A3B8))),
        ],
     );
  }

  Widget _buildFluidSelection() {
     final fluids = ["Normal Saline", "Multivitamin", "Lactated Ringer", "Dextrose 5%"];
     return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
           crossAxisCount: 2,
           childAspectRatio: 3,
           mainAxisSpacing: 12,
           crossAxisSpacing: 12,
        ),
        itemCount: fluids.length,
        itemBuilder: (context, index) {
           final fluid = fluids[index];
           final isSelected = _selectedFluid == fluid;
           return GestureDetector(
              onTap: () => setState(() => _selectedFluid = fluid),
              child: Container(
                 decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: isSelected ? const Color(0xFF13354E) : const Color(0xFFE2E8F0), width: isSelected ? 2 : 1),
                 ),
                 child: Stack(
                    alignment: Alignment.center,
                    children: [
                       Text(fluid, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800, color: isSelected ? const Color(0xFF13354E) : const Color(0xFF64748B))),
                       if (isSelected)
                         const Positioned(right: 8, child: Icon(Icons.check_circle, size: 16, color: Color(0xFF13354E))),
                    ],
                 ),
              ),
           );
        },
     );
  }

  Widget _buildInputSection(String label, String hint) {
     return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(label, style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w800, color: const Color(0xFF94A3B8))),
           hGap8,
           Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.r), border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Text(hint, style: TextStyle(fontSize: 14.sp, color: const Color(0xFF13354E))),
           ),
        ],
     );
  }

  Widget _buildInsertionSiteGrid() {
     final sites = ["L. Forearm", "R. Forearm", "L. Hand", "R. Hand"];
     return Container(
        height: 200.h,
        decoration: BoxDecoration(
           color: Colors.white,
           borderRadius: BorderRadius.circular(20.r),
           border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Stack(
           alignment: Alignment.center,
           children: [
              Icon(Icons.person, size: 120, color: const Color(0xFFCBD5E1).withValues(alpha: 0.5)),
              Column(
                 children: [
                    Expanded(
                       child: Row(
                          children: [
                             _buildSiteButton(sites[0]),
                             _buildSiteButton(sites[1]),
                          ],
                       ),
                    ),
                    Expanded(
                       child: Row(
                          children: [
                             _buildSiteButton(sites[2]),
                             _buildSiteButton(sites[3]),
                          ],
                       ),
                    ),
                 ],
              ),
           ],
        ),
     );
  }

  Widget _buildSiteButton(String site) {
     final isSelected = _selectedSite == site;
     return Expanded(
        child: GestureDetector(
           onTap: () => setState(() => _selectedSite = site),
           child: Container(
              margin: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                 color: isSelected ? const Color(0xFF13354E).withValues(alpha: 0.1) : Colors.transparent,
                 borderRadius: BorderRadius.circular(12.r),
                 border: Border.all(color: isSelected ? const Color(0xFF13354E) : const Color(0xFFE2E8F0)),
              ),
              child: Center(child: Text(site, style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w800, color: isSelected ? const Color(0xFF13354E) : const Color(0xFF64748B)))),
           ),
        ),
     );
  }

  Widget _buildVitalsSummary() {
     return Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(16.r)),
        child: Column(
           children: [
              _buildVitalItem(Icons.favorite, Colors.red, "Heart Rate", "72", "BPM", "NORMAL"),
              const Divider(height: 24),
              _buildVitalItem(Icons.speed, Colors.blue, "Blood Pressure", "118/76", "mmHg", "NORMAL"),
              const Divider(height: 24),
              _buildVitalItem(Icons.air, Colors.cyan, "SpO2", "98", "%", "OPTIMAL"),
           ],
        ),
     );
  }

  Widget _buildVitalItem(IconData icon, Color color, String title, String value, String unit, String status) {
     return Row(
        children: [
           Container(padding: EdgeInsets.all(8.r), decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8.r)), child: Icon(icon, color: color, size: 18)),
           wGap16,
           Expanded(
              child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                    Text(title, style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w800, color: const Color(0xFF64748B))),
                    Row(
                       children: [
                          Text(value, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
                          wGap4,
                          Text(unit, style: TextStyle(fontSize: 12.sp, color: const Color(0xFF94A3B8))),
                       ],
                    ),
                 ],
              ),
           ),
           Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(color: const Color(0xFFD1FAE5), borderRadius: BorderRadius.circular(12.r)),
              child: Text(status, style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w800, color: const Color(0xFF059669))),
           ),
        ],
     );
  }

  Widget _buildSignaturePad() {
     return Container(
        width: double.infinity,
        height: 100.h,
        decoration: BoxDecoration(
           color: Colors.white,
           borderRadius: BorderRadius.circular(16.r),
           border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Stack(
           alignment: Alignment.center,
           children: [
              Text("M. Thompson, RN", style: TextStyle(fontSize: 32.sp, color: const Color(0xFFCBD5E1), fontStyle: FontStyle.italic)),
              const Positioned(bottom: 8, right: 8, child: Icon(Icons.refresh, size: 16, color: Color(0xFFCBD5E1))),
           ],
        ),
     );
  }

  Widget _buildBottomButton() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: const BoxDecoration(color: Colors.white),
      child: SafeArea(
        child: ElevatedButton.icon(
          onPressed: () => context.pushNamed(bottomNavBarPageRoute),
          icon: const Icon(Icons.check_circle_outline),
          label: const Text("Complete Treatment"),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF13354E),
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 60.h),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
          ),
        ),
      ),
    );
  }
}
