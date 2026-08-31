import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_state.dart';
import 'package:hospedale_provider_app/core/shared/models/user_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/account/data/models/nurse_profile_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/account/logic/nurse_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/account/logic/nurse_profile_state.dart';
import 'package:url_launcher/url_launcher.dart';

/// The nurse's "Account" tab - backed by the real GET /nurse/profile,
/// GET /nurse/shift/status + clock-in/out, and GET/POST /nurse/availability
/// endpoints. The doctor profile's Credentials and Earnings sections are
/// dropped entirely rather than faked - the Postman collection has no
/// nurse-facing endpoint for either.
class NurseProfileView extends StatefulWidget {
  const NurseProfileView({super.key});

  @override
  State<NurseProfileView> createState() => _NurseProfileViewState();
}

class _NurseProfileViewState extends State<NurseProfileView> {
  @override
  void initState() {
    super.initState();
    context.read<NurseProfileCubit>().getProfile();
    context.read<NurseProfileCubit>().getShiftStatus();
    context.read<NurseProfileCubit>().getAvailability();
  }

  Future<void> _call(String? phone) async {
    if (phone == null || phone.isEmpty) return;
    final url = Uri(scheme: 'tel', path: phone);
    if (!await launchUrl(url)) {
      if (mounted) {
        AppHelper.showToast(context.tr.could_not_launch_maps, isError: true);
      }
    }
  }

  Future<void> _toggleShift(bool isClockedIn) async {
    final cubit = context.read<NurseProfileCubit>();
    double? lat;
    double? lng;
    try {
      final location = await di<LocationService>().getLocation();
      lat = location.latitude;
      lng = location.longitude;
    } catch (_) {
      // Clock in/out still proceeds without a location fix.
    }
    final body = <String, dynamic>{
      if (lat != null) 'latitude': lat,
      if (lng != null) 'longitude': lng,
    };
    if (isClockedIn) {
      cubit.clockOut(body);
    } else {
      cubit.clockIn(body);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NurseProfileCubit, NurseProfileState>(
      listener: (context, state) {
        state.maybeWhen(
          profileError: (m) => AppHelper.showToast(m, isError: true),
          shiftError: (m) => AppHelper.showToast(m, isError: true),
          availabilityError: (m) => AppHelper.showToast(m, isError: true),
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: context.customColors.scaffoldBackground,
        body: SafeArea(
          child: BlocBuilder<NurseProfileCubit, NurseProfileState>(
            buildWhen: (previous, current) => current.maybeMap(
              profileLoading: (_) => true,
              profileSuccess: (_) => true,
              profileError: (_) => true,
              orElse: () => false,
            ),
            builder: (context, profileState) {
              final isLoading = profileState.maybeWhen(
                profileSuccess: (_) => false,
                orElse: () => true,
              );
              final profile = profileState.maybeWhen(
                profileSuccess: (profile) => profile,
                orElse: () => null,
              );
              return AppSkeletonizer(
                enabled: isLoading,
                child: ResponsiveScaffoldBody(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16.w),
                    child: BlocBuilder<UserCubit, UserState>(
                      builder: (context, userState) {
                        final user = userState.maybeWhen(
                          loaded: (user) => user,
                          orElse: () => null,
                        );
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildHeaderCard(context, profile, user),
                            hGap16,
                            Row(
                              children: [
                                Expanded(
                                  child: _buildStatTile(
                                    icon: Icons.star_rounded,
                                    value: _formatRating(profile?.reviewsAvg),
                                    label: context.tr.patient_rating_label,
                                  ),
                                ),
                                wGap12,
                                Expanded(
                                  child: _buildStatTile(
                                    icon: Icons.timer_outlined,
                                    value: context.tr.stat_not_available,
                                    label: context.tr.on_time_rate_label,
                                  ),
                                ),
                              ],
                            ),
                            hGap12,
                            _buildCompletedVisitsBanner(
                              context,
                              profile?.totalVisits,
                            ),
                            hGap16,
                            _buildShiftCard(context),
                            hGap16,
                            if ((profile?.specialty ?? '').isNotEmpty)
                              _buildProfessionalInfo(context, profile!),
                            if ((profile?.specialty ?? '').isNotEmpty) hGap16,
                            _buildEmergencyContact(context, profile),
                            hGap16,
                            _buildAvailabilityCard(context),
                            hGap16,
                            _buildSettingsRow(
                              Icons.notifications_none,
                              context.tr.notification_preferences_label,
                            ),
                            _buildSettingsRow(
                              Icons.fingerprint,
                              context.tr.security_biometrics_label,
                            ),
                            _buildSettingsRow(
                              Icons.help_outline,
                              context.tr.help_support_label,
                              isLast: true,
                            ),
                            hGap100,
                          ],
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  String _formatRating(dynamic reviewsAvg) {
    if (reviewsAvg == null) return "0.0";
    final value = reviewsAvg is num
        ? reviewsAvg.toDouble()
        : double.tryParse(reviewsAvg.toString());
    if (value == null) return "0.0";
    return '${value.toStringAsFixed(1)}/5';
  }

  Widget _buildHeaderCard(
    BuildContext context,
    NurseProfileData? profile,
    UserModel? user,
  ) {
    // Prefer the live UserCubit avatar/name over the cached /nurse/profile
    // response - UserCubit is the one source the Edit Profile screen syncs
    // immediately on save, so this shows an edit right away instead of only
    // after this tab's own profile refetch completes.
    final avatar = (user?.avatar != null && user!.avatar!.isNotEmpty)
        ? user.avatar
        : profile?.avatar;
    final name = (user?.name != null && user!.name.isNotEmpty)
        ? user.name
        : profile?.name;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border(
          left: BorderSide(
            color: context.customColors.brandPrimary,
            width: 4.w,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 36.r,
            backgroundColor: context.customColors.borderStrong,
            backgroundImage: (avatar != null && avatar.isNotEmpty)
                ? NetworkImage(avatar)
                : null,
            child: (avatar == null || avatar.isEmpty)
                ? Icon(
                    Icons.person,
                    size: 32.sp,
                    color: context.customColors.textSecondary,
                  )
                : null,
          ),
          hGap12,
          Text(
            name ?? context.tr.nurse,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          if ((profile?.specialty ?? '').isNotEmpty) ...[
            hGap8,
            Text(
              profile!.specialty!,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.customColors.textSecondary,
              ),
            ),
          ],
          if (user?.idNumber != null)
            Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: Text(
                "${context.tr.id_prefix}: ${user!.idNumber}",
                style: TextStyle(
                  fontSize: 11.sp,
                  color: context.customColors.textMuted,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatTile({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, color: context.customColors.warning, size: 18.sp),
          hGap6,
          Text(
            value,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w700,
              color: context.customColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedVisitsBanner(BuildContext context, int? totalVisits) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: context.customColors.brandPrimary,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                totalVisits?.toString() ?? context.tr.stat_not_available,
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.onBrandPrimary,
                ),
              ),
              Text(
                context.tr.completed_visits_label.toUpperCase(),
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.onBrandPrimary.withValues(
                    alpha: 0.7,
                  ),
                ),
              ),
            ],
          ),
          Icon(
            Icons.check_circle_outline,
            color: context.customColors.onBrandPrimary.withValues(alpha: 0.6),
            size: 22.sp,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required IconData icon,
    required String title,
    required Widget child,
    Widget? trailing,
  }) {
    return Container(
      width: double.infinity,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    icon,
                    size: 16.sp,
                    color: context.customColors.textPrimary,
                  ),
                  wGap8,
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                ],
              ),
              if (trailing != null) trailing,
            ],
          ),
          hGap12,
          Divider(height: 1, color: context.customColors.border),
          hGap12,
          child,
        ],
      ),
    );
  }

  Widget _buildShiftCard(BuildContext context) {
    return BlocBuilder<NurseProfileCubit, NurseProfileState>(
      buildWhen: (previous, current) => current.maybeMap(
        shiftLoading: (_) => true,
        shiftSuccess: (_) => true,
        shiftError: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final shift = state.maybeWhen(
          shiftSuccess: (shift) => shift,
          orElse: () => null,
        );
        final isClockedIn = shift?.isClockedIn ?? false;
        return _buildSectionCard(
          icon: Icons.access_time_rounded,
          title: context.tr.shift_label,
          child: Row(
            children: [
              Icon(
                isClockedIn ? Icons.check_circle : Icons.circle_outlined,
                size: 16.sp,
                color: isClockedIn
                    ? context.customColors.success
                    : context.customColors.textMuted,
              ),
              wGap8,
              Expanded(
                child: Text(
                  isClockedIn
                      ? context.tr.clocked_in_label
                      : context.tr.clocked_out_label,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),
              OutlinedButton(
                onPressed: () => _toggleShift(isClockedIn),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 8.h,
                  ),
                  side: BorderSide(color: context.customColors.borderStrong),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: Text(
                  isClockedIn
                      ? context.tr.clock_out_label
                      : context.tr.clock_in_label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfessionalInfo(
    BuildContext context,
    NurseProfileData profile,
  ) {
    return _buildSectionCard(
      icon: Icons.work_outline_rounded,
      title: context.tr.professional_info_label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.specialties_label.toUpperCase(),
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              color: context.customColors.textMuted,
            ),
          ),
          hGap8,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [_buildChip(profile.specialty!)],
          ),
          if (profile.yearsOfExperience != null) ...[
            hGap12,
            Text(
              context.tr.experience_label.toUpperCase(),
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textMuted,
              ),
            ),
            hGap6,
            Text(
              context.tr.years_in_practice(profile.yearsOfExperience!),
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildChip(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: context.customColors.surfaceMuted,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          color: context.customColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildEmergencyContact(
    BuildContext context,
    NurseProfileData? profile,
  ) {
    final hasContact =
        (profile?.emergencyContactName ?? '').isNotEmpty ||
        (profile?.emergencyContactPhone ?? '').isNotEmpty;
    return _buildSectionCard(
      icon: Icons.contact_emergency_outlined,
      title: context.tr.emergency_contact_label,
      child: hasContact
          ? Row(
              children: [
                Expanded(
                  child: Text(
                    "${profile?.emergencyContactName ?? ''}\n${profile?.emergencyContactPhone ?? ''}",
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                ),
                if ((profile?.emergencyContactPhone ?? '').isNotEmpty)
                  IconButton(
                    icon: Icon(
                      Icons.call_outlined,
                      color: context.customColors.brandPrimary,
                    ),
                    onPressed: () => _call(profile?.emergencyContactPhone),
                  ),
              ],
            )
          : Text(
              context.tr.no_emergency_contact,
              style: TextStyle(
                fontSize: 13.sp,
                color: context.customColors.textMuted,
              ),
            ),
    );
  }

  Widget _buildAvailabilityCard(BuildContext context) {
    return BlocBuilder<NurseProfileCubit, NurseProfileState>(
      buildWhen: (previous, current) => current.maybeMap(
        availabilityLoading: (_) => true,
        availabilitySuccess: (_) => true,
        availabilityError: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final availability = state.maybeWhen(
          availabilitySuccess: (a) => a,
          orElse: () => null,
        );
        final isAvailable = availability?.isAvailable ?? false;
        final onCall = availability?.onCallStatus ?? false;
        return _buildSectionCard(
          icon: Icons.event_available_outlined,
          title: context.tr.availability_status_label,
          child: Column(
            children: [
              _buildToggleRow(
                context.tr.available_label,
                isAvailable,
                (value) => context.read<NurseProfileCubit>().updateAvailability(
                  {'is_available': value, 'on_call_status': onCall},
                ),
              ),
              hGap8,
              _buildToggleRow(
                context.tr.on_call_label,
                onCall,
                (value) => context.read<NurseProfileCubit>().updateAvailability(
                  {'is_available': isAvailable, 'on_call_status': value},
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildToggleRow(
    String label,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: context.customColors.textPrimary,
            ),
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: context.customColors.brandPrimary,
        ),
      ],
    );
  }

  Widget _buildSettingsRow(IconData icon, String label, {bool isLast = false}) {
    return InkWell(
      onTap: () async {
        // Settings houses "Personal Info" (name/avatar edit), which is
        // reached only through here for nurses - always refresh our own
        // cached profile on return so an edit shows up immediately instead
        // of only after leaving and re-entering this tab.
        await context.pushNamed(settingsPageRoute);
        if (mounted) context.read<NurseProfileCubit>().getProfile();
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          border: isLast
              ? null
              : Border(
                  bottom: BorderSide(color: context.customColors.border),
                ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18.sp, color: context.customColors.textSecondary),
            wGap12,
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: context.customColors.textPrimary,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 18.sp,
              color: context.customColors.borderStrong,
            ),
          ],
        ),
      ),
    );
  }
}
