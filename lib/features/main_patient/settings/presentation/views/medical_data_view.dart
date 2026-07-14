import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/medical_data_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/medical_data_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/medical_data_state.dart';

class MedicalDataView extends StatelessWidget {
  const MedicalDataView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.medical_data_title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryColor,
          ),
        ),
      ),
      body: BlocBuilder<MedicalDataCubit, MedicalDataState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (message) => Center(child: Text(message)),
            success: (response) {
              final dataList = response.data ?? [];
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    hGap16,
                    ...dataList.map(
                      (data) => Column(
                        children: [
                          _buildMedicalDataCard(context, data),
                          hGap16,
                        ],
                      ),
                    ),
                    /*hGap16,
                    _buildDoctorNote(),*/
                    hGap32,
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddMedicalDataBottomSheet(context),
        backgroundColor: const Color(0xFF13354E),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }

  void _showAddMedicalDataBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<MedicalDataCubit>(),
        child: const _AddMedicalDataBottomSheet(),
      ),
    );
  }

  Widget _buildMedicalDataCard(BuildContext context, MedicalData data) {
    final mapping = _getMapping(data.name ?? "");
    final String status = data.status ?? 'normal';
    final Color badgeColor;
    final String badgeText;
    switch (status.toLowerCase()) {
      case 'low':
        badgeColor = const Color(0xFF3B82F6);
        badgeText = context.tr.low_label;
        break;
      case 'high':
        badgeColor = const Color(0xFFEF4444);
        badgeText = context.tr.high_label;
        break;
      case 'normal':
      default:
        badgeColor = const Color(0xFF10B981);
        badgeText = context.tr.normal_label;
        break;
    }

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: mapping.backgroundColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  mapping.icon,
                  color: mapping.iconColor,
                  size: 20.sp,
                ),
              ),
              wGap16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.name ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFF64748B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      data.value != null
                          ? "${data.value} ${data.unit ?? ''}".trim()
                          : (data.normal ?? ""),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    color: badgeColor,
                  ),
                ),
              ),
            ],
          ),
          hGap12,
          const Divider(color: Colors.white, thickness: 1),
          hGap12,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: _buildRangeInfo(
                  context.tr.high_label,
                  data.high ?? "N/A",
                  const Color(0xFFEF4444),
                ),
              ),
              wGap12,
              Expanded(
                flex: 3,
                child: _buildRangeInfo(
                  context.tr.low_label,
                  data.low ?? "N/A",
                  const Color(0xFF3B82F6),
                ),
              ),
              wGap12,
              Expanded(
                flex: 2,
                child: _buildRangeInfo(
                  context.tr.unit_label,
                  data.unit ?? "",
                  const Color(0xFF64748B),
                ),
              ),
            ],
          ),
          if (data.recordedAt != null) ...[
            hGap12,
            const Divider(color: Colors.white, thickness: 1),
            hGap8,
            Align(
              alignment: isEnglish()
                  ? Alignment.bottomRight
                  : Alignment.bottomLeft,
              child: Text(
                parseApiDateTime(
                      data.recordedAt,
                    )?.stringFormat(DateFormatType.shortDateTime) ??
                    data.recordedAt!,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: const Color(0xFF94A3B8),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRangeInfo(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 10.sp,
            color: const Color(0xFF64748B),
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }

  _MedicalDataMapping _getMapping(String name) {
    name = name.toLowerCase();
    if (name.contains("pressure")) {
      return _MedicalDataMapping(
        icon: Icons.favorite_border,
        iconColor: AppColors.primaryColor,
        backgroundColor: const Color(0xFFF1F5F9),
      );
    } else if (name.contains("sugar") || name.contains("glucose")) {
      return _MedicalDataMapping(
        icon: Icons.bloodtype_outlined,
        iconColor: const Color(0xFFEF4444),
        backgroundColor: const Color(0xFFFEF2F2),
      );
    } else if (name.contains("oxygen") || name.contains("spo2")) {
      return _MedicalDataMapping(
        icon: Icons.bolt,
        iconColor: AppColors.primaryColor,
        backgroundColor: const Color(0xFFF1F5F9),
      );
    } else if (name.contains("heart") || name.contains("bpm")) {
      return _MedicalDataMapping(
        icon: Icons.music_note_outlined,
        iconColor: AppColors.primaryColor,
        backgroundColor: const Color(0xFFF1F5F9),
      );
    } else if (name.contains("temp")) {
      return _MedicalDataMapping(
        icon: Icons.thermostat,
        iconColor: const Color(0xFFF59E0B),
        backgroundColor: const Color(0xFFFFFBEB),
      );
    } else if (name.contains("bmi") ||
        name.contains("weight") ||
        name.contains("height")) {
      return _MedicalDataMapping(
        icon: Icons.monitor_weight_outlined,
        iconColor: const Color(0xFF8B5CF6),
        backgroundColor: const Color(0xFFF5F3FF),
      );
    }
    return _MedicalDataMapping(
      icon: Icons.analytics_outlined,
      iconColor: AppColors.primaryColor,
      backgroundColor: const Color(0xFFF1F5F9),
    );
  }

  Widget _buildDoctorNote() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24.r,
                backgroundColor: const Color(0xFFE2E8F0),
                child: Icon(
                  Icons.person,
                  color: const Color(0xFF64748B),
                  size: 24.sp,
                ),
              ),
              wGap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Dr Yahya",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    Text(
                      "Senior Endocrinologist",
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.chat_bubble_outline,
                  color: Color(0xFF13354E),
                ),
                onPressed: () {},
              ),
            ],
          ),
          hGap16,
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Text(
              "\"Don't worry about the blood sugar reading being slightly elevated (180). We'll adjust your evening medication. Keep monitoring and stay hydrated.\"",
              style: TextStyle(
                fontSize: 12.sp,
                color: const Color(0xFF64748B),
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MedicalDataMapping {
  _MedicalDataMapping({
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
  });
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
}

class _AddMedicalDataBottomSheet extends StatefulWidget {
  const _AddMedicalDataBottomSheet();

  @override
  State<_AddMedicalDataBottomSheet> createState() =>
      __AddMedicalDataBottomSheetState();
}

class __AddMedicalDataBottomSheetState
    extends State<_AddMedicalDataBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _tempController = TextEditingController();
  final _bpSystolicController = TextEditingController();
  final _bpDiastolicController = TextEditingController();
  final _heartRateController = TextEditingController();
  final _spo2Controller = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _glucoseController = TextEditingController();
  final _notesController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _tempController.dispose();
    _bpSystolicController.dispose();
    _bpDiastolicController.dispose();
    _heartRateController.dispose();
    _spo2Controller.dispose();
    _weightController.dispose();
    _heightController.dispose();
    _glucoseController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEn = isEnglish();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.only(
        top: 8.h,
        left: 20.w,
        right: 20.w,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            margin: EdgeInsets.symmetric(vertical: 12.h),
            decoration: BoxDecoration(
              color: const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isEn ? 'Add Medical Data' : 'إضافة بيانات طبية',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryColor,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          hGap12,
          Flexible(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildField(
                            label: context.tr.temperature,
                            hint: context.tr.temp_hint,
                            controller: _tempController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            validator: _numberValidator(context.tr.temperature),
                          ),
                        ),
                        wGap12,
                        Expanded(
                          child: _buildField(
                            label: context.tr.heart_rate_label,
                            hint: context.tr.heart_rate_hint,
                            controller: _heartRateController,
                            keyboardType: TextInputType.number,
                            validator: _numberValidator(
                              context.tr.heart_rate_label,
                            ),
                          ),
                        ),
                      ],
                    ),
                    hGap12,
                    Row(
                      children: [
                        Expanded(
                          child: _buildField(
                            label: isEn ? "BP Systolic" : "الانقباضي",
                            hint: context.tr.bp_systolic_hint,
                            controller: _bpSystolicController,
                            keyboardType: TextInputType.number,
                            validator: _numberValidator(
                              isEn ? "BP Systolic" : "الانقباضي",
                            ),
                          ),
                        ),
                        wGap12,
                        Expanded(
                          child: _buildField(
                            label: isEn ? "BP Diastolic" : "الانبساطي",
                            hint: context.tr.bp_diastolic_hint,
                            controller: _bpDiastolicController,
                            keyboardType: TextInputType.number,
                            validator: _numberValidator(
                              isEn ? "BP Diastolic" : "الانبساطي",
                            ),
                          ),
                        ),
                      ],
                    ),
                    hGap12,
                    Row(
                      children: [
                        Expanded(
                          child: _buildField(
                            label: context.tr.spo2_label,
                            hint: context.tr.spo2_hint,
                            controller: _spo2Controller,
                            keyboardType: TextInputType.number,
                            validator: _numberValidator(context.tr.spo2_label),
                          ),
                        ),
                        wGap12,
                        Expanded(
                          child: _buildField(
                            label: context.tr.blood_glucose,
                            hint: context.tr.glucose_hint,
                            controller: _glucoseController,
                            keyboardType: TextInputType.number,
                            validator: _numberValidator(
                              context.tr.blood_glucose,
                            ),
                          ),
                        ),
                      ],
                    ),
                    hGap12,
                    Row(
                      children: [
                        Expanded(
                          child: _buildField(
                            label: context.tr.weight_label,
                            hint: context.tr.weight_hint,
                            controller: _weightController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            validator: _numberValidator(
                              context.tr.weight_label,
                            ),
                          ),
                        ),
                        wGap12,
                        Expanded(
                          child: _buildField(
                            label: isEn ? "Height (cm)" : "الطول (سم)",
                            hint: isEn ? "e.g. 175" : "مثال: 175",
                            controller: _heightController,
                            keyboardType: TextInputType.number,
                            validator: _numberValidator(
                              isEn ? "Height" : "الطول",
                            ),
                          ),
                        ),
                      ],
                    ),
                    hGap12,
                    Text(
                      context.tr.clinical_notes,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF13354E),
                      ),
                    ),
                    hGap6,
                    TextFormField(
                      controller: _notesController,
                      maxLines: 3,
                      decoration: _inputDecoration(
                        hint: context.tr.notes_hint,
                      ),
                      style: TextStyle(fontSize: 14.sp),
                    ),
                    hGap20,
                    ElevatedButton(
                      onPressed: _isLoading ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 50.h),
                        backgroundColor: const Color(0xFF13354E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              isEn ? 'Submit' : 'تقديم',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required TextInputType keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF13354E),
          ),
        ),
        hGap6,
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          decoration: _inputDecoration(hint: hint),
          style: TextStyle(fontSize: 14.sp),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({required String hint}) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      hintText: hint,
      hintStyle: TextStyle(
        color: const Color(0xFF94A3B8),
        fontSize: 12.sp,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: Color(0xFF13354E), width: 1.5),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
    );
  }

  String? Function(String?) _numberValidator(String fieldName) {
    return (value) {
      if (value == null || value.trim().isEmpty) {
        return isEnglish() ? '$fieldName is required' : 'حقل $fieldName مطلوب';
      }
      final numVal = num.tryParse(value.trim());
      if (numVal == null) {
        return isEnglish() ? 'Enter a valid number' : 'أدخل رقماً صالحاً';
      }
      if (numVal <= 0) {
        return isEnglish() ? 'Must be greater than 0' : 'يجب أن يكون أكبر من 0';
      }
      return null;
    };
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final tempC = double.tryParse(_tempController.text.trim()) ?? 30.0;
    final bpSystolic = int.tryParse(_bpSystolicController.text.trim()) ?? 120;
    final bpDiastolic = int.tryParse(_bpDiastolicController.text.trim()) ?? 80;
    final heartRate = int.tryParse(_heartRateController.text.trim()) ?? 75;
    final spo2 = int.tryParse(_spo2Controller.text.trim()) ?? 98;
    final weightKg = double.tryParse(_weightController.text.trim()) ?? 75.0;
    final height = int.tryParse(_heightController.text.trim()) ?? 175;
    final glucoseMgdl = int.tryParse(_glucoseController.text.trim()) ?? 95;
    final notes = _notesController.text.trim().isEmpty
        ? "فحص طبي ذاتي"
        : _notesController.text.trim();

    final errorMessage = await context.read<MedicalDataCubit>().addMedicalData(
      tempC: tempC,
      bpSystolic: bpSystolic,
      bpDiastolic: bpDiastolic,
      heartRate: heartRate,
      spo2: spo2,
      weightKg: weightKg,
      height: height,
      glucoseMgdl: glucoseMgdl,
      clinicalNotes: notes,
    );

    if (mounted) {
      setState(() => _isLoading = false);
      if (errorMessage == null) {
        AppHelper.showToast(
          isEnglish()
              ? 'Medical data recorded successfully'
              : 'تم تسجيل البيانات الطبية بنجاح',
        );
        Navigator.pop(context);
      } else {
        AppHelper.showToast(
          errorMessage,
          isError: true,
        );
      }
    }
  }
}
