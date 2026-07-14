import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/constants/api_constants.dart';
import 'package:hospedale_provider_app/core/extensions/context_extensions.dart';
import 'package:hospedale_provider_app/core/extensions/localization_extension.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/core/shared/widgets/custom_form_field.dart';
import 'package:hospedale_provider_app/core/shared/widgets/gaps.dart';
import 'package:hospedale_provider_app/core/theme/app_colors.dart';
import 'package:hospedale_provider_app/core/utils/dimensions.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toastification/toastification.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordConfirmationController =
      TextEditingController();

  File? _selectedAvatar;
  String? _currentAvatarUrl;

  final ImagePicker _imagePicker = ImagePicker();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    _passwordConfirmationController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _selectedAvatar = File(image.path);
          _currentAvatarUrl = null; // Clear URL when new image is selected
        });
      }
    } catch (e) {
      if (mounted) {
        context.defaultSnackBar(
          title: context.tr.error,
          description: 'Failed to pick image: $e',
          type: ToastificationType.error,
        );
      }
    }
  }

  void _loadUserData(UserCubit userCubit) {
    userCubit.state.whenOrNull(
      loaded: (user) {
        _nameController.text = user.name;
        _emailController.text = user.email;
        _phoneController.text = user.phone ?? '';
        _addressController.text = user.address ?? '';
        _currentAvatarUrl = user.avatar;
      },
    );
  }

  /*Future<void> _updateProfile(UpdateProfileCubit cubit) async {
    // Get current user id from UserCubit
    final userState = context.read<UserCubit>().state;
    int? userId;
    userState.whenOrNull(
      loaded: (user) => userId = user.id,
    );

    if (userId == null) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.common_error,
        type: ToastificationType.error,
      );
      return;
    }

    final request = UpdateProfileRequestModel(
      userId: userId!,
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      address: _addressController.text.trim(),
      password: _passwordController.text.trim(),
      passwordConfirmation: _passwordConfirmationController.text.trim(),
      avatar: _selectedAvatar,
    );

    await cubit.updateProfile(request);
  }*/

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          // Reload user data when navigating back (device back button or app bar)
          // This ensures SettingsView shows updated data
          try {
            await context.read<UserCubit>().loadUser();
          } catch (e) {
            // Silently handle errors
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr.personal_details),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(Dimensions.p16.w),
          child: Column(
            children: [
              hGap20,
              // Avatar Section
              GestureDetector(
                onTap: _pickImage,
                child: Stack(
                  children: [
                    Container(
                      width: 120.w,
                      height: 120.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: 2,
                        ),
                      ),
                      child: ClipOval(
                        child: _selectedAvatar != null
                            ? Image.file(
                                _selectedAvatar!,
                                fit: BoxFit.cover,
                              )
                            : _currentAvatarUrl != null &&
                                  _currentAvatarUrl!.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl:
                                    '${ApiConstants.imageUrl}$_currentAvatarUrl',
                                fit: BoxFit.cover,
                                placeholder: (context, url) => ColoredBox(
                                  color: AppColors.grey.shade200,
                                  child: const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Icon(
                                  Icons.person,
                                  size: 60.w,
                                  color: AppColors.grey.shade400,
                                ),
                              )
                            : ColoredBox(
                                color: AppColors.grey.shade200,
                                child: Icon(
                                  Icons.person,
                                  size: 60.w,
                                  color: AppColors.grey.shade400,
                                ),
                              ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 36.w,
                        height: 36.w,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.white,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          Icons.camera_alt,
                          size: 20.w,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              hGap30,
              // Form Fields
              CustomFormField(
                controller: _nameController,
                stream: const Stream.empty(),
                onChanged: (_) {},
                label: context.tr.firstName,
                keyboardType: TextInputType.name,
                nextAction: TextInputAction.next,
              ),
              hGap15,
              // CustomFormField(
              //   controller: _lastNameController,
              //   stream: const Stream.empty(),
              //   onChanged: (_) {},
              //   label: context.tr.lastName,
              //   keyboardType: TextInputType.name,
              //   nextAction: TextInputAction.next,
              // ),
              // hGap15,
              CustomFormField(
                controller: _emailController,
                stream: const Stream.empty(),
                onChanged: (_) {},
                label: context.tr.email,
                keyboardType: TextInputType.emailAddress,
                nextAction: TextInputAction.next,
              ),
              hGap15,
              CustomFormField(
                controller: _phoneController,
                stream: const Stream.empty(),
                onChanged: (_) {},
                label: context.tr.phoneNumber,
                keyboardType: TextInputType.phone,
                nextAction: TextInputAction.next,
              ),
              hGap15,
              CustomFormField(
                controller: _addressController,
                stream: const Stream.empty(),
                onChanged: (_) {},
                label: context.tr.address,
                keyboardType: TextInputType.streetAddress,
                nextAction: TextInputAction.next,
              ),
              hGap15,
              CustomFormField(
                controller: _passwordController,
                stream: const Stream.empty(),
                onChanged: (_) {},
                label: context.tr.password,
                keyboardType: TextInputType.visiblePassword,
                isPassword: true,
                nextAction: TextInputAction.next,
              ),
              hGap15,
              /*CustomFormField(
                        controller: _passwordConfirmationController,
                        stream: const Stream.empty(),
                        onChanged: (_) {},
                        label: context.tr.passwordConfirmation,
                        keyboardType: TextInputType.visiblePassword,
                        isPassword: true,
                        nextAction: TextInputAction.done,
                      ),
                      hGap35,
                      // Update Button
                      if (isLoading)
                        const CircularProgressIndicator()
                      else
                        ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () => _updateProfile(
                                  context.read<UpdateProfileCubit>(),
                                ),
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            side: BorderSide(
                              color: AppColors.successGreen,
                            ),
                            backgroundColor: AppColors.white,
                            foregroundColor: AppColors.successGreen,
                          ),
                          child: Text(
                            context.tr.update,
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              color: AppColors.successGreen,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),*/
              hGap20,
            ],
          ),
        ),
      ),
    );
  }
}
