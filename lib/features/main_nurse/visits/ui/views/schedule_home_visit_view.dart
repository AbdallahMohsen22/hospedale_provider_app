import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/models/nurse_visit_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_state.dart';
import 'package:intl/intl.dart';

/// Backed by the real POST /nurse/visits/schedule endpoint.
class ScheduleHomeVisitView extends StatefulWidget {
  const ScheduleHomeVisitView({super.key});

  @override
  State<ScheduleHomeVisitView> createState() => _ScheduleHomeVisitViewState();
}

class _ScheduleHomeVisitViewState extends State<ScheduleHomeVisitView> {
  final _formKey = GlobalKey<FormState>();
  final _patientController = TextEditingController();
  final _patientFocusNode = FocusNode();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _serviceController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();
  int? _selectedPatientId;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  void dispose() {
    _patientController.dispose();
    _patientFocusNode.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _serviceController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = DateFormat('MM/dd/yyyy').format(picked);
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
        _timeController.text = picked.format(context);
      });
    }
  }

  void _submit() {
    if (_selectedPatientId == null) {
      AppHelper.showToast(
        context.tr.home_visit_select_patient_required,
        isError: true,
      );
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) return;

    context.read<NurseVisitsCubit>().scheduleVisit({
      'patient_id': _selectedPatientId,
      'patient_name': _patientController.text.trim(),
      'start_date': DateFormat('yyyy-MM-dd').format(_selectedDate!),
      'start_time': _timeController.text,
      'service_name': _serviceController.text.trim(),
      'address': _addressController.text.trim(),
      if (_notesController.text.trim().isNotEmpty)
        'visit_notes': _notesController.text.trim(),
    });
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
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: context.customColors.surface,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 12,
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
                        fontSize: 20.sp,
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
                    _buildFieldLabel(context.tr.home_visit_patient_label),
                    hGap6,
                    _buildPatientAutocomplete(),
                    hGap20,
                    _buildFieldLabel(context.tr.home_visit_date_label),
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
                    _buildFieldLabel(context.tr.home_visit_time_label),
                    hGap6,
                    _buildTapField(
                      controller: _timeController,
                      hint: context.tr.home_visit_time_hint,
                      icon: Icons.access_time_rounded,
                      onTap: _pickTime,
                      validator: (_) => _selectedTime == null
                          ? context.tr.home_visit_time_required
                          : null,
                    ),
                    hGap20,
                    _buildFieldLabel(context.tr.service_label),
                    hGap6,
                    CustomFormField(
                      controller: _serviceController,
                      hint: context.tr.service_label,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? context.tr.field_required
                          : null,
                    ),
                    hGap20,
                    _buildFieldLabel(context.tr.home_visit_address_label),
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
                    _buildFieldLabel(context.tr.home_visit_notes_label),
                    hGap6,
                    CustomFormField(
                      controller: _notesController,
                      hint: context.tr.home_visit_notes_hint,
                      maxLines: 3,
                    ),
                    hGap30,
                    BlocBuilder<NurseVisitsCubit, NurseVisitsState>(
                      builder: (context, state) {
                        final loading = state.maybeWhen(
                          scheduleVisitLoading: () => true,
                          orElse: () => false,
                        );
                        return SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: loading ? null : _submit,
                            icon: loading
                                ? SizedBox(
                                    width: 16.w,
                                    height: 16.w,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color:
                                          context.customColors.onBrandPrimary,
                                    ),
                                  )
                                : Icon(
                                    Icons.save_outlined,
                                    color: context.customColors.onBrandPrimary,
                                    size: 18.sp,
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
                              padding: EdgeInsets.symmetric(vertical: 16.h),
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
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w600,
        color: context.customColors.textSecondary,
      ),
    );
  }

  Widget _buildPatientAutocomplete() {
    return BlocBuilder<NurseVisitsCubit, NurseVisitsState>(
      buildWhen: (previous, current) => current.maybeMap(
        patientSearchSuccess: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final patients = state.maybeWhen(
          patientSearchSuccess: (patients) => patients,
          orElse: () => const <NursePatientSearchItem>[],
        );
        return FormField<int>(
          initialValue: _selectedPatientId,
          validator: (_) => _selectedPatientId == null
              ? context.tr.home_visit_select_patient_required
              : null,
          builder: (formFieldState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RawAutocomplete<NursePatientSearchItem>(
                  textEditingController: _patientController,
                  focusNode: _patientFocusNode,
                  optionsBuilder: (textEditingValue) {
                    if (textEditingValue.text.trim().length < 2) {
                      return const Iterable<NursePatientSearchItem>.empty();
                    }
                    context.read<NurseVisitsCubit>().searchPatients(
                      textEditingValue.text.trim(),
                    );
                    return patients;
                  },
                  displayStringForOption: (p) => p.fullName ?? '',
                  onSelected: (p) {
                    setState(() => _selectedPatientId = p.id);
                    formFieldState.didChange(p.id);
                  },
                  fieldViewBuilder:
                      (context, controller, focusNode, onFieldSubmitted) {
                        return TextFormField(
                          controller: controller,
                          focusNode: focusNode,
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
                              Icons.person_outline,
                              size: 20.sp,
                              color: context.customColors.textMuted,
                            ),
                            counter: const Offstage(),
                          ),
                          onChanged: (_) {
                            _selectedPatientId = null;
                            formFieldState.didChange(null);
                          },
                        );
                      },
                  optionsViewBuilder: (context, onSelected, options) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        elevation: 4,
                        borderRadius: BorderRadius.circular(12.r),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxHeight: 220.h),
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: options.length,
                            itemBuilder: (context, index) {
                              final option = options.elementAt(index);
                              return ListTile(
                                dense: true,
                                title: Text(
                                  option.fullName ?? context.tr.patient,
                                ),
                                subtitle: option.phone != null
                                    ? Text(option.phone!)
                                    : null,
                                onTap: () => onSelected(option),
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  },
                ),
                if (formFieldState.hasError)
                  Padding(
                    padding: EdgeInsets.only(top: 6.h, left: 4.w),
                    child: Text(
                      formFieldState.errorText ?? '',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: context.customColors.danger,
                      ),
                    ),
                  ),
              ],
            );
          },
        );
      },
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
}
