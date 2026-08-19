import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/data/models/doctor_profile_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_state.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final _nameController = TextEditingController();
  final _specializationController = TextEditingController();
  final _bioController = TextEditingController();
  final _imagePicker = ImagePicker();
  bool _acceptingNewPatients = true;
  bool _isSaving = false;
  bool _isUploadingAvatar = false;
  bool _hydrated = false;
  File? _pickedAvatar;

  @override
  void initState() {
    super.initState();
    context.read<DoctorProfileCubit>().getDoctorProfile();
  }

  Future<void> _pickAndUploadAvatar() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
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
      if (!ok) _pickedAvatar = null;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _specializationController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);
    final ok = await context.read<DoctorProfileCubit>().updateDoctorProfile({
      'name': _nameController.text.trim(),
      'specialization': _specializationController.text.trim(),
      'bio': _bioController.text.trim(),
      'accepting_new_patients': _acceptingNewPatients,
    });
    if (!mounted) return;
    setState(() => _isSaving = false);
    if (ok) Navigator.pop(context);
  }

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
          context.tr.edit_profile,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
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
                _specializationController.text = data.specialization ?? '';
                _bioController.text = data.bio ?? '';
              }
            },
          );
        },
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );
          if (isLoading && !_hydrated) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF13354E)),
            );
          }
          final data = state.maybeWhen(
            success: (data) => data,
            orElse: () => null,
          );
          return ResponsiveScaffoldBody(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPhotoSection(data),
                  hGap32,
                  _buildInputField(context.tr.full_name, _nameController),
                  hGap24,
                  _buildInputField(
                    context.tr.medical_credentials,
                    _specializationController,
                  ),
                  hGap24,
                  _buildInputField(
                    context.tr.bio_about,
                    _bioController,
                    maxLines: 4,
                  ),
                  hGap24,
                  _buildAcceptingPatientsSwitch(),
                  hGap40,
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
                        : const Icon(Icons.save_alt_outlined),
                    label: Text(context.tr.save_changes),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF13354E),
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 60.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                    ),
                  ),
                  hGap40,
                ],
              ),
            ),
          );
        },
      ),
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
                radius: 60.r,
                backgroundColor: const Color(0xFFF1F5F9),
                backgroundImage: avatarImage,
                child: avatarImage == null
                    ? Icon(
                        Icons.person,
                        size: 60.r,
                        color: const Color(0xFF94A3B8),
                      )
                    : null,
              ),
              if (_isUploadingAvatar)
                Positioned.fill(
                  child: CircleAvatar(
                    radius: 60.r,
                    backgroundColor: Colors.black.withValues(alpha: 0.35),
                    child: const CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  ),
                ),
              Positioned(
                bottom: 4,
                right: 4,
                child: GestureDetector(
                  onTap: _isUploadingAvatar ? null : _pickAndUploadAvatar,
                  child: Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: const BoxDecoration(
                      color: Color(0xFF13354E),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
          hGap12,
          Text(
            data?.name ?? context.tr.doctor,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF13354E),
            ),
          ),
          Text(
            data?.specialization ?? context.tr.medical_practitioner,
            style: TextStyle(
              fontSize: 13.sp,
              color: const Color(0xFF64748B),
            ),
          ),
          hGap12,
          TextButton(
            onPressed: _isUploadingAvatar ? null : _pickAndUploadAvatar,
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFFF1F5F9),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(
              context.tr.change_photo,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF13354E),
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
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
        hGap8,
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: 5.w,
            vertical: maxLines > 1 ? 12.h : 0,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            //border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: TextField(
            maxLines: maxLines,
            controller: controller,
            decoration: const InputDecoration(
              border: InputBorder.none,
              filled: false,
              fillColor: Colors.transparent,
              hoverColor: Colors.transparent,
              focusColor: Colors.transparent,
            ),
            style: TextStyle(fontSize: 15.sp, color: const Color(0xFF1E293B)),
          ),
        ),
      ],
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
                Text(
                  context.tr.accepting_new_patients,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF13354E),
                  ),
                ),
                hGap4,
                Text(
                  context.tr.show_profile_in_discovery,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _acceptingNewPatients,
            onChanged: (v) => setState(() => _acceptingNewPatients = v),
            activeThumbColor: const Color(0xFF13354E),
          ),
        ],
      ),
    );
  }
}
