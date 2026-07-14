import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Edit Profile",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPhotoSection(),
            hGap32,
            _buildInputField("Full Name", "Sarah Smith"),
            hGap24,
            _buildInputField("Medical Credentials", "MD, PhD"),
            hGap24,
            _buildInputField("Bio / About", "Board-certified physician with over 10 years of experience in internal medicine and family care.", maxLines: 4),
            hGap24,
            _buildInputField("Languages Spoken", "English, Spanish, French"),
            hGap24,
            _buildSpecializationsSection(),
            hGap24,
            _buildAcceptingPatientsSwitch(),
            hGap40,
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.save_alt_outlined),
              label: const Text("Save Changes"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF13354E),
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 60.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
              ),
            ),
            hGap40,
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoSection() {
    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 60.r,
                backgroundColor: const Color(0xFFF1F5F9),
                child: ClipOval(
                   child: Image.asset(
                     "assets/images/dr_sarah_mitchell.png",
                     fit: BoxFit.cover,
                     width: 120.r,
                     height: 120.r,
                     errorBuilder: (context, error, stackTrace) => Icon(Icons.person, size: 60.r, color: const Color(0xFF94A3B8)),
                   ),
                ),
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: const BoxDecoration(color: Color(0xFF13354E), shape: BoxShape.circle),
                  child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
          hGap12,
          Text(
            "Dr. Sarah Smith",
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E)),
          ),
          Text(
            "Medical Practitioner",
            style: TextStyle(fontSize: 14.sp, color: const Color(0xFF64748B), fontWeight: FontWeight.w600),
          ),
          hGap16,
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
               backgroundColor: const Color(0xFFF1F5F9),
               padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
            ),
            child: Text("Change Photo", style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, String value, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E)),
        ),
        hGap8,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: maxLines > 1 ? 12.h : 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: TextField(
            maxLines: maxLines,
            controller: TextEditingController(text: value),
            decoration: const InputDecoration(border: InputBorder.none),
            style: TextStyle(fontSize: 15.sp, color: const Color(0xFF1E293B)),
          ),
        ),
      ],
    );
  }

  Widget _buildSpecializationsSection() {
     return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text("Specializations", style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
                 Text("+ ADD", style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
              ],
           ),
           hGap12,
           Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                 _buildDeletableTag("Elder Care"),
                 _buildDeletableTag("Pediatrics"),
                 _buildDeletableTag("Internal Medicine"),
              ],
           ),
        ],
     );
  }

  Widget _buildDeletableTag(String text) {
     return Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
           color: const Color(0xFFECF2F6),
           borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
           mainAxisSize: MainAxisSize.min,
           children: [
              Text(text, style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
              wGap8,
              const Icon(Icons.close, size: 14, color: Color(0xFF13354E)),
           ],
        ),
     );
  }

  Widget _buildAcceptingPatientsSwitch() {
     return Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
           color: const Color(0xFFF8FAFC),
           borderRadius: BorderRadius.circular(16.r),
           border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Row(
           children: [
              Expanded(
                child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                      Text("Accepting New Patients", style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800, color: const Color(0xFF13354E))),
                      hGap4,
                      Text("Show your profile in discovery results", style: TextStyle(fontSize: 12.sp, color: const Color(0xFF94A3B8))),
                   ],
                ),
              ),
              Switch(value: true, onChanged: (v){}, activeThumbColor: const Color(0xFF13354E)),
           ],
        ),
     );
  }
}
