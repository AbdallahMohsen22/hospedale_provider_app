import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/ui/views/visit_feedback_and_rating_view.dart';

class LiveTrackingView extends StatelessWidget {
  const LiveTrackingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: Stack(
        children: [
          // Simulated Map Background
          _buildMapBackground(),
          
          _buildTrackingHeader(context),
          
          _buildProviderOverlay(context),
        ],
      ),
    );
  }

  Widget _buildMapBackground() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: const Color(0xFFE2E8F0),
      child: Stack(
        children: [
          const Center(child: Icon(Icons.map_outlined, size: 100, color: Color(0xFF94A3B8))),
          // Markers placeholder
          Positioned(
            left: 100.w,
            top: 300.h,
            child: const Icon(Icons.home, color: Color(0xFF13354E), size: 40),
          ),
          Positioned(
            right: 80.w,
            top: 450.h,
            child: const Icon(Icons.medical_services, color: Color(0xFF2DD4BF), size: 40),
          ),
          // Path placeholder (dashed line)
          CustomPaint(
            size: const Size(double.infinity, double.infinity),
            painter: _DashedLinePainter(),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingHeader(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Container(
          padding: EdgeInsets.all(20.r),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8.r,
                        height: 8.r,
                        decoration: const BoxDecoration(
                          color: Color(0xFF13354E),
                          shape: BoxShape.circle,
                        ),
                      ),
                      wGap12,
                      Text(
                        "Dr. Sarah Jenkins is on the way",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF13354E),
                        ),
                      ),
                    ],
                  ),
                  // Text(
                  //   "Updated: Just now",
                  //   style: TextStyle(fontSize: 12.sp, color: const Color(0xFF94A3B8)),
                  // ),
                ],
              ),
              hGap20,
              _buildProgressBar(),
              hGap12,
              _buildProgressLabels(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return SizedBox(
      height: 20.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: 4.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: 0.6,
            child: Container(
              height: 4.h,
              decoration: BoxDecoration(
                color: const Color(0xFF13354E),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) {
              final isCompleted = index <= 2;
              final isActive = index == 2;
              return Container(
                width: 20.r,
                height: 20.r,
                alignment: Alignment.center,
                child: Container(
                  width: isActive ? 16.r : 12.r,
                  height: isActive ? 16.r : 12.r,
                  decoration: BoxDecoration(
                    color: isCompleted ? const Color(0xFF13354E) : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isCompleted ? const Color(0xFF13354E) : const Color(0xFFE2E8F0),
                      width: 2,
                    ),
                    boxShadow: [
                      if (isActive)
                        BoxShadow(
                          color: const Color(0xFF13354E).withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressLabels() {
    final labels = ["Requested", "Assigned", "On the way", "Arrived", "Treatment"];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: labels.map((label) {
        final isActive = label == "On the way";
        return Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            fontWeight: isActive ? FontWeight.w900 : FontWeight.w600,
            color: isActive ? const Color(0xFF13354E) : const Color(0xFF94A3B8),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildProviderOverlay(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.all(24.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 18, color: Color(0xFF64748B)),
                    wGap8,
                    Text(
                      "ESTIMATED ARRIVAL",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF64748B),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                Text(
                  "8:52 AM",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF13354E),
                  ),
                ),
              ],
            ),
            hGap24,
            Row(
               children: [
                 _buildProfileImage(context),
                 wGap16,
                 Expanded(
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Text(
                         "Dr. Sarah Jenkins",
                         style: TextStyle(
                           fontSize: 18.sp,
                           fontWeight: FontWeight.w800,
                           color: const Color(0xFF13354E),
                         ),
                       ),
                       Text(
                         "Cardiology Specialist \u2022 Verified",
                         style: TextStyle(fontSize: 13.sp, color: const Color(0xFF64748B)),
                       ),
                       hGap4,
                       Row(
                         children: [
                           const Icon(Icons.star, size: 14, color: Color(0xFFF59E0B)),
                           wGap4,
                           Text(
                             "4.9",
                             style: TextStyle(
                               fontSize: 12.sp,
                               fontWeight: FontWeight.w800,
                               color: const Color(0xFF1E293B),
                             ),
                           ),
                           Text(
                             " (1.2k visits)",
                             style: TextStyle(fontSize: 12.sp, color: const Color(0xFF94A3B8)),
                           ),
                         ],
                       ),
                     ],
                   ),
                 ),
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.end,
                   children: [
                     Text(
                       "DISTANCE",
                       style: TextStyle(
                         fontSize: 10.sp,
                         fontWeight: FontWeight.w800,
                         color: const Color(0xFF94A3B8),
                       ),
                     ),
                     Text(
                       "1.2 miles",
                       style: TextStyle(
                         fontSize: 16.sp,
                         fontWeight: FontWeight.w900,
                         color: const Color(0xFF13354E),
                       ),
                     ),
                   ],
                 ),
               ],
            ),
            hGap32,
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.call, size: 20, color: Colors.white),
                    label: Text(
                      "Call Doctor",
                      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF13354E),
                      padding: EdgeInsets.symmetric(vertical: 18.h),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                    ),
                  ),
                ),
                wGap16,
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, chatPageRoute),
                    icon: const Icon(Icons.message, size: 20, color: Color(0xFF13354E)),
                    label: Text(
                      "Message",
                      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: const Color(0xFF13354E)),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF1F5F9),
                      elevation: 0,
                      padding: EdgeInsets.symmetric(vertical: 18.h),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                    ),
                  ),
                ),
              ],
            ),
            hGap24,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildActionLabel(Icons.cancel_outlined, "Cancel Visit"),
                _buildActionLabel(Icons.verified_user_outlined, "SafeRide Encrypted"),
              ],
            ),
            hGap20,
          ],
        ),
      ),
    );
  }

  Widget _buildProfileImage(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const VisitFeedbackAndRatingView()),
      ),
      child: Container(
        width: 64.r,
        height: 64.r,
        decoration: BoxDecoration(
          color: const Color(0xFF2DD4BF).withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: const Center(child: Icon(Icons.person, color: Color(0xFF13354E), size: 30)),
      ),
    );
  }

  Widget _buildActionLabel(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF94A3B8)),
        wGap8,
        Text(
          label,
          style: TextStyle(fontSize: 12.sp, color: const Color(0xFF94A3B8), fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF13354E).withValues(alpha: 0.3)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // final dashWidth = 8.0;
    // final dashSpace = 6.0;

    // Simulated path from home to doctor
    // Note: in a real app, this would use map coordinates conversion
    canvas.drawLine(Offset(120.w, 320.h), Offset(size.width - 100.w, 470.h), paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
