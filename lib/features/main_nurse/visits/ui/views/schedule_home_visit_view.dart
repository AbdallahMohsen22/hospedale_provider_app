import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/models/nurse_visit_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/repo/nurse_visits_repo.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_state.dart';
import 'package:intl/intl.dart';

/// Schedule a new nurse home visit.
/// Backed by POST /nurse/visits/schedule endpoint.
class ScheduleHomeVisitView extends StatefulWidget {
  const ScheduleHomeVisitView({
    super.key,
    this.initialPatientId,
    this.initialPatientName,
    this.initialServiceName,
    this.initialAddress,
  });

  final int? initialPatientId;
  final String? initialPatientName;
  final String? initialServiceName;
  final String? initialAddress;

  @override
  State<ScheduleHomeVisitView> createState() => _ScheduleHomeVisitViewState();
}

class _ScheduleHomeVisitViewState extends State<ScheduleHomeVisitView> {
  final _formKey = GlobalKey<FormState>();
  final _patientSearchController = TextEditingController();
  final _patientFocusNode = FocusNode();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _serviceController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();

  int? _selectedPatientId;
  NursePatientSearchItem? _selectedPatient;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  bool _isSearchingPatient = false;
  List<NursePatientSearchItem> _patientSearchResults = [];
  Timer? _debounceTimer;
  String? _patientValidationError;

  @override
  void initState() {
    super.initState();
    if (widget.initialPatientId != null) {
      _selectedPatientId = widget.initialPatientId;
      _selectedPatient = NursePatientSearchItem(
        id: widget.initialPatientId,
        fullName: widget.initialPatientName,
      );
      _patientSearchController.text = widget.initialPatientName ?? '';
    } else if (widget.initialPatientName != null) {
      _patientSearchController.text = widget.initialPatientName!;
    }
    if (widget.initialServiceName != null) {
      _serviceController.text = widget.initialServiceName!;
    }
    if (widget.initialAddress != null) {
      _addressController.text = widget.initialAddress!;
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _patientSearchController.dispose();
    _patientFocusNode.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _serviceController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _onPatientSearchChanged(String query) {
    _debounceTimer?.cancel();
    final trimmed = query.trim();

    if (_selectedPatientId != null && trimmed != _selectedPatient?.fullName) {
      setState(() {
        _selectedPatientId = null;
        _selectedPatient = null;
      });
    }

    if (trimmed.length < 2) {
      setState(() {
        _patientSearchResults = [];
        _isSearchingPatient = false;
      });
      return;
    }

    setState(() {
      _isSearchingPatient = true;
      _patientValidationError = null;
    });

    _debounceTimer = Timer(const Duration(milliseconds: 300), () async {
      try {
        final response = await di<NurseVisitsRepo>().searchPatients(trimmed);
        if (!mounted) return;
        setState(() {
          _patientSearchResults = response.data ?? [];
          _isSearchingPatient = false;
        });
      } on Exception catch (_) {
        if (!mounted) return;
        setState(() {
          _patientSearchResults = [];
          _isSearchingPatient = false;
        });
      }
    });
  }

  void _selectPatient(NursePatientSearchItem patient) {
    setState(() {
      _selectedPatient = patient;
      _selectedPatientId = patient.id;
      _patientSearchController.text = patient.fullName ?? '';
      _patientSearchResults = [];
      _isSearchingPatient = false;
      _patientValidationError = null;
    });
    _patientFocusNode.unfocus();
    _formKey.currentState?.validate();
  }

  void _clearSelectedPatient() {
    setState(() {
      _selectedPatient = null;
      _selectedPatientId = null;
      _patientSearchController.clear();
      _patientSearchResults = [];
      _isSearchingPatient = false;
    });
  }

  Future<void> _openWaitingPatientsSheet() async {
    _patientFocusNode.unfocus();
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.75,
          ),
          decoration: BoxDecoration(
            color: context.customColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 12.h),
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: context.customColors.textMuted.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                child: Row(
                  children: [
                    Icon(
                      Icons.people_alt_outlined,
                      color: context.customColors.brandPrimary,
                      size: 22.sp,
                    ),
                    wGap10,
                    Text(
                      context.tr.patients,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(sheetContext),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: FutureBuilder<NurseWaitingPatientsResponseModel>(
                  future: di<NurseVisitsRepo>().getWaitingPatients(),
                  builder: (ctx, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final list = snapshot.data?.data ?? [];
                    if (list.isEmpty) {
                      return Center(
                        child: Text(
                          context.tr.no_patients_found,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: context.customColors.textMuted,
                          ),
                        ),
                      );
                    }
                    return ListView.separated(
                      padding: EdgeInsets.all(16.w),
                      itemCount: list.length,
                      separatorBuilder: (_, __) => hGap8,
                      itemBuilder: (ctx, index) {
                        final item = list[index];
                        return InkWell(
                          onTap: () {
                            _selectPatient(
                              NursePatientSearchItem(
                                id: item.id,
                                fullName: item.fullName,
                                age: item.age,
                                gender: item.gender,
                              ),
                            );
                            if (item.serviceName != null &&
                                item.serviceName!.isNotEmpty &&
                                _serviceController.text.trim().isEmpty) {
                              _serviceController.text = item.serviceName!;
                            }
                            Navigator.pop(sheetContext);
                          },
                          borderRadius: BorderRadius.circular(12.r),
                          child: Container(
                            padding: EdgeInsets.all(12.r),
                            decoration: BoxDecoration(
                              color: context.customColors.surfaceMuted,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: context.customColors.textMuted
                                    .withValues(alpha: 0.1),
                              ),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 20.r,
                                  backgroundColor: context
                                      .customColors.brandPrimary
                                      .withValues(alpha: 0.1),
                                  child: Icon(
                                    Icons.person,
                                    color: context.customColors.brandPrimary,
                                    size: 20.sp,
                                  ),
                                ),
                                wGap12,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.fullName ?? context.tr.patient,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w700,
                                          color: context
                                              .customColors.textPrimary,
                                        ),
                                      ),
                                      if (item.department != null ||
                                          item.age != null)
                                        Padding(
                                          padding: EdgeInsets.only(top: 4.h),
                                          child: Text(
                                            [
                                              if (item.age != null)
                                                '${item.age} yrs',
                                              if (item.gender != null)
                                                item.gender!,
                                              if (item.department != null)
                                                item.department!,
                                            ].join(' • '),
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: context
                                                  .customColors.textSecondary,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right,
                                  color: context.customColors.textMuted,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: context.customColors.brandPrimary,
              onPrimary: context.customColors.onBrandPrimary,
              surface: context.customColors.surface,
              onSurface: context.customColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
      _formKey.currentState?.validate();
    }
  }

  Future<void> _pickTime() async {
    final now = TimeOfDay.now();
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: context.customColors.brandPrimary,
              onPrimary: context.customColors.onBrandPrimary,
              surface: context.customColors.surface,
              onSurface: context.customColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
        _timeController.text = picked.format(context);
      });
      _formKey.currentState?.validate();
    }
  }

  void _submit() {
    FocusScope.of(context).unfocus();

    // Check if patient selected
    if (_selectedPatientId == null &&
        _patientSearchController.text.trim().isEmpty) {
      setState(() {
        _patientValidationError = context.tr.home_visit_select_patient_required;
      });
      AppHelper.showToast(
        context.tr.home_visit_select_patient_required,
        isError: true,
      );
      return;
    }

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final formattedDate = DateFormat('yyyy-MM-dd').format(_selectedDate!);
    final formattedTime =
        '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}';

    final payload = <String, dynamic>{
      if (_selectedPatientId != null) 'patient_id': _selectedPatientId,
      'patient_name':
          _selectedPatient?.fullName ?? _patientSearchController.text.trim(),
      'start_date': formattedDate,
      'start_time': formattedTime,
      'service_name': _serviceController.text.trim(),
      'address': _addressController.text.trim(),
      if (_notesController.text.trim().isNotEmpty)
        'visit_notes': _notesController.text.trim(),
    };

    context.read<NurseVisitsCubit>().scheduleVisit(payload);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NurseVisitsCubit, NurseVisitsState>(
      listener: (context, state) {
        state.maybeWhen(
          scheduleVisitSuccess: (message) {
            AppHelper.showToast(message);
            Navigator.pop(context, true);
          },
          scheduleVisitError: (message) =>
              AppHelper.showToast(message, isError: true),
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: context.customColors.scaffoldBackground,
        appBar: AppBar(
          backgroundColor: context.customColors.scaffoldBackground,
          elevation: 0,
          centerTitle: false,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20.sp,
              color: context.customColors.textPrimary,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr.schedule_home_visit_title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
        ),
        body: ResponsiveScaffoldBody(
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            behavior: HitTestBehavior.opaque,
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: context.customColors.surface,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.tr.schedule_home_visit_title,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.brandPrimary,
                        ),
                      ),
                      hGap6,
                      Text(
                        context.tr.schedule_home_visit_subtitle,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.customColors.textSecondary,
                        ),
                      ),
                      hGap24,

                      // 1. Patient Selection
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildFieldLabel(
                            context.tr.home_visit_patient_label,
                            isRequired: true,
                          ),
                          TextButton.icon(
                            onPressed: _openWaitingPatientsSheet,
                            icon: Icon(
                              Icons.list_alt_rounded,
                              size: 16.sp,
                              color: context.customColors.brandPrimary,
                            ),
                            label: Text(
                              context.tr.patients,
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w700,
                                color: context.customColors.brandPrimary,
                              ),
                            ),
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 2.h,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                        ],
                      ),
                      hGap6,
                      _buildPatientField(),
                      hGap20,

                      // 2. Start Date
                      _buildFieldLabel(
                        context.tr.home_visit_date_label,
                        isRequired: true,
                      ),
                      hGap6,
                      _buildTapField(
                        controller: _dateController,
                        hint: context.tr.home_visit_date_hint,
                        icon: Icons.calendar_today_outlined,
                        onTap: _pickDate,
                        validator: (_) => _selectedDate == null
                            ? context.tr.home_visit_date_required
                            : null,
                      ),
                      hGap20,

                      // 3. Start Time
                      _buildFieldLabel(
                        context.tr.home_visit_time_label,
                        isRequired: true,
                      ),
                      hGap6,
                      _buildTapField(
                        controller: _timeController,
                        hint: context.tr.home_visit_time_hint,
                        icon: Icons.access_time_rounded,
                        onTap: _pickTime,
                        validator: (_) {
                          if (_selectedTime == null) {
                            return context.tr.home_visit_time_required;
                          }
                          if (_selectedDate != null) {
                            final now = DateTime.now();
                            final isToday = _selectedDate!.year == now.year &&
                                _selectedDate!.month == now.month &&
                                _selectedDate!.day == now.day;
                            if (isToday) {
                              final scheduled = DateTime(
                                _selectedDate!.year,
                                _selectedDate!.month,
                                _selectedDate!.day,
                                _selectedTime!.hour,
                                _selectedTime!.minute,
                              );
                              if (scheduled.isBefore(
                                now.subtract(const Duration(minutes: 5)),
                              )) {
                                return context.tr.time_future;
                              }
                            }
                          }
                          return null;
                        },
                      ),
                      hGap20,

                      // 4. Service Name
                      _buildFieldLabel(
                        context.tr.service_label,
                        isRequired: true,
                      ),
                      hGap6,
                      CustomFormField(
                        controller: _serviceController,
                        hint: context.tr.service_label,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? context.tr.field_required
                            : null,
                      ),
                      _buildQuickServiceChips(),
                      hGap20,

                      // 5. Address
                      _buildFieldLabel(
                        context.tr.home_visit_address_label,
                        isRequired: true,
                      ),
                      hGap6,
                      CustomFormField(
                        controller: _addressController,
                        hint: context.tr.home_visit_address_label,
                        maxLines: 2,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? context.tr.field_required
                            : null,
                      ),
                      hGap20,

                      // 6. Visit Notes
                      _buildFieldLabel(context.tr.home_visit_notes_label),
                      hGap6,
                      CustomFormField(
                        controller: _notesController,
                        hint: context.tr.home_visit_notes_hint,
                        maxLines: 3,
                      ),
                      hGap32,

                      // Submit Button
                      BlocBuilder<NurseVisitsCubit, NurseVisitsState>(
                        builder: (context, state) {
                          final loading = state.maybeWhen(
                            scheduleVisitLoading: () => true,
                            orElse: () => false,
                          );
                          return SizedBox(
                            width: double.infinity,
                            height: 52.h,
                            child: ElevatedButton.icon(
                              onPressed: loading ? null : _submit,
                              icon: loading
                                  ? SizedBox(
                                      width: 18.w,
                                      height: 18.w,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.2,
                                        color:
                                            context.customColors.onBrandPrimary,
                                      ),
                                    )
                                  : Icon(
                                      Icons.check_circle_outline_rounded,
                                      color:
                                          context.customColors.onBrandPrimary,
                                      size: 20.sp,
                                    ),
                              label: Text(
                                context.tr.schedule_home_visit_button,
                                style: TextStyle(
                                  color: context.customColors.onBrandPrimary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15.sp,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    context.customColors.brandPrimary,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14.r),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label, {bool isRequired = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: context.customColors.textPrimary,
          ),
        ),
        if (isRequired)
          Padding(
            padding: EdgeInsets.only(left: 4.w),
            child: Text(
              '*',
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.danger,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPatientField() {
    if (_selectedPatient != null || _selectedPatientId != null) {
      return _buildSelectedPatientCard();
    }

    return FormField<int>(
      initialValue: _selectedPatientId,
      validator: (_) {
        if (_selectedPatientId == null &&
            _patientSearchController.text.trim().isEmpty) {
          return context.tr.home_visit_select_patient_required;
        }
        return null;
      },
      builder: (formFieldState) {
        final hasError =
            formFieldState.hasError || _patientValidationError != null;
        final errorText =
            formFieldState.errorText ?? _patientValidationError ?? '';

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: hasError
                      ? context.customColors.danger
                      : context.customColors.textMuted.withValues(alpha: 0.2),
                  width: hasError ? 1.5 : 1.0,
                ),
              ),
              child: TextFormField(
                controller: _patientSearchController,
                focusNode: _patientFocusNode,
                onChanged: (v) {
                  _onPatientSearchChanged(v);
                  if (hasError) {
                    setState(() => _patientValidationError = null);
                    formFieldState.didChange(null);
                  }
                },
                style: TextStyle(
                  fontSize: 14.sp,
                  color: context.customColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: context.tr.home_visit_select_patient,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: context.customColors.hintDisabled,
                  ),
                  prefixIcon: Icon(
                    Icons.person_search_rounded,
                    size: 20.sp,
                    color: context.customColors.textMuted,
                  ),
                  suffixIcon: _isSearchingPatient
                      ? Padding(
                          padding: EdgeInsets.all(12.r),
                          child: SizedBox(
                            width: 16.w,
                            height: 16.w,
                            child: const CupertinoActivityIndicator(),
                          ),
                        )
                      : (_patientSearchController.text.isNotEmpty
                          ? IconButton(
                              icon: Icon(
                                Icons.close_rounded,
                                size: 18.sp,
                                color: context.customColors.textMuted,
                              ),
                              onPressed: _clearSelectedPatient,
                            )
                          : null),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 14.h,
                  ),
                ),
              ),
            ),
            if (hasError && errorText.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(top: 6.h, left: 4.w),
                child: Text(
                  errorText,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.customColors.danger,
                  ),
                ),
              ),
            if (_patientSearchResults.isNotEmpty)
              _buildSearchResultsContainer(),
            if (!_isSearchingPatient &&
                _patientSearchController.text.trim().length >= 2 &&
                _patientSearchResults.isEmpty)
              _buildNoResultsContainer(),
          ],
        );
      },
    );
  }

  Widget _buildSelectedPatientCard() {
    final patientName =
        _selectedPatient?.fullName ?? _patientSearchController.text;
    final patientPhone = _selectedPatient?.phone;
    final patientAge = _selectedPatient?.age;
    final patientGender = _selectedPatient?.gender;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.customColors.brandPrimary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: context.customColors.brandPrimary.withValues(alpha: 0.4),
          width: 1.2,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22.r,
            backgroundColor:
                context.customColors.brandPrimary.withValues(alpha: 0.15),
            child: Icon(
              Icons.person_rounded,
              color: context.customColors.brandPrimary,
              size: 24.sp,
            ),
          ),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        patientName,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          color: context.customColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    wGap8,
                    Icon(
                      Icons.check_circle_rounded,
                      size: 16.sp,
                      color: context.customColors.brandPrimary,
                    ),
                  ],
                ),
                if (patientPhone != null ||
                    patientAge != null ||
                    patientGender != null)
                  Padding(
                    padding: EdgeInsets.only(top: 4.h),
                    child: Text(
                      [
                        if (patientPhone != null) patientPhone,
                        if (patientAge != null) '$patientAge yrs',
                        if (patientGender != null) patientGender,
                      ].join(' • '),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: context.customColors.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.close_rounded,
              color: context.customColors.textMuted,
              size: 20.sp,
            ),
            tooltip: context.tr.common_cancel,
            onPressed: _clearSelectedPatient,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResultsContainer() {
    return Container(
      margin: EdgeInsets.only(top: 6.h),
      constraints: BoxConstraints(maxHeight: 220.h),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: context.customColors.brandPrimary.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListView.separated(
        shrinkWrap: true,
        padding: EdgeInsets.symmetric(vertical: 4.h),
        itemCount: _patientSearchResults.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final patient = _patientSearchResults[index];
          return ListTile(
            dense: true,
            leading: CircleAvatar(
              radius: 16.r,
              backgroundColor:
                  context.customColors.brandPrimary.withValues(alpha: 0.1),
              child: Icon(
                Icons.person,
                size: 16.sp,
                color: context.customColors.brandPrimary,
              ),
            ),
            title: Text(
              patient.fullName ?? context.tr.patient,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textPrimary,
              ),
            ),
            subtitle: patient.phone != null ||
                    patient.age != null ||
                    patient.gender != null
                ? Text(
                    [
                      if (patient.phone != null) patient.phone!,
                      if (patient.age != null) '${patient.age} yrs',
                      if (patient.gender != null) patient.gender!,
                    ].join(' • '),
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textSecondary,
                    ),
                  )
                : null,
            trailing: Icon(
              Icons.add_circle_outline_rounded,
              color: context.customColors.brandPrimary,
              size: 20.sp,
            ),
            onTap: () => _selectPatient(patient),
          );
        },
      ),
    );
  }

  Widget _buildNoResultsContainer() {
    return Container(
      margin: EdgeInsets.only(top: 6.h),
      padding: EdgeInsets.all(12.r),
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.customColors.surfaceMuted,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 16.sp,
            color: context.customColors.textMuted,
          ),
          wGap8,
          Expanded(
            child: Text(
              context.tr.no_patients_found,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.customColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTapField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required VoidCallback onTap,
    String? Function(String?)? validator,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AbsorbPointer(
        child: CustomFormField(
          controller: controller,
          hint: hint,
          validator: validator,
          postIcon: Icon(
            icon,
            size: 20.sp,
            color: context.customColors.textMuted,
          ),
        ),
      ),
    );
  }

  Widget _buildQuickServiceChips() {
    final services = [
      'Wound Care',
      'IV Therapy',
      'Vitals Check',
      'Medication Admin',
      'Cannulation',
      'Post-op Follow-up',
    ];
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: services.map((srv) {
            final isSelected = _serviceController.text.trim() == srv;
            return Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: ActionChip(
                label: Text(srv),
                labelStyle: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: isSelected
                      ? context.customColors.onBrandPrimary
                      : context.customColors.textPrimary,
                ),
                backgroundColor: isSelected
                    ? context.customColors.brandPrimary
                    : context.customColors.surfaceMuted,
                side: BorderSide(
                  color: isSelected
                      ? context.customColors.brandPrimary
                      : context.customColors.textMuted.withValues(alpha: 0.15),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                onPressed: () {
                  setState(() {
                    _serviceController.text = srv;
                  });
                  _formKey.currentState?.validate();
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
