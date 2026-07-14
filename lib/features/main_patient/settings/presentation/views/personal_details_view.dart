import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/service/fcm_service.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/profile_state.dart';
import 'package:intl/intl.dart';

class PersonalDetailsView extends StatefulWidget {
  const PersonalDetailsView({super.key});

  @override
  State<PersonalDetailsView> createState() => _PersonalDetailsViewState();
}

class _PersonalDetailsViewState extends State<PersonalDetailsView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  String _selectedGender = "male";
  String _selectedBloodGroup = "A+";
  String _paymentMethod = 'cash';
  bool _loadingLocation = false;
  double? _locationLat;
  double? _locationLng;
  final List<String> _selectedChronicConditions = [];

  final List<String> _bloodGroups = [
    "A+",
    "A-",
    "B+",
    "B-",
    "AB+",
    "AB-",
    "O+",
    "O-",
  ];
  List<String> get _chronicOptions => [
    context.tr.diabetes,
    context.tr.hypertension,
    context.tr.asthma,
    context.tr.arthritis,
    context.tr.heart_disease,
  ];

  @override
  void initState() {
    super.initState();
    context.read<UserCubit>().state.whenOrNull(
      loaded: (user) {
        _addressController.text = user.address ?? '';
      },
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _dobController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _useCurrentLocation() async {
    setState(() => _loadingLocation = true);
    try {
      final location = await LocationService().getLocation();
      if (!mounted) return;
      setState(() {
        _locationLat = location.latitude;
        _locationLng = location.longitude;
        _loadingLocation = false;
      });
      AppHelper.showToast(context.tr.location_saved);
    } on Exception catch (_) {
      if (!mounted) return;
      setState(() => _loadingLocation = false);
      AppHelper.showToast(
        context.tr.failed_to_select_location,
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context, context.tr.profile_setup),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          state.whenOrNull(
            success: (response) {
              final data = response.data;
              if (data != null) {
                _nameController.text = data.name ?? "";
                _phoneController.text = data.phone ?? "";
                _bioController.text = data.bio ?? "";
                _dobController.text = data.dateOfBirth ?? "";
                _selectedGender = data.gender?.toLowerCase() ?? "male";
                _selectedBloodGroup = data.bloodType ?? "A+";
                if (data.chronicConditions != null) {
                  _selectedChronicConditions.clear();
                  _selectedChronicConditions.addAll(
                    data.chronicConditions!.split(', '),
                  );
                }
                setState(() {});
              }
            },
            updateSuccess: (response) {
              AppHelper.showToast(
                context.tr.profile_updated_successfully,
              );

              // Update Global User Data
              final userCubit = context.read<UserCubit>();
              final currentUser = userCubit.state.maybeWhen(
                loaded: (user) => user,
                orElse: () => null,
              );

              if (currentUser != null && response.data != null) {
                final updatedUser = currentUser.copyWith(
                  name: response.data!.name,
                  phone: response.data!.phone,
                  avatar: response.data!.avatar,
                  bio: response.data!.bio,
                  dateOfBirth: response.data!.dateOfBirth,
                  gender: response.data!.gender,
                  bloodType: response.data!.bloodType,
                  chronicConditions: response.data!.chronicConditions,
                  address: _addressController.text.trim().isNotEmpty
                      ? _addressController.text.trim()
                      : currentUser.address,
                );
                userCubit.updateUser(updatedUser);
              }

              Navigator.of(context).pop();
            },
            error: (message) {
              AppHelper.showToast(message, isError: true);
            },
          );
        },
        builder: (context, state) {
          if (state is Loading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(18.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.personal_details,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                  ),
                ),
                hGap10,
                Text(
                  context.tr.health_profile_description,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF64748B),
                    height: 1.5,
                  ),
                ),
                hGap16,
                _buildInputField(
                  context.tr.fullName,
                  context.tr.fullname_hint,
                  controller: _nameController,
                ),
                hGap16,
                _buildInputField(
                  context.tr.phoneNumber,
                  context.tr.phone_hint,
                  controller: _phoneController,
                ),
                hGap16,
                _buildInputField(
                  context.tr.address,
                  context.tr.address,
                  controller: _addressController,
                ),
                hGap12,
                OutlinedButton.icon(
                  onPressed: _loadingLocation ? null : _useCurrentLocation,
                  icon: _loadingLocation
                      ? SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: const CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(Icons.my_location, size: 20.sp),
                  label: Text(
                    _locationLat != null && _locationLng != null
                        ? '${context.tr.my_current_location} ✓'
                        : context.tr.my_current_location,
                    style: TextStyle(fontSize: 13.sp),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primaryColor,
                    side: const BorderSide(color: AppColors.primaryColor),
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    minimumSize: Size(double.infinity, 48.h),
                  ),
                ),
                hGap16,
                Text(
                  context.tr.payment_method,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor,
                  ),
                ),
                hGap12,
                Row(
                  children: [
                    Expanded(
                      child: _buildPaymentChip('cash', context.tr.cash_method),
                    ),
                    wGap12,
                    Expanded(
                      child: _buildPaymentChip('card', context.tr.card_method),
                    ),
                  ],
                ),
                hGap16,
                _buildInputField(
                  context.tr.bio_label,
                  context.tr.bio_hint,
                  controller: _bioController,
                ),
                hGap16,
                _buildInputField(
                  context.tr.dateOfBirth,
                  context.tr.dob_hint,
                  icon: Icons.calendar_today_outlined,
                  controller: _dobController,
                  readOnly: true,
                  onTap: () => _selectDate(context),
                ),
                hGap16,
                _buildGenderSelector(),
                hGap16,
                _buildBloodGroupDropdown(),
                hGap16,
                _buildMultiSelectSection(context.tr.chronic_conditions),
                hGap24,
                _buildSaveButton(context),
                hGap24,
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 20)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF13354E),
              onSurface: Color(0xFF13354E),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _dobController.text = DateFormat('yyyy-MM-dd', 'en').format(picked);
      });
    }
  }

  Widget _buildSaveButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () async {
          final fcmToken = await FcmService.getDeviceToken() ?? "no_token";
          if (mounted) {
            context.read<ProfileCubit>().updateProfile(
              name: _nameController.text,
              phone: _phoneController.text,
              bio: _bioController.text,
              fcmToken: fcmToken,
              dateOfBirth: _dobController.text,
              gender: _selectedGender,
              bloodType: _selectedBloodGroup,
              chronicConditions: _selectedChronicConditions.join(', '),
              address: _addressController.text,
              latitude: _locationLat,
              longitude: _locationLng,
              paymentMethod: _paymentMethod,
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          padding: EdgeInsets.symmetric(vertical: 20.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          elevation: 2,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              context.tr.save_changes,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
            wGap8,
            const Icon(
              Icons.check_circle_outline,
              color: Colors.white,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, String title) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: Color(0xFF13354E),
          size: 20,
        ),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }

  Widget _buildInputField(
    String label,
    String hint, {
    required TextEditingController controller, IconData? icon,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        hGap12,
        Container(
          //padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: TextField(
            controller: controller,
            readOnly: readOnly,
            onTap: onTap,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                fontSize: 12.sp,
                color: const Color(0xFF94A3B8),
              ),
              border: InputBorder.none,
              suffixIcon: icon != null
                  ? Icon(icon, size: 18, color: const Color(0xFF94A3B8))
                  : null,
              contentPadding: EdgeInsets.symmetric(
                vertical: 10.h,
                horizontal: 12.w,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.gender,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        hGap12,
        Row(
          children: [
            Expanded(child: _buildGenderItem("male", Icons.male)),
            wGap12,
            Expanded(child: _buildGenderItem("female", Icons.female)),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentChip(String value, String label) {
    final isSelected = _paymentMethod == value;
    return InkWell(
      onTap: () => setState(() => _paymentMethod = value),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : const Color(0xFFE2E8F0),
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              color: isSelected ? Colors.white : AppColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGenderItem(String label, IconData icon) {
    final isSelected = _selectedGender == label;
    final displayLabel = label == "male" ? context.tr.male : context.tr.female;
    return InkWell(
      onTap: () => setState(() => _selectedGender = label),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
              ),
          ],
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? AppColors.primaryColor
                  : const Color(0xFF94A3B8),
              size: 24.sp,
            ),
            hGap4,
            Text(
              displayLabel,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                color: isSelected
                    ? AppColors.primaryColor
                    : const Color(0xFF94A3B8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBloodGroupDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.blood_group,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        hGap12,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedBloodGroup,
              isExpanded: true,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: Color(0xFF94A3B8),
              ),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() => _selectedBloodGroup = newValue);
                }
              },
              items: _bloodGroups.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMultiSelectSection(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            Text(
              context.tr.multi_select,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w900,
                color: AppColors.primaryColor,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        hGap16,
        Wrap(
          spacing: 6.w,
          runSpacing: 10.h,
          children: [
            ..._chronicOptions.map((option) {
              final isSelected = _selectedChronicConditions.contains(
                option,
              );
              return _buildTag(option, isSelected: isSelected);
            }),
            _buildAddOtherTag(),
          ],
        ),
      ],
    );
  }

  Widget _buildTag(String text, {bool isSelected = false}) {
    return InkWell(
      onTap: () {
        setState(() {
          if (_selectedChronicConditions.contains(text)) {
            _selectedChronicConditions.remove(text);
          } else {
            _selectedChronicConditions.add(text);
          }
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: isSelected ? Colors.white : const Color(0xFF475569),
              ),
            ),
            if (isSelected) ...[
              wGap8,
              const Icon(Icons.close, size: 14, color: Colors.white),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAddOtherTag() {
    return InkWell(
      onTap: _showAddOtherDialog,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            color: const Color(0xFFE2E8F0),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.add, size: 16, color: Color(0xFF94A3B8)),
            wGap4,
            Text(
              context.tr.add_other,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF94A3B8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddOtherDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.tr.add_other_condition),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: context.tr.enter_condition_name,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.tr.common_cancel),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() => _selectedChronicConditions.add(controller.text));
              }
              Navigator.pop(context);
            },
            child: Text(context.tr.submit),
          ),
        ],
      ),
    );
  }
}
