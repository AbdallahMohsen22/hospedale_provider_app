import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/data/models/doctor_profile_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _specializationController = TextEditingController();
  final _credentialsController = TextEditingController();
  final _yearsOfExperienceController = TextEditingController();
  final _bioController = TextEditingController();
  final _languagesController = TextEditingController();
  final _imagePicker = ImagePicker();
  final List<String> _specializations = [];
  bool _acceptingNewPatients = true;
  bool _isSaving = false;
  bool _isUploadingAvatar = false;
  bool _hydrated = false;
  bool _profileChanged = false;
  File? _pickedAvatar;

  @override
  void initState() {
    super.initState();
    context.read<DoctorProfileCubit>().getDoctorProfile();
  }

  Future<void> _pickAndUploadAvatar() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 70,
    );
    if (image == null) return;
    final file = File(image.path);
    setState(() {
      _pickedAvatar = file;
      _isUploadingAvatar = true;
    });
    final ok = await context.read<DoctorProfileCubit>().updateAvatar(file);
    if (!mounted) return;
    setState(() {
      _isUploadingAvatar = false;
      if (!ok) {
        _pickedAvatar = null;
      } else {
        _profileChanged = true;
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _specializationController.dispose();
    _credentialsController.dispose();
    _yearsOfExperienceController.dispose();
    _bioController.dispose();
    _languagesController.dispose();
    super.dispose();
  }

  Future<void> _addSpecialization() async {
    final controller = TextEditingController();
    final value = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) =>
          _AddSpecializationSheet(controller: controller),
    );
    if (value != null && value.isNotEmpty) {
      setState(() => _specializations.add(value));
    }
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);
    final ok = await context.read<DoctorProfileCubit>().updateDoctorProfile({
      'name': _nameController.text.trim(),
      'phone': _phoneController.text.trim(),
      'specialization': _specializationController.text.trim(),
      'credentials': _credentialsController.text.trim(),
      'years_of_experience':
          int.tryParse(_yearsOfExperienceController.text.trim()) ?? 0,
      'bio': _bioController.text.trim(),
      'languages': _languagesController.text.trim(),
      'specializations': _specializations,
      'accepting_new_patients': _acceptingNewPatients,
    });
    if (!mounted) return;
    setState(() => _isSaving = false);
    if (ok) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        Navigator.pop(context, _profileChanged);
      },
      child: Scaffold(
        backgroundColor: context.customColors.surface,
        appBar: AppBar(
          backgroundColor: context.customColors.surface,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: context.customColors.textPrimary,
            ),
            onPressed: () => Navigator.pop(context, _profileChanged),
          ),
          title: Text(
            context.tr.edit_profile,
            style: TextStyle(
              fontSize: 17.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          centerTitle: true,
        ),
        body: BlocConsumer<DoctorProfileCubit, DoctorProfileState>(
          listener: (context, state) {
            state.whenOrNull(
              success: (data) {
                if (!_hydrated) {
                  _hydrated = true;
                  _nameController.text = data.name ?? '';
                  _phoneController.text = data.phone ?? '';
                  _specializationController.text = data.specialization ?? '';
                  _credentialsController.text = data.credentials ?? '';
                  _yearsOfExperienceController.text =
                      data.yearsOfExperience?.toString() ?? '';
                  _bioController.text = data.bio ?? '';
                  _languagesController.text = data.languages?.join(', ') ?? '';
                }
                // Keep the app-wide UserCubit (read by the Home header and
                // anywhere else avatar/name is shown) in sync whenever the
                // profile is refetched, so a saved edit or avatar upload
                // shows up immediately instead of only after re-login.
                final userCubit = context.read<UserCubit>();
                userCubit.state.whenOrNull(
                  loaded: (user) {
                    final nameChanged =
                        data.name != null && data.name != user.name;
                    final avatarChanged =
                        data.avatar != null && data.avatar != user.avatar;
                    if (nameChanged || avatarChanged) {
                      userCubit.updateUser(
                        user.copyWith(name: data.name, avatar: data.avatar),
                      );
                    }
                  },
                );
              },
            );
          },
          builder: (context, state) {
            final isLoading = state.maybeWhen(
              loading: () => true,
              orElse: () => false,
            );
            if (isLoading && !_hydrated) {
              return _buildEditProfileSkeleton(context);
            }
            final data = state.maybeWhen(
              success: (data) => data,
              orElse: () => null,
            );
            return ResponsiveScaffoldBody(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    hGap8,
                    _buildPhotoSection(data),
                    hGap20,
                    _buildInputField(context.tr.full_name, _nameController),
                    hGap12,
                    _buildInputField(
                      context.tr.phone_label,
                      _phoneController,
                      keyboardType: TextInputType.phone,
                    ),
                    hGap12,
                    _buildInputField(
                      context.tr.specialization_label,
                      _specializationController,
                    ),
                    hGap12,
                    _buildInputField(
                      context.tr.medical_credentials,
                      _credentialsController,
                      hint: context.tr.medical_credentials_hint,
                    ),
                    hGap12,
                    _buildInputField(
                      context.tr.years_of_experience_label,
                      _yearsOfExperienceController,
                      keyboardType: TextInputType.number,
                    ),
                    hGap12,
                    _buildInputField(
                      context.tr.bio_about,
                      _bioController,
                      maxLines: 3,
                    ),
                    hGap12,
                    _buildInputField(
                      context.tr.languages_spoken,
                      _languagesController,
                    ),
                    /*hGap12,
                    _buildSpecializationsSection(),*/
                    hGap12,
                    _buildAcceptingPatientsSwitch(),
                    hGap20,
                    ElevatedButton.icon(
                      onPressed: _isSaving ? null : _save,
                      icon: _isSaving
                          ? SizedBox(
                              width: 18.r,
                              height: 18.r,
                              child: const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.save_alt_outlined, size: 18),
                      label: Text(context.tr.save_changes),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.customColors.brandPrimary,
                        foregroundColor: context.customColors.onBrandPrimary,
                        minimumSize: Size(double.infinity, 52.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                      ),
                    ),
                    hGap20,
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildEditProfileSkeleton(BuildContext context) {
    return ResponsiveScaffoldBody(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: AppSkeletonizer(
          enabled: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              hGap8,
              Center(
                child: Column(
                  children: [
                    Bone.circle(size: 88.r),
                    hGap8,
                    const Bone.text(width: 120, fontSize: 16),
                    hGap4,
                    const Bone.text(width: 100),
                    hGap8,
                    const Bone.button(width: 110, height: 28),
                  ],
                ),
              ),
              hGap20,
              _buildFieldSkeleton(context.tr.full_name),
              hGap12,
              _buildFieldSkeleton(context.tr.medical_credentials),
              hGap12,
              _buildFieldSkeleton(context.tr.bio_about, height: 72.h),
              hGap12,
              _buildFieldSkeleton(context.tr.languages_spoken),
              hGap12,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.tr.specializations_label,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  const Bone.text(width: 40),
                ],
              ),
              hGap8,
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: const [
                  Bone(
                    width: 90,
                    height: 28,
                    borderRadius: BorderRadius.all(Radius.circular(14)),
                  ),
                  Bone(
                    width: 70,
                    height: 28,
                    borderRadius: BorderRadius.all(Radius.circular(14)),
                  ),
                ],
              ),
              hGap12,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: context.customColors.scaffoldBackground,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: context.customColors.border),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Bone.text(width: 140),
                          hGap4,
                          const Bone.text(width: 180),
                        ],
                      ),
                    ),
                    Bone(
                      width: 36.w,
                      height: 20.h,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ],
                ),
              ),
              hGap20,
              Bone.button(width: double.infinity, height: 52.h),
              hGap20,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldSkeleton(String label, {double? height}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: context.customColors.textPrimary,
          ),
        ),
        hGap6,
        Bone(
          width: double.infinity,
          height: height ?? 44.h,
          borderRadius: BorderRadius.circular(10.r),
        ),
      ],
    );
  }

  Widget _buildPhotoSection(DoctorProfileData? data) {
    ImageProvider? avatarImage;
    if (_pickedAvatar != null) {
      avatarImage = FileImage(_pickedAvatar!);
    } else if (data?.avatar != null) {
      avatarImage = NetworkImage(data!.avatar!);
    }

    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 44.r,
                backgroundColor: context.customColors.surfaceMuted,
                backgroundImage: avatarImage,
                child: avatarImage == null
                    ? Icon(
                        Icons.person,
                        size: 44.r,
                        color: context.customColors.textMuted,
                      )
                    : null,
              ),
              if (_isUploadingAvatar)
                Positioned.fill(
                  child: CircleAvatar(
                    radius: 44.r,
                    backgroundColor: Colors.black.withValues(alpha: 0.35),
                    child: const CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  ),
                ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: _isUploadingAvatar ? null : _pickAndUploadAvatar,
                  child: Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      color: context.customColors.brandPrimary,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                      size: 14.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
          hGap8,
          Text(
            data?.name ?? context.tr.doctor,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          Text(
            data?.specialization ?? context.tr.medical_practitioner,
            style: TextStyle(
              fontSize: 12.sp,
              color: context.customColors.textSecondary,
            ),
          ),
          hGap8,
          TextButton(
            onPressed: _isUploadingAvatar ? null : _pickAndUploadAvatar,
            style: TextButton.styleFrom(
              backgroundColor: context.customColors.surfaceMuted,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(
              context.tr.change_photo,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
    TextInputType? keyboardType,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: context.customColors.textPrimary,
          ),
        ),
        hGap6,
        TextField(
          maxLines: maxLines,
          controller: controller,
          keyboardType: keyboardType,
          style: TextStyle(
            fontSize: 14.sp,
            color: context.customColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              fontSize: 13.sp,
              color: context.customColors.hintDisabled,
            ),
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: maxLines > 1 ? 10.h : 12.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: context.customColors.borderStrong),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: context.customColors.borderStrong),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: context.customColors.brandPrimary),
            ),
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
            Text(
              context.tr.specializations_label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textPrimary,
              ),
            ),
            GestureDetector(
              onTap: _addSpecialization,
              child: Text(
                '+ ${context.tr.add_label}',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        hGap8,
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: _specializations
              .map(
                (s) => Chip(
                  label: Text(s, style: TextStyle(fontSize: 12.sp)),
                  backgroundColor: context.customColors.surfaceMuted,
                  deleteIcon: const Icon(Icons.close, size: 16),
                  onDeleted: () => setState(() => _specializations.remove(s)),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                  side: BorderSide.none,
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildAcceptingPatientsSwitch() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: context.customColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.accepting_new_patients,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  context.tr.show_profile_in_discovery,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Transform.scale(
            scale: 0.85,
            child: Switch(
              value: _acceptingNewPatients,
              onChanged: (v) => setState(() => _acceptingNewPatients = v),
              activeThumbColor: context.customColors.brandPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _AddSpecializationSheet extends StatefulWidget {
  const _AddSpecializationSheet({required this.controller});
  final TextEditingController controller;

  @override
  State<_AddSpecializationSheet> createState() =>
      _AddSpecializationSheetState();
}

class _AddSpecializationSheetState extends State<_AddSpecializationSheet> {
  static const _suggestions = [
    'Internal Medicine',
    'Pediatrics',
    'Cardiology',
    'Geriatrics',
    'Elder Care',
    'Dermatology',
    'Orthopedics',
    'Psychiatry',
  ];

  void _submit([String? preset]) {
    final value = (preset ?? widget.controller.text).trim();
    if (value.isEmpty) return;
    Navigator.pop(context, value);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: context.customColors.borderStrong,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
              hGap16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.tr.specializations_label,
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: EdgeInsets.all(6.r),
                      decoration: BoxDecoration(
                        color: context.customColors.surfaceMuted,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close,
                        size: 16.sp,
                        color: context.customColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
              hGap16,
              TextField(
                controller: widget.controller,
                autofocus: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                style: TextStyle(
                  fontSize: 14.sp,
                  color: context.customColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: context.tr.add_specialization_hint,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 14.h,
                  ),
                  prefixIcon: Icon(
                    Icons.medical_information_outlined,
                    color: context.customColors.textMuted,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(
                      color: context.customColors.borderStrong,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(
                      color: context.customColors.borderStrong,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(
                      color: context.customColors.brandPrimary,
                    ),
                  ),
                ),
              ),
              hGap16,
              Text(
                context.tr.suggestions_label,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textMuted,
                  letterSpacing: 0.5,
                ),
              ),
              hGap8,
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: _suggestions
                    .map(
                      (s) => GestureDetector(
                        onTap: () => _submit(s),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color: context.customColors.scaffoldBackground,
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: context.customColors.border,
                            ),
                          ),
                          child: Text(
                            s,
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: context.customColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              hGap20,
              ElevatedButton.icon(
                onPressed: () => _submit(),
                icon: const Icon(Icons.add, size: 18),
                label: Text(context.tr.add_label),
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.customColors.brandPrimary,
                  foregroundColor: context.customColors.onBrandPrimary,
                  minimumSize: Size(double.infinity, 52.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  elevation: 0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
