import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_state.dart';
import 'package:hospedale_provider_app/core/shared/models/user_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/profile_state.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/widgets/settings_item.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<ProfileCubit>(),
      child: const _ProfileViewContent(),
    );
  }
}

class _ProfileViewContent extends StatelessWidget {
  const _ProfileViewContent();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        state.whenOrNull(
          verifyIdentitySuccess: (response) {
            AppHelper.showToast(
              response.message ?? context.tr.review_submitted,
            );

            final userState = context.read<UserCubit>().state;
            final currentUser = userState.maybeWhen(
              loaded: (user) => user,
              orElse: () => null,
            );
            if (currentUser != null) {
              final updatedUser = currentUser.copyWith(
                idNumber: response.data?.idNumber,
                identityStatus: response.data?.identityStatus ?? "pending",
                identityDocument: response.data?.identityDocument,
                identityRejectionReason: response.data?.identityRejectionReason,
              );
              context.read<UserCubit>().updateUser(updatedUser);
            }

            Navigator.pop(context);
          },
          error: (message) {
            AppHelper.showToast(message, isError: true);
          },
        );
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: _buildAppBar(context),
        body: BlocBuilder<UserCubit, UserState>(
          builder: (context, state) {
            final user = state.maybeWhen(
              loaded: (user) => user,
              orElse: () => null,
            );

            if (user == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  hGap16,
                  _buildProfileHeader(context, user),
                  hGap24,
                  _buildIdentityVerificationCard(context, user),
                  hGap24,
                  _buildSectionTitle(context.tr.account_records),
                  /*SettingsItem(
                  title: context.tr.medical_data,
                  icon: Icons.analytics_outlined,
                  onTap: () =>
                      Navigator.pushNamed(context, medicalDataPageRoute),
                ),*/
                  SettingsItem(
                    title: context.tr.medical_records, //"Medical Records",
                    icon: Icons.folder_open_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, medicalRecordsPageRoute),
                  ),
                  SettingsItem(
                    title: context.tr.medical_files, //"Medical Files",
                    icon: Icons.folder_shared_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, medicalFilesPageRoute),
                  ),
                  SettingsItem(
                    title: context.tr.vital_signs, //"Vital Signs",
                    icon: Icons.monitor_heart,
                    onTap: () =>
                        Navigator.pushNamed(context, vitalSignsPageRoute),
                  ),
                  // SettingsItem(
                  //   title: context.tr.clinical_forms, //"Clinical Forms",
                  //   icon: Icons.description_outlined,
                  //   onTap: () =>
                  //       Navigator.pushNamed(context, clinicalFormsPageRoute),
                  // ),
                  SettingsItem(
                    title: context.tr.family_members,
                    icon: Icons.account_tree_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, familyMembersPageRoute),
                  ),
                  SettingsItem(
                    title: context.tr.appointments_history,
                    icon: Icons.calendar_today_outlined,
                    onTap: () => Navigator.pushNamed(
                      context,
                      appointmentsHistoryPageRoute,
                    ),
                  ),
                  SettingsItem(
                    title: context.tr.settings,
                    icon: Icons.settings_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, settingsPageRoute),
                  ),
                  SettingsItem(
                    title: context.tr.my_saved_locations,
                    icon: Icons.location_on_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, savedLocationsPageRoute),
                  ),
                  SettingsItem(
                    title: context.tr.feedback_label,
                    icon: Icons.chat_bubble_outline,
                    onTap: () =>
                        Navigator.pushNamed(context, feedbackPageRoute),
                  ),
                  SettingsItem(
                    title: context.tr.allergies_label,
                    icon: Icons.medical_information_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, allergiesPageRoute),
                  ),
                  hGap16,
                  _buildSectionTitle(context.tr.support_legal),
                  SettingsItem(
                    title: context.tr.invite_friend,
                    icon: Icons.person_add_alt_1_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, inviteFriendPageRoute),
                  ),
                  SettingsItem(
                    title: context.tr.privacy_policy,
                    icon: Icons.shield_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, privacyPolicyPageRoute),
                  ),
                  SettingsItem(
                    title: context.tr.terms_conditions,
                    icon: Icons.description_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, termsOfUsePageRoute),
                  ),
                  SettingsItem(
                    title: context.tr.contactUs,
                    icon: Icons.contact_mail_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, contactUsPageRoute),
                  ),
                  hGap16,
                  _buildLogoutButton(context),
                  hGap24,
                  Text(
                    "${context.tr.app_version} 1.0.1 (1)",
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: const Color(0xFF94A3B8),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  hGap100, // Extra space for bottom nav
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      /*leading: Navigator.canPop(context)
          ? IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
              onPressed: () => Navigator.pop(context),
            )
          : null,*/
      title: Text(
        context.tr.profile,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w800,
          color: const Color(0xFF13354E),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Color(0xFF13354E)),
          onPressed: () => Navigator.pushNamed(context, notificationsPageRoute),
        ),
        wGap8,
      ],
    );
  }

  Widget _buildProfileHeader(BuildContext context, user) {
    var memberSince = "Jan 2022";
    try {
      final createdAt = DateTime.tryParse(user.createdAt) ?? DateTime.now();
      memberSince = DateFormat('MMM yyyy').format(createdAt);
    } catch (e) {
      // Keep default
    }

    return GestureDetector(
      onTap: () => context.pushNamed(personalDetailsPageRoute),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 80.r,
                height: 80.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFF1F5F9), width: 4),
                  image: DecorationImage(
                    image: (user.avatar != null && user.avatar!.isNotEmpty)
                        ? NetworkImage(user.avatar!)
                        : const AssetImage("assets/images/avatar.png")
                              as ImageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 8.r,
                right: 8.r,
                child: Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: const BoxDecoration(
                    color: Color(0xFF13354E),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.edit, color: Colors.white, size: 14.sp),
                ),
              ),
            ],
          ),
          hGap12,
          Text(
            user.name,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF13354E),
            ),
          ),
          /*hGap8,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: const Color(0xFF13354E),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              //(user.role ?? "GOLD MEMBER").toUpperCase(),
              context.tr.gold_member,
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ),*/
          hGap12,
          Text(
            context.tr.member_since(memberSince),
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF94A3B8),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF94A3B8),
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return InkWell(
      onTap: () {
        // Handle logout - typically show a dialog first
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(context.tr.logout),
            content: Text(context.tr.logout_confirm),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(context.tr.cancel),
              ),
              TextButton(
                onPressed: () {
                  context.read<UserCubit>().clearUser();
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    loginPageRoute,
                    (route) => false,
                  );
                },
                child: Text(
                  context.tr.logout,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(top: 12.h),
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1F2),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(Icons.logout, color: const Color(0xFFE11D48), size: 20.sp),
            wGap12,
            Text(
              context.tr.logout,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFFE11D48),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIdentityVerificationCard(BuildContext context, UserModel user) {
    final status = (user.identityStatus ?? '').toLowerCase();

    Color statusColor;
    String statusText;
    IconData statusIcon;
    var showActionButton = false;
    String description;

    if (status == 'pending') {
      statusColor = Colors.amber;
      statusText = context.tr.pending_verification;
      statusIcon = Icons.hourglass_empty;
      description = context.tr.pending_verification_desc;
    } else if (status == 'verified' ||
        status == 'approved' ||
        status == 'active') {
      statusColor = const Color(0xFF10B981);
      statusText = context.tr.identity_verified;
      statusIcon = Icons.verified;
      description = context.tr.verified_desc;
    } else if (status == 'rejected') {
      statusColor = const Color(0xFFEF4444);
      statusText = context.tr.verification_rejected;
      statusIcon = Icons.error_outline;
      showActionButton = true;
      description =
          user.identityRejectionReason ?? context.tr.verification_rejected_desc;
    } else {
      statusColor = const Color(0xFF64748B);
      statusText = context.tr.not_verified;
      statusIcon = Icons.gpp_maybe;
      showActionButton = true;
      description = context.tr.verify_identity_desc;
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: statusColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                statusIcon,
                color: statusColor,
                size: 22.sp,
              ),
              wGap8,
              Text(
                statusText,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                ),
              ),
            ],
          ),
          hGap8,
          Text(
            description,
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF64748B),
              height: 1.3,
            ),
          ),
          if (showActionButton) ...[
            hGap12,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _showVerificationBottomSheet(context, user),
                icon: const Icon(
                  Icons.upload_file,
                  size: 18,
                  color: Colors.white,
                ),
                label: Text(
                  context.tr.upload_id_document,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF13354E),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showVerificationBottomSheet(BuildContext context, UserModel user) {
    final formKey = GlobalKey<FormState>();
    final idController = TextEditingController(text: user.idNumber ?? '');
    String? selectedImagePath;
    String? selectedImageName;
    final profileCubit = context.read<ProfileCubit>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (sheetContext) {
        return BlocProvider.value(
          value: profileCubit,
          child: StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  top: 24.h,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.tr.upload_id_document,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF13354E),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(sheetContext),
                          ),
                        ],
                      ),
                      hGap16,
                      Text(
                        context.tr.national_id_number,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF13354E),
                        ),
                      ),
                      hGap8,
                      CustomFormField(
                        controller: idController,
                        hint: context.tr.id_number,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return context.tr.please_enter_id_number;
                          }
                          return null;
                        },
                      ),
                      hGap20,
                      Text(
                        context.tr.select_document_file,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF13354E),
                        ),
                      ),
                      hGap8,
                      InkWell(
                        onTap: () async {
                          final picker = ImagePicker();
                          final pickedFile = await picker.pickImage(
                            source: ImageSource.gallery,
                          );
                          if (pickedFile != null) {
                            setState(() {
                              selectedImagePath = pickedFile.path;
                              selectedImageName = pickedFile.name;
                            });
                          }
                        },
                        child: DottedBorder(
                          options: RoundedRectDottedBorderOptions(
                            radius: Radius.circular(16.r),
                            color: const Color(0xFFCBD5E1),
                            strokeWidth: 1.5,
                            dashPattern: const [6, 4],
                          ),
                          child: Container(
                            width: double.infinity,
                            height: 120.h,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            child: selectedImagePath == null
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.cloud_upload_outlined,
                                        size: 32.sp,
                                        color: const Color(0xFF64748B),
                                      ),
                                      hGap8,
                                      Text(
                                        context.tr.select_document_file,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: const Color(0xFF64748B),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  )
                                : Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16.w,
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.insert_drive_file_outlined,
                                          size: 36.sp,
                                          color: const Color(0xFF13354E),
                                        ),
                                        wGap12,
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                selectedImageName ?? '',
                                                style: TextStyle(
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w700,
                                                  color: const Color(
                                                    0xFF13354E,
                                                  ),
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              hGap4,
                                              Text(
                                                "Tap to change file",
                                                style: TextStyle(
                                                  fontSize: 11.sp,
                                                  color: const Color(
                                                    0xFF94A3B8,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.delete_outline,
                                            color: Colors.red,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              selectedImagePath = null;
                                              selectedImageName = null;
                                            });
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      hGap24,
                      BlocBuilder<ProfileCubit, ProfileState>(
                        builder: (blocContext, profileState) {
                          final isSubmitting = profileState.maybeWhen(
                            loading: () => true,
                            orElse: () => false,
                          );

                          return SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: isSubmitting
                                  ? null
                                  : () {
                                      if (formKey.currentState!.validate()) {
                                        if (selectedImagePath == null) {
                                          AppHelper.showToast(
                                            context.tr.please_select_document,
                                            isError: true,
                                          );
                                          return;
                                        }

                                        profileCubit.verifyIdentity(
                                          idNumber: idController.text.trim(),
                                          filePath: selectedImagePath!,
                                        );
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF13354E),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 16.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                              ),
                              child: isSubmitting
                                  ? SizedBox(
                                      height: 20.h,
                                      width: 20.h,
                                      child: const CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      context.tr.upload_id_document,
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
