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

/// The nurse's "Account" tab - backed by the real GET /nurse/profile
/// (which also returns credentials, earnings, and working-hours snapshots),
/// GET /nurse/shift/status + clock-in/out, and GET/POST /nurse/availability
/// endpoints.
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
    context.read<NurseProfileCubit>().getCredentials();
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
          emergencyStandbyError: (m) => AppHelper.showToast(m, isError: true),
          credentialActionSuccess: AppHelper.showToast,
          credentialActionError: (m) => AppHelper.showToast(m, isError: true),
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
                                    value:
                                        profile?.ratings?.ratingFormatted ??
                                        context.tr.stat_not_available,
                                    label: context.tr.patient_rating_label,
                                  ),
                                ),
                                wGap12,
                                Expanded(
                                  child: _buildStatTile(
                                    icon: Icons.timer_outlined,
                                    value:
                                        profile?.ratings?.onTimeFormatted ??
                                        context.tr.stat_not_available,
                                    label: context.tr.on_time_rate_label,
                                  ),
                                ),
                              ],
                            ),
                            hGap12,
                            _buildCompletedVisitsBanner(context, profile),
                            hGap16,
                            _buildShiftCard(context, profile),
                            hGap16,
                            if (profile?.professionalInfo != null)
                              _buildProfessionalInfo(
                                context,
                                profile!.professionalInfo!,
                              ),
                            if (profile?.professionalInfo != null) hGap16,
                            _buildEmergencyContact(context, profile),
                            hGap16,
                            _buildCredentialsCard(context, profile),
                            hGap16,
                            if (profile?.earnings != null) ...[
                              _buildEarningsCard(context, profile!.earnings!),
                              hGap16,
                            ],
                            if (profile?.availability != null) ...[
                              _buildWorkingHoursCard(
                                context,
                                profile!.availability!,
                              ),
                              hGap16,
                            ],
                            _buildAvailabilityCard(context),
                            hGap16,
                            _buildSettingsRow(
                              Icons.settings,
                              context.tr.settings,
                            ),
                            /*_buildSettingsRow(
                              Icons.fingerprint,
                              context.tr.security_biometrics_label,
                            ),
                            _buildSettingsRow(
                              Icons.help_outline,
                              context.tr.help_support_label,
                              isLast: true,
                            ),*/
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
          if ((profile?.title ?? '').isNotEmpty) ...[
            hGap4,
            Text(
              profile!.title!,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: context.customColors.textSecondary,
              ),
            ),
          ],
          if ((profile?.district ?? '').isNotEmpty) ...[
            hGap4,
            Text(
              profile!.district!,
              style: TextStyle(
                fontSize: 11.sp,
                color: context.customColors.textMuted,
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

  Widget _buildCompletedVisitsBanner(
    BuildContext context,
    NurseProfileData? profile,
  ) {
    final value =
        profile?.completedVisitsFormatted ??
        profile?.completedVisitsTotal?.toString() ??
        context.tr.stat_not_available;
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
                value,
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

  Widget _buildShiftCard(BuildContext context, NurseProfileData? profile) {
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
        // The dedicated shift-status endpoint is the live source once it has
        // loaded; fall back to the profile response's snapshot until then.
        final isClockedIn =
            shift?.isClockedIn ?? profile?.activeShift?.isClockedIn ?? false;
        final durationMinutes = profile?.activeShift?.shiftDurationMinutes;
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isClockedIn
                          ? context.tr.clocked_in_label
                          : context.tr.clocked_out_label,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    if (isClockedIn && durationMinutes != null)
                      Text(
                        "${durationMinutes ~/ 60}h ${durationMinutes % 60}m",
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.customColors.textMuted,
                        ),
                      ),
                  ],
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
    NurseProfessionalInfo info,
  ) {
    final specialties = (info.specialties ?? const <String>[]).isNotEmpty
        ? info.specialties!
        : (info.specialty != null ? [info.specialty!] : const <String>[]);
    return _buildSectionCard(
      icon: Icons.work_outline_rounded,
      title: context.tr.professional_info_label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (specialties.isNotEmpty) ...[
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
              children: specialties.map(_buildChip).toList(),
            ),
          ],
          if ((info.experience ?? '').isNotEmpty ||
              info.yearsOfExperience != null) ...[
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
              info.experience ??
                  context.tr.years_in_practice(info.yearsOfExperience!),
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
          if ((info.keySkills ?? []).isNotEmpty) ...[
            hGap12,
            Text(
              context.tr.key_skills_label.toUpperCase(),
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
              children: info.keySkills!.map(_buildChip).toList(),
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
    final contact = profile?.emergencyContact;
    final hasContact =
        (contact?.name ?? '').isNotEmpty || (contact?.phone ?? '').isNotEmpty;
    return _buildSectionCard(
      icon: Icons.contact_emergency_outlined,
      title: context.tr.emergency_contact_label,
      child: hasContact
          ? Row(
              children: [
                Expanded(
                  child: Text(
                    [
                      contact?.name,
                      if ((contact?.relationship ?? '').isNotEmpty)
                        "(${contact!.relationship})",
                    ].where((e) => e != null && e.isNotEmpty).join(' '),
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                ),
                if ((contact?.phone ?? '').isNotEmpty) ...[
                  Text(
                    contact!.phone!,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textSecondary,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.call_outlined,
                      color: context.customColors.brandPrimary,
                    ),
                    onPressed: () => _call(contact.phone),
                  ),
                ],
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

  Widget _buildCredentialsCard(
    BuildContext context,
    NurseProfileData? profile,
  ) {
    return BlocBuilder<NurseProfileCubit, NurseProfileState>(
      buildWhen: (previous, current) => current.maybeMap(
        credentialsLoading: (_) => true,
        credentialsSuccess: (_) => true,
        credentialsError: (_) => true,
        credentialActionLoading: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        // The dedicated GET /nurse/credentials endpoint is the source of
        // truth once it has loaded (it's what add/delete act on); fall back
        // to the profile response's snapshot only until then.
        final credentials = state.maybeWhen(
          credentialsSuccess: (list) => list,
          orElse: () => profile?.credentials,
        );
        final isBusy = state.maybeWhen(
          credentialActionLoading: () => true,
          orElse: () => false,
        );
        return _buildSectionCard(
          icon: Icons.verified_outlined,
          title: context.tr.credentials_label,
          trailing: IconButton(
            icon: Icon(
              Icons.add_circle_outline,
              size: 20.sp,
              color: context.customColors.brandPrimary,
            ),
            onPressed: isBusy ? null : () => _showAddCredentialDialog(context),
          ),
          child: (credentials == null || credentials.isEmpty)
              ? Text(
                  context.tr.no_emergency_contact,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: context.customColors.textMuted,
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: credentials
                      .map((c) => _buildCredentialRow(context, c, isBusy))
                      .toList(),
                ),
        );
      },
    );
  }

  void _showAddCredentialDialog(BuildContext context) {
    final licenseNumberController = TextEditingController();
    final licenseTypeController = TextEditingController();
    final issuingAuthorityController = TextEditingController();
    var type = 'license';
    final cubit = context.read<NurseProfileCubit>();
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: context.customColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 420.w),
            // A scroll view - rather than a bare Column - is what keeps this
            // from overflowing when the keyboard opens and shrinks the
            // dialog's available height on smaller screens.
            child: StatefulBuilder(
              builder: (context, setDialogState) {
                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 20.h),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(10.r),
                            decoration: BoxDecoration(
                              color: context.customColors.accentBlueBg,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Icon(
                              Icons.verified_outlined,
                              color: context.customColors.accentBlue,
                              size: 20.sp,
                            ),
                          ),
                          wGap12,
                          Expanded(
                            child: Text(
                              context.tr.credentials_label,
                              style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w800,
                                color: context.customColors.textPrimary,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: Icon(
                              Icons.close_rounded,
                              size: 20.sp,
                              color: context.customColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                      hGap20,
                      Row(
                        children: [
                          Expanded(
                            child: _credentialTypeOption(
                              context,
                              icon: Icons.badge_outlined,
                              label: 'License',
                              isSelected: type == 'license',
                              onTap: () =>
                                  setDialogState(() => type = 'license'),
                            ),
                          ),
                          wGap12,
                          Expanded(
                            child: _credentialTypeOption(
                              context,
                              icon: Icons.workspace_premium_outlined,
                              label: 'Certification',
                              isSelected: type == 'certification',
                              onTap: () => setDialogState(
                                () => type = 'certification',
                              ),
                            ),
                          ),
                        ],
                      ),
                      hGap16,
                      CustomFormField(
                        controller: licenseTypeController,
                        label: context.tr.credentials_label,
                        hint: context.tr.credentials_label,
                      ),
                      hGap12,
                      CustomFormField(
                        controller: licenseNumberController,
                        label: context.tr.license_number_label,
                        hint: context.tr.license_number_label,
                      ),
                      hGap12,
                      CustomFormField(
                        controller: issuingAuthorityController,
                        label: context.tr.issuer_label,
                        hint: context.tr.issuer_label,
                      ),
                      hGap24,
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(dialogContext),
                              style: OutlinedButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 14.h),
                                side: BorderSide(
                                  color: context.customColors.borderStrong,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                              child: Text(context.tr.cancel),
                            ),
                          ),
                          wGap12,
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                cubit.addCredential({
                                  'type': type,
                                  'license_type': licenseTypeController.text
                                      .trim(),
                                  'license_number': licenseNumberController.text
                                      .trim(),
                                  'issuing_authority':
                                      issuingAuthorityController.text.trim(),
                                });
                                Navigator.pop(dialogContext);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    context.customColors.brandPrimary,
                                foregroundColor:
                                    context.customColors.onBrandPrimary,
                                padding: EdgeInsets.symmetric(vertical: 14.h),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                              child: Text(context.tr.save_label),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _credentialTypeOption(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected
              ? context.customColors.brandPrimary
              : context.customColors.surfaceMuted,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? context.customColors.brandPrimary
                : Colors.transparent,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 20.sp,
              color: isSelected
                  ? context.customColors.onBrandPrimary
                  : context.customColors.textPrimary,
            ),
            hGap4,
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: isSelected
                    ? context.customColors.onBrandPrimary
                    : context.customColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCredentialRow(
    BuildContext context,
    NurseCredential cred,
    bool isBusy,
  ) {
    final isValid =
        (cred.statusBadge ?? cred.status ?? '').toLowerCase().contains(
          'valid',
        ) ||
        (cred.statusBadge ?? cred.status ?? '').toLowerCase().contains(
          'verified',
        );
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            cred.type == 'license'
                ? Icons.badge_outlined
                : Icons.workspace_premium_outlined,
            size: 16.sp,
            color: context.customColors.textMuted,
          ),
          wGap8,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cred.title ?? '',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textPrimary,
                  ),
                ),
                if ((cred.licenseNumber ?? '').isNotEmpty)
                  Text(
                    "${context.tr.license_number_label}: ${cred.licenseNumber}",
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                if ((cred.issuer ?? '').isNotEmpty)
                  Text(
                    "${context.tr.issuer_label}: ${cred.issuer}",
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                if ((cred.expiresAt ?? '').isNotEmpty)
                  Text(
                    "${context.tr.expires_label}: ${cred.expiresAt}",
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
              ],
            ),
          ),
          if ((cred.statusBadge ?? cred.status) != null)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: isValid
                    ? context.customColors.successBg
                    : context.customColors.warningBg,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                (cred.statusBadge ?? cred.status)!.toUpperCase(),
                style: TextStyle(
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w800,
                  color: isValid
                      ? context.customColors.success
                      : context.customColors.warning,
                ),
              ),
            ),
          if (cred.id != null)
            IconButton(
              icon: Icon(
                Icons.delete_outline,
                size: 18.sp,
                color: context.customColors.danger,
              ),
              onPressed: isBusy
                  ? null
                  : () => context.read<NurseProfileCubit>().deleteCredential(
                      cred.id!,
                    ),
            ),
        ],
      ),
    );
  }

  Widget _buildEarningsCard(
    BuildContext context,
    NurseProfileEarnings earnings,
  ) {
    return _buildSectionCard(
      icon: Icons.account_balance_wallet_outlined,
      title: context.tr.earnings_overview_label,
      child: Row(
        children: [
          if (earnings.currentBalance != null)
            Expanded(
              child: _buildEarningsStat(
                context,
                context.tr.current_balance_label,
                earnings.currentBalance!,
              ),
            ),
          if (earnings.pendingPayout != null)
            Expanded(
              child: _buildEarningsStat(
                context,
                context.tr.pending_payout_label,
                earnings.pendingPayout!,
              ),
            ),
          if (earnings.totalEarnings != null)
            Expanded(
              child: _buildEarningsStat(
                context,
                context.tr.total_earnings_label,
                earnings.totalEarnings!,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEarningsStat(BuildContext context, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 9.sp,
            fontWeight: FontWeight.w600,
            color: context.customColors.textMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildWorkingHoursCard(
    BuildContext context,
    NurseProfileAvailabilityInfo info,
  ) {
    return _buildSectionCard(
      icon: Icons.schedule_outlined,
      title: context.tr.working_hours_label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if ((info.standardHours ?? '').isNotEmpty)
            _workingHoursRow(
              context,
              context.tr.standard_hours_label,
              info.standardHours!,
            ),
          if ((info.scheduledBreak ?? '').isNotEmpty)
            _workingHoursRow(
              context,
              context.tr.scheduled_break_label,
              info.scheduledBreak!,
            ),
          if ((info.workingDays ?? []).isNotEmpty)
            _workingHoursRow(
              context,
              context.tr.working_days_label,
              info.workingDays!.join(', '),
            ),
          if (info.emergencyStandby != null)
            BlocBuilder<NurseProfileCubit, NurseProfileState>(
              buildWhen: (previous, current) => current.maybeMap(
                emergencyStandbySuccess: (_) => true,
                orElse: () => false,
              ),
              builder: (context, state) {
                final enabled = state.maybeWhen(
                  emergencyStandbySuccess: (enabled) => enabled,
                  orElse: () => info.emergencyStandby!,
                );
                return _buildToggleRow(
                  context.tr.emergency_standby_label,
                  enabled,
                  (value) => context
                      .read<NurseProfileCubit>()
                      .updateEmergencyStandby(enabled: value),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _workingHoursRow(BuildContext context, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110.w,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: context.customColors.textMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.customColors.textPrimary,
              ),
            ),
          ),
        ],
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
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          border: isLast
              ? null
              : Border(
                  bottom: BorderSide(color: context.customColors.border),
                ),
          borderRadius: BorderRadius.circular(10),
          color: context.customColors.surface,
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
