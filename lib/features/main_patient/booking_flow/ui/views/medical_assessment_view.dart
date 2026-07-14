import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/saved_location_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/saved_locations_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/saved_locations_state.dart';
import 'package:intl/intl.dart';

class MedicalAssessmentView extends StatefulWidget {
  const MedicalAssessmentView({super.key, this.service});
  final ServiceModel? service;

  @override
  State<MedicalAssessmentView> createState() => _MedicalAssessmentViewState();
}

class _MedicalAssessmentViewState extends State<MedicalAssessmentView> {
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _houseNumberController = TextEditingController();
  final TextEditingController _apartmentNumberController =
      TextEditingController();
  final TextEditingController _houseCodeController = TextEditingController();
  SavedLocationData? _selectedSavedLocation;

  String _selectedPriority = "normal";
  DateTime _selectedDateTime = DateTime.now().add(const Duration(hours: 1));

  @override
  void dispose() {
    _notesController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _houseNumberController.dispose();
    _apartmentNumberController.dispose();
    _houseCodeController.dispose();
    super.dispose();
  }

  Future<void> _selectDateTime(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (pickedDate != null) {
      final pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
      );
      if (pickedTime != null) {
        setState(() {
          var combined = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
          if (!isScheduledAtInFuture(combined)) {
            combined = DateTime.now().add(const Duration(minutes: 10));
          }
          _selectedDateTime = combined;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(context, context.tr.visit_details),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr.complete_request,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
                height: 1.2,
              ),
            ),
            hGap12,
            Text(
              "${context.tr.service_label}: ${widget.service?.localizedName ?? ""}",
              style: TextStyle(
                fontSize: 14.sp,
                color: const Color(0xFF64748B),
                fontWeight: FontWeight.w600,
              ),
            ),
            hGap32,
            Text(
              context.tr.schedule_visit,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            hGap12,
            InkWell(
              onTap: () => _selectDateTime(context),
              child: Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      color: AppColors.primaryColor,
                    ),
                    wGap12,
                    Expanded(
                      child: Text(
                        DateFormat(
                          'yyyy-MM-dd HH:mm',
                          Intl.getCurrentLocale(),
                        ).format(_selectedDateTime),
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.primaryColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    wGap8,
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Color(0xFF94A3B8),
                    ),
                  ],
                ),
              ),
            ),
            hGap24,

            ///Address and Saved Locations Section
            Text(
              context.tr.address_details,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            hGap8,
            _buildSavedLocationsSelector(),
            hGap16,
            Text(
              context.tr.priority_level,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            hGap12,
            _buildPrioritySelector(),
            hGap24,
            Text(
              context.tr.reason_for_visit,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            hGap8,
            CustomFormField(
              controller: _notesController,
              hint: "Please describe why you are seeking medical attention...",
              maxLines: 4,
            ),
            hGap32,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _onConfirmPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  context.tr.confirm_continue,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            hGap32,
          ],
        ),
      ),
    );
  }

  void _onConfirmPressed() {
    if (_selectedSavedLocation == null) {
      AppHelper.showToast(context.tr.please_select_saved_location, isError: true);
      return;
    }
    if (_notesController.text.trim().isEmpty) {
      AppHelper.showToast(context.tr.provide_reason, isError: true);
      return;
    }

    if (!isScheduledAtInFuture(_selectedDateTime)) {
      AppHelper.showToast(context.tr.time_future, isError: true);
      return;
    }

    final addressObj = {
      "street": _selectedSavedLocation!.address ?? "",
      "city": "",
      "house_number": "",
      "apartment_number": "",
      "house_code": "",
    };

    final bookingData = {
      "service": widget.service,
      "scheduled_at": formatApiDateTime(_selectedDateTime),
      "priority": _selectedPriority,
      "address": [jsonEncode(addressObj)],
      "notes": _notesController.text,
      "arrival_mode": "scheduled",
      "latitude": _selectedSavedLocation!.latitude,
      "longitude": _selectedSavedLocation!.longitude,
    };

    Navigator.pushNamed(
      context,
      thirdBookingPageRoute,
      arguments: bookingData,
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, String title) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.primaryColor,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: const Color(0xFFF1F5F9), height: 1),
      ),
    );
  }

  Widget _buildPrioritySelector() {
    return Row(
      children: [
        Expanded(child: _buildPriorityItem(Icons.sentiment_satisfied, "low")),
        wGap12,
        Expanded(
          child: _buildPriorityItem(
            Icons.sentiment_neutral,
            "normal",
          ),
        ),
        wGap12,
        Expanded(
          child: _buildPriorityItem(Icons.sentiment_dissatisfied, "high"),
        ),
      ],
    );
  }

  Widget _buildPriorityItem(IconData icon, String value) {
    final isSelected = _selectedPriority == value;
    return InkWell(
      onTap: () => setState(() => _selectedPriority = value),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor.withValues(alpha: 0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : const Color(0xFFE2E8F0),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? AppColors.primaryColor
                  : const Color(0xFF94A3B8),
            ),
            hGap8,
            Text(
              value.toUpperCase(),
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w900,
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

  Widget _buildSavedLocationsSelector() {
    return BlocBuilder<SavedLocationsCubit, SavedLocationsState>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (locations) {
            if (locations.isEmpty) {
              return Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.tr.no_saved_locations_found,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                    hGap12,
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, savedLocationsPageRoute);
                      },
                      icon: const Icon(Icons.add_location_alt_outlined, size: 18),
                      label: Text(context.tr.add_new_location),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 60.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: locations.length,
                    separatorBuilder: (_, __) => wGap12,
                    itemBuilder: (context, index) {
                      final loc = locations[index];
                      final isSelected = _selectedSavedLocation?.id == loc.id;
                      IconData getIcon(String? label) {
                        final lbl = (label ?? '').toLowerCase();
                        if (lbl.contains('home')) return Icons.home_outlined;
                        if (lbl.contains('work') || lbl.contains('office')) {
                          return Icons.business_outlined;
                        }
                        return Icons.location_on_outlined;
                      }

                      return InkWell(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              _selectedSavedLocation = null;
                            } else {
                              _selectedSavedLocation = loc;
                            }
                          });
                        },
                        borderRadius: BorderRadius.circular(16.r),
                        child: Container(
                          width: 140.w,
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryColor.withValues(alpha: 0.1)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primaryColor
                                  : const Color(0xFFE2E8F0),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                getIcon(loc.label),
                                color: isSelected
                                    ? AppColors.primaryColor
                                    : const Color(0xFF64748B),
                                size: 20.sp,
                              ),
                              wGap8,
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      loc.label ?? "",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryColor,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (loc.isDefault ?? false)
                                      Text(
                                        "Primary",
                                        style: TextStyle(
                                          fontSize: 9.sp,
                                          fontWeight: FontWeight.w600,
                                          color: const Color(0xFF64748B),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                const Icon(
                                  Icons.check_circle,
                                  color: Color(0xFF13354E),
                                  size: 16,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                hGap12,
              ],
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
