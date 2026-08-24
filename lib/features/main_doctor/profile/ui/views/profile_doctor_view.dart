import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/data/models/doctor_profile_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_state.dart';

class ProfileDoctorView extends StatefulWidget {
  const ProfileDoctorView({super.key});

  @override
  State<ProfileDoctorView> createState() => _ProfileDoctorViewState();
}

class _ProfileDoctorViewState extends State<ProfileDoctorView> {
  @override
  void initState() {
    super.initState();
    context.read<DoctorProfileCubit>().getDoctorProfile();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorProfileCubit, DoctorProfileState>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () => _buildProfileContent(
            context,
            _placeholderProfile,
            isSkeleton: true,
          ),
          success: (profile) => _buildProfileContent(context, profile),
          error: (message) => Scaffold(
            body: Center(child: Text(message)),
          ),
          orElse: () => _buildProfileContent(
            context,
            _placeholderProfile,
            isSkeleton: true,
          ),
        );
      },
    );
  }

  DoctorProfileData get _placeholderProfile => DoctorProfileData(
    name: 'Dr. Jane Doe',
    specialization: 'General Medicine',
    licenseNumber: 'LIC-000000',
    bio: 'A short professional biography will appear here once loaded.',
    yearsOfExperience: 5,
    totalVisits: 120,
    reviewsCount: 24,
    reviewsAvg: 4.8,
    earnings: 0,
    recentReviews: const [],
  );

  Widget _buildProfileContent(
    BuildContext context,
    DoctorProfileData profile, {
    bool isSkeleton = false,
  }) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
        //   onPressed: () => Navigator.pop(context),
        // ),
        title: Text(
          context.tr.profile,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.settings_outlined,
              color: context.customColors.textPrimary,
            ),
            onPressed: () => context.pushNamed(settingsPageRoute),
          ),
          wGap8,
        ],
      ),
      body: ResponsiveScaffoldBody(
        child: SingleChildScrollView(
          child: AppSkeletonizer(
            enabled: isSkeleton,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileCard(context, profile),
                hGap12,
                _buildStatsCards(profile),
                hGap12,
                _buildProviderToolsSection(context),
                hGap16,
                Padding(
                  padding: EdgeInsets.only(
                    left: 16.w,
                    right: 16.w,
                    bottom: 80.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle(context.tr.about_label),
                      hGap8,
                      Text(
                        profile.bio ?? context.tr.no_bio_available,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.customColors.textSecondary,
                          height: 1.5,
                        ),
                      ),
                      hGap16,
                      _buildSectionTitle(context.tr.specialization_label),
                      hGap8,
                      Wrap(
                        spacing: 8.w,
                        runSpacing: 8.h,
                        children: [
                          _buildSpecialtyTag(
                            profile.specialization ?? context.tr.no_data,
                          ),
                        ],
                      ),
                      hGap16,
                      if (profile.recentReviews != null &&
                          profile.recentReviews!.isNotEmpty) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildSectionTitle(context.tr.recent_reviews),
                          ],
                        ),
                        hGap12,
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: profile.recentReviews!.length,
                          separatorBuilder: (context, index) => hGap12,
                          itemBuilder: (context, index) {
                            return _buildReviewCard(
                              profile.recentReviews![index],
                            );
                          },
                        ),
                      ],
                      hGap24,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, DoctorProfileData profile) {
    return Container(
      width: double.infinity,
      color: context.customColors.surface,
      padding: EdgeInsets.only(bottom: 24.h),
      child: Column(
        children: [
          //hGap16,
          Stack(
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundColor: context.customColors.surfaceMuted,
                backgroundImage: profile.avatar != null
                    ? NetworkImage(profile.avatar!)
                    : null,
                child: profile.avatar == null
                    ? Icon(
                        Icons.person,
                        size: 24.r,
                        color: context.customColors.textMuted,
                      )
                    : null,
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  width: 8.r,
                  height: 8.r,
                  decoration: BoxDecoration(
                    color:
                        profile.availabilityStatus?.toLowerCase() == "available"
                        ? context.customColors.success
                        : context.customColors.warning,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          hGap16,
          Text(
            profile.name ?? context.tr.doctor,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          Text(
            profile.credentials ?? profile.licenseNumber ?? context.tr.doctor,
            style: TextStyle(
              fontSize: 9.sp,
              color: context.customColors.textSecondary,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
          hGap12,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 16),
              wGap4,
              Text(
                "${profile.reviewsAvg ?? 0.0}",
                style: TextStyle(
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              wGap4,
              Text(
                context.tr.reviews_count(profile.reviewsCount ?? 0),
                style: TextStyle(
                  fontSize: 9.sp,
                  color: context.customColors.textMuted,
                ),
              ),
            ],
          ),
          hGap10,
          ElevatedButton(
            onPressed: () async {
              // Router's onGenerateRoute always builds an untyped
              // MaterialPageRoute<dynamic> (see _buildRoute in
              // router_generator.dart) - pushNamed<bool> would make
              // Navigator try to cast that to Route<bool?> and crash, so
              // this stays untyped and compares the dynamic result instead.
              final result = await context.pushNamed(editProfilePageRoute);
              if (result == true && context.mounted) {
                context.read<DoctorProfileCubit>().getDoctorProfile();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: context.customColors.brandPrimary,
              foregroundColor: context.customColors.onBrandPrimary,
              minimumSize: Size(160.w, 40.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              elevation: 0,
            ),
            child: Text(
              context.tr.edit_profile,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 11.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards(DoctorProfileData profile) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: _buildStatBox(
              context.tr.exp_label,
              "${profile.yearsOfExperience ?? 0} ${context.tr.yrs_capital}",
            ),
          ),
          wGap8,
          Expanded(
            child: _buildStatBox(
              context.tr.visits_label,
              "${profile.totalVisits ?? 0}",
            ),
          ),
          wGap8,
          Expanded(
            child: _buildStatBox(
              context.tr.lang_label,
              (profile.languages != null && profile.languages!.isNotEmpty)
                  ? profile.languages!.join(', ')
                  : context.tr.no_data,
            ),
          ),
          wGap8,
          Expanded(
            child: _buildStatBox(
              context.tr.earnings_label,
              "${profile.earnings ?? 0}",
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, String value) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 4.w),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textMuted,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          hGap4,
          Text(
            value,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildProviderToolsSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.border),
        ),
        child: Column(
          children: [
            _buildToolRow(
              context,
              icon: Icons.account_balance_wallet_outlined,
              label: context.tr.earnings_title,
              onTap: () => context.pushNamed(earningsPageRoute),
            ),
            _divider(),
            _buildToolRow(
              context,
              icon: Icons.badge_outlined,
              label: context.tr.professional_credentials,
              onTap: () => context.pushNamed(credentialsPageRoute),
            ),
            _divider(),
            _buildToolRow(
              context,
              icon: Icons.workspace_premium_outlined,
              label: context.tr.provider_quality_score,
              onTap: () => context.pushNamed(qualityScorePageRoute),
            ),
            _divider(),
            _buildToolRow(
              context,
              icon: Icons.event_available_outlined,
              label: context.tr.availability_title,
              onTap: () => context.pushNamed(availabilityPageRoute),
              isLast: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() => Divider(
    height: 1,
    color: context.customColors.border,
    indent: 16.w,
    endIndent: 16.w,
  );

  Widget _buildToolRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Icon(icon, size: 20, color: context.customColors.textPrimary),
            wGap12,
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.textPrimary,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: context.customColors.textMuted),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w800,
        color: context.customColors.textPrimary,
      ),
    );
  }

  Widget _buildSpecialtyTag(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: context.customColors.surfaceMuted,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 9.sp,
          fontWeight: FontWeight.w700,
          color: context.customColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildReviewCard(RecentReview review) {
    final parsedDate = review.createdAt != null
        ? DateTime.tryParse(review.createdAt!)
        : null;
    final timeAgoStr = parsedDate != null
        ? parsedDate.stringFormat(DateFormatType.timeAgo)
        : '';

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18.r,
                backgroundColor: context.customColors.brandPrimary.withValues(
                  alpha: 0.1,
                ),
                child: Text(
                  (review.patientName != null && review.patientName!.isNotEmpty)
                      ? review.patientName![0].toUpperCase()
                      : 'P',
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),
              wGap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.patientName ?? context.tr.patient,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    if (timeAgoStr.isNotEmpty)
                      Text(
                        timeAgoStr,
                        style: TextStyle(
                          fontSize: 9.sp,
                          color: context.customColors.textMuted,
                        ),
                      ),
                  ],
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    Icons.star,
                    size: 14.r,
                    color: index < (review.rating ?? 0)
                        ? Colors.amber
                        : context.customColors.borderStrong,
                  ),
                ),
              ),
            ],
          ),
          if (review.comment != null && review.comment!.isNotEmpty) ...[
            hGap12,
            SizedBox(
              width: double.infinity,
              child: Text(
                '"${review.comment}"',
                style: TextStyle(
                  fontSize: 10.sp,
                  color: context.customColors.textSecondary,
                  fontStyle: FontStyle.italic,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
