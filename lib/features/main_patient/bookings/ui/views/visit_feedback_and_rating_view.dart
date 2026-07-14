import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/generated/assets.dart';

class VisitFeedbackAndRatingView extends StatefulWidget {

  const VisitFeedbackAndRatingView({
    super.key,
    this.doctorName = "Dr. Michael Chen",
    this.specialty = "Cardiologist Specialist",
    this.imageUrl = Assets.imagesPlaceholder,
  });
  final String doctorName;
  final String specialty;
  final String imageUrl;

  @override
  State<VisitFeedbackAndRatingView> createState() => _VisitFeedbackAndRatingViewState();
}

class _VisitFeedbackAndRatingViewState extends State<VisitFeedbackAndRatingView> {
  int _rating = 0;
  final List<String> _selectedFeedbackTags = [];
  final List<String> _feedbackOptions = [
    "Professional",
    "Punctual",
    "Clear Communication",
    "Knowledgeable",
    "Cleanliness",
    "Compassionate",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Container(
                    padding: EdgeInsets.all(4.r),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF1F5F9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.close, color: Color(0xFF64748B), size: 20),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              hGap20,
              _buildDoctorHeader(),
              hGap32,
              Text(
                "Thank you for your visit!",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                ),
              ),
              hGap12,
              Text(
                "How was your experience with Dr. ${widget.doctorName.split(' ').last} during today's home consultation?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF64748B),
                  height: 1.5,
                ),
              ),
              hGap32,
              _buildStarRating(),
              hGap40,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "WHAT WENT WELL?",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF94A3B8),
                    letterSpacing: 1,
                  ),
                ),
              ),
              hGap16,
              _buildFeedbackChips(),
              hGap32,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "ADDITIONAL COMMENTS",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF94A3B8),
                    letterSpacing: 1,
                  ),
                ),
              ),
              hGap12,
              _buildCommentsTextArea(),
              hGap32,
              _buildSubmitButton(),
              hGap16,
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Skip for now",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              ),
              hGap40,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDoctorHeader() {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 100.r,
              height: 100.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFF1F5F9), width: 4),
                image: DecorationImage(
                  image: AssetImage(widget.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              right: 8.r,
              bottom: 8.r,
              child: Container(
                width: 20.r,
                height: 20.r,
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
              ),
            ),
          ],
        ),
        hGap16,
        Text(
          widget.doctorName,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
        hGap4,
        Text(
          widget.specialty,
          style: TextStyle(
            fontSize: 14.sp,
            color: const Color(0xFF64748B),
          ),
        ),
        hGap16,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, size: 16, color: Color(0xFF13354E)),
              wGap8,
              Text(
                "VISIT COMPLETED",
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStarRating() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final starIndex = index + 1;
        return GestureDetector(
          onTap: () => setState(() => _rating = starIndex),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Icon(
              index < _rating ? Icons.star_rounded : Icons.star_rounded,
              size: 48.sp,
              color: index < _rating ? const Color(0xFF13354E) : const Color(0xFFE2E8F0),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildFeedbackChips() {
    return Wrap(
      spacing: 8.w,
      runSpacing: 12.h,
      children: _feedbackOptions.map((option) {
        final isSelected = _selectedFeedbackTags.contains(option);
        return InkWell(
          onTap: () {
            setState(() {
              if (isSelected) {
                _selectedFeedbackTags.remove(option);
              } else {
                _selectedFeedbackTags.add(option);
              }
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFF1F5F9) : Colors.white,
              border: Border.all(
                color: isSelected ? const Color(0xFF13354E) : const Color(0xFFE2E8F0),
                width: isSelected ? 1.5 : 1,
              ),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              option,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? const Color(0xFF13354E) : const Color(0xFF475569),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCommentsTextArea() {
    return TextFormField(
      maxLines: 4,
      decoration: InputDecoration(
        hintText: "Share more details about your experience (optional)...",
        hintStyle: TextStyle(color: const Color(0xFF94A3B8), fontSize: 13.sp),
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: Color(0xFFF1F5F9)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: Color(0xFFF1F5F9)),
        ),
        contentPadding: EdgeInsets.all(16.r),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF13354E),
          padding: EdgeInsets.symmetric(vertical: 18.h),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          elevation: 4,
          shadowColor: const Color(0xFF13354E).withValues(alpha: 0.3),
        ),
        child: Text(
          "Submit Feedback",
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white),
        ),
      ),
    );
  }
}
