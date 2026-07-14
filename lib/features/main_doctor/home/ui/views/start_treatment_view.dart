import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class StartTreatmentView extends StatefulWidget {
  const StartTreatmentView({super.key});

  @override
  State<StartTreatmentView> createState() => _StartTreatmentViewState();
}

class _StartTreatmentViewState extends State<StartTreatmentView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: EdgeInsets.all(8.r),
            decoration: const BoxDecoration(
              color: Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back_ios_new, size: 16, color: Color(0xFF13354E)),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Visit Execution",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF13354E),
              ),
            ),
            Text(
              "ID: #4492-BX",
              style: TextStyle(
                fontSize: 12.sp,
                color: const Color(0xFF94A3B8),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 20.w, top: 8.h, bottom: 8.h),
            padding: EdgeInsets.all(8.r),
            decoration: const BoxDecoration(
              color: Color(0xFFFEF2F2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.emergency, color: Color(0xFFEF4444), size: 20),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            hGap16,
            _buildStepper(),
            hGap24,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                   _buildPatientCard(),
                   hGap24,
                   _buildTreatmentDurationCard(),
                   hGap24,
                   _buildVitalInstructions(),
                   hGap24,
                   _buildReportItem(),
                   hGap24,
                   _buildLocationVerified(),
                   hGap32,
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomButton(),
    );
  }

  Widget _buildStepper() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40.w),
      child: Row(
        children: [
          _buildStep(label: "ARRIVED", isActive: true, isCompleted: true),
          _buildStepDivider(isActive: true),
          _buildStep(label: "TREATMENT", isActive: false, isCompleted: false),
          _buildStepDivider(isActive: false),
          _buildStep(label: "FINISH", isActive: false, isCompleted: false),
        ],
      ),
    );
  }

  Widget _buildStep({required String label, required bool isActive, required bool isCompleted}) {
    return Column(
      children: [
        Container(
          width: 12.r,
          height: 12.r,
          decoration: BoxDecoration(
            color: isCompleted ? const Color(0xFF13354E) : (isActive ? const Color(0xFF13354E) : const Color(0xFFE2E8F0)),
            shape: BoxShape.circle,
          ),
        ),
        hGap8,
        Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            fontWeight: FontWeight.w800,
            color: isCompleted || isActive ? const Color(0xFF13354E) : const Color(0xFF94A3B8),
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildStepDivider({required bool isActive}) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(bottom: 20.h),
        height: 1.h,
        color: isActive ? const Color(0xFF13354E) : const Color(0xFFE2E8F0),
      ),
    );
  }

  Widget _buildPatientCard() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 35.r,
                backgroundColor: const Color(0xFFE2E8F0),
                child: ClipOval(
                   child: Image.asset(
                     "assets/images/dr_sarah_mitchell.png",
                     fit: BoxFit.cover,
                     width: 70.r,
                     height: 70.r,
                   ),
                ),
              ),
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  width: 14.r,
                  height: 14.r,
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          wGap16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Sarah Johnson",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF13354E),
                  ),
                ),
                Text(
                  "72 years • Female",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF64748B),
                  ),
                ),
                 hGap8,
                 Row(
                   children: [
                     const Icon(Icons.phone, size: 14, color: Color(0xFF13354E)),
                     wGap4,
                     Text(
                       "CALL",
                       style: TextStyle(
                         fontSize: 12.sp,
                         fontWeight: FontWeight.w800,
                         color: const Color(0xFF13354E),
                       ),
                     ),
                     wGap16,
                     const Icon(Icons.chat_bubble, size: 14, color: Color(0xFF13354E)),
                     wGap4,
                     Text(
                       "MESSAGE",
                       style: TextStyle(
                         fontSize: 12.sp,
                         fontWeight: FontWeight.w800,
                         color: const Color(0xFF13354E),
                       ),
                     ),
                   ],
                 ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTreatmentDurationCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        children: [
          Text(
            "TREATMENT DURATION",
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF64748B),
              letterSpacing: 1,
            ),
          ),
          hGap8,
          Text(
            "24:12",
            style: TextStyle(
              fontSize: 48.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF13354E),
            ),
          ),
          hGap8,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                 width: 8.r,
                 height: 8.r,
                 decoration: const BoxDecoration(
                   color: Color(0xFF10B981),
                   shape: BoxShape.circle,
                 ),
              ),
              wGap8,
              Text(
                "Visit in progress",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVitalInstructions() {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFFEF3C7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.error_outline, color: Color(0xFFD97706), size: 24),
              wGap12,
              Expanded(
                child: Text(
                  "Patient has severe Penicillin allergy. Monitor vitals every 15 minutes during IV infusion.",
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF92400E),
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
          hGap16,
          Padding(
            padding: EdgeInsets.only(left: 36.w),
            child: Column(
              children: [
                _buildBulletPoint("BP Target: 130/80"),
                hGap4,
                _buildBulletPoint("O2 Sat: Above 94%"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Row(
      children: [
        Container(
          width: 5.r,
          height: 5.r,
          decoration: const BoxDecoration(
            color: Color(0xFFD97706),
            shape: BoxShape.circle,
          ),
        ),
        wGap8,
        Text(
          text,
          style: TextStyle(
            fontSize: 14.sp,
            color: const Color(0xFFB45309),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildReportItem() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: const Icon(Icons.assignment_outlined, color: Color(0xFF13354E)),
          ),
          wGap16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "IV/Treatment Report",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF13354E),
                  ),
                ),
                Text(
                  "Log medications & dosage",
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Color(0xFFE2E8F0)),
        ],
      ),
    );
  }

  Widget _buildLocationVerified() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Color(0xFF94A3B8), size: 20),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Location Verified",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF13354E),
                  ),
                ),
                Text(
                  "Arrived at 12:45 PM via GPS confirmation.",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      child: SafeArea(
        child: ElevatedButton(
          onPressed: () => context.pushNamed(vitalSignsEntryPageRoute),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF13354E),
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 60.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            elevation: 8,
            shadowColor: const Color(0xFF13354E).withValues(alpha: 0.3),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.play_arrow, size: 20),
              wGap8,
              Text(
                "START TREATMENT",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
