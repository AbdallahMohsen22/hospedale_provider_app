import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class VisitsView extends StatelessWidget {
  const VisitsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: context.customColors.surfaceMuted,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_back,
              color: context.customColors.textPrimary,
              size: 20,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.visits_label,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: context.customColors.textPrimary),
            onPressed: () {},
          ),
          wGap8,
        ],
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            ColoredBox(
              color: context.customColors.surface,
              child: TabBar(
                indicatorColor: context.customColors.brandPrimary,
                indicatorWeight: 3,
                labelColor: context.customColors.brandPrimary,
                unselectedLabelColor: context.customColors.textMuted,
                labelStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                ),
                tabs: [
                  Tab(text: context.tr.upcoming_label),
                  Tab(text: context.tr.history_label),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildUpcomingList(context),
                  Center(child: Text(context.tr.history_coming_soon)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingList(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Today, Oct 24",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          hGap20,
          _buildVisitCard(
            context,
            type: "In-Clinic",
            name: "Sarah Jenkins",
            specialty: "General Consultation",
            time: "10:30 AM",
            duration: "45 mins",
            location: "Northshore Medical Plaza, Room 402",
            image: "assets/images/map_placeholder.png", // Assuming a map asset
            isActionable: true,
          ),
          hGap20,
          _buildVisitCard(
            context,
            type: "Home Visit",
            name: "Michael Henderson",
            specialty: "Post-Op Wound Check",
            time: "01:45 PM",
            duration: "30 mins",
            location: "242 W Fullerton Pkwy, Apt 4B",
            image: "assets/images/map_placeholder.png",
            isActionable: false,
          ),
        ],
      ),
    );
  }

  Widget _buildVisitCard(
    BuildContext context, {
    required String type,
    required String name,
    required String specialty,
    required String time,
    required String duration,
    required String location,
    required String image,
    required bool isActionable,
  }) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: context.customColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  type,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textSecondary,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  Text(
                    duration,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
          hGap12,
          Text(
            name,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          Text(
            specialty,
            style: TextStyle(
              fontSize: 14.sp,
              color: context.customColors.textSecondary,
            ),
          ),
          hGap20,
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.asset(
                  "assets/images/patient_id.png", // Using existing asset for map-like look
                  width: 80.w,
                  height: 60.h,
                  fit: BoxFit.cover,
                ),
              ),
              wGap16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr.location_label_caps,
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textMuted,
                        letterSpacing: 0.5,
                      ),
                    ),
                    hGap4,
                    Text(
                      location,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: context.customColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    hGap8,
                    Row(
                      children: [
                        Icon(
                          Icons.explore_outlined,
                          size: 16,
                          color: context.customColors.textPrimary,
                        ),
                        wGap8,
                        Text(
                          type == "In-Clinic"
                              ? context.tr.directions_action
                              : context.tr.navigate_action,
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
              ),
            ],
          ),
          if (isActionable) ...[
            hGap20,
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/visitCompletion'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.customColors.brandPrimary,
                      foregroundColor: context.customColors.onBrandPrimary,
                      minimumSize: Size(double.infinity, 56.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      context.tr.start_visit,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
                wGap12,
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: context.customColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.more_horiz,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
