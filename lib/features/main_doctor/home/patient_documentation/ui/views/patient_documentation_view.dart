import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/data/models/patient_documentation_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/logic/patient_documentation_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/logic/patient_documentation_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/ui/views/lab_test_request_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/logic/service_request_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/ui/views/radiology_request_view.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:image_picker/image_picker.dart';
import 'package:signature/signature.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PatientDocumentationView extends StatefulWidget {
  const PatientDocumentationView({required this.visitId, super.key});
  final int visitId;

  @override
  State<PatientDocumentationView> createState() =>
      _PatientDocumentationViewState();
}

class _PatientDocumentationViewState extends State<PatientDocumentationView> {
  final _bpController = TextEditingController();
  final _hrController = TextEditingController();
  final _spo2Controller = TextEditingController();
  final _tempController = TextEditingController();
  final _assessmentController = TextEditingController();
  final _bpFocus = FocusNode();
  final _hrFocus = FocusNode();
  final _spo2Focus = FocusNode();
  final _tempFocus = FocusNode();
  late SignatureController _signatureController;
  bool _signatureThemeApplied = false;
  final _imagePicker = ImagePicker();
  final _formKey = GlobalKey<FormState>();
  bool _certified = false;

  Future<void> _pickAndUploadPhoto(ImageSource source) async {
    final image = await _imagePicker.pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 70,
    );
    if (image == null || !mounted) return;
    context.read<PatientDocumentationCubit>().uploadPhoto(
      widget.visitId,
      File(image.path),
    );
  }

  Future<void> _showPhotoSourceSheet() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            hGap12,
            ListTile(
              leading: Icon(
                Icons.photo_camera_outlined,
                color: context.customColors.textPrimary,
              ),
              title: Text(context.tr.take_photo),
              onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
            ),
            ListTile(
              leading: Icon(
                Icons.photo_library_outlined,
                color: context.customColors.textPrimary,
              ),
              title: Text(context.tr.choose_from_gallery),
              onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
            ),
            hGap12,
          ],
        ),
      ),
    );
    if (source != null) await _pickAndUploadPhoto(source);
  }

  double get _completeness {
    var filled = 0;
    for (final c in [
      _bpController,
      _hrController,
      _spo2Controller,
      _tempController,
    ]) {
      if (c.text.trim().isNotEmpty) filled++;
    }
    return filled / 4;
  }

  @override
  void initState() {
    super.initState();
    // penColor needs context.customColors (Theme.of), which isn't available
    // yet in initState - construct with a placeholder and re-create with the
    // real theme-aware color in didChangeDependencies below.
    _signatureController = SignatureController(penStrokeWidth: 2);
    context.read<PatientDocumentationCubit>().getContext(widget.visitId);
    for (final c in [
      _bpController,
      _hrController,
      _spo2Controller,
      _tempController,
    ]) {
      c.addListener(() => setState(() {}));
    }
    for (final f in [_bpFocus, _hrFocus, _spo2Focus, _tempFocus]) {
      f.addListener(() => setState(() {}));
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_signatureThemeApplied) {
      _signatureThemeApplied = true;
      final placeholder = _signatureController;
      _signatureController = SignatureController(
        penStrokeWidth: 2,
        penColor: context.customColors.textPrimary,
      );
      placeholder.dispose();
    }
  }

  @override
  void dispose() {
    _bpController.dispose();
    _hrController.dispose();
    _spo2Controller.dispose();
    _tempController.dispose();
    _assessmentController.dispose();
    _signatureController.dispose();
    _bpFocus.dispose();
    _hrFocus.dispose();
    _spo2Focus.dispose();
    _tempFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PatientDocumentationCubit, PatientDocumentationState>(
      listenWhen: (p, c) => !p.submitted && c.submitted,
      listener: (context, state) {
        AppHelper.showToast(context.tr.documentation_submitted);
        Navigator.pop(context);
      },
      builder: (context, state) {
        final ctx = state.context;
        if (state.isLoading && ctx == null) {
          return Scaffold(
            backgroundColor: context.customColors.scaffoldBackground,
            appBar: AppBar(
              backgroundColor: context.customColors.surface,
              elevation: 0,
              leading: IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color: context.customColors.textPrimary,
                ),
                onPressed: () => Navigator.pop(context),
              ),
              title: Text(
                context.tr.patient_documentation,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
            ),
            body: ResponsiveScaffoldBody(
              child: ListView(
                padding: EdgeInsets.all(16.r),
                children: [_buildLoadingSkeleton(context)],
              ),
            ),
          );
        }
        if (ctx == null) return const SizedBox.shrink();
        return Scaffold(
          backgroundColor: context.customColors.scaffoldBackground,
          appBar: AppBar(
            backgroundColor: context.customColors.surface,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: context.customColors.textPrimary,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              context.tr.patient_documentation,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ),
          body: ResponsiveScaffoldBody(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: EdgeInsets.all(16.r),
                children: [
                  Text(
                    '${context.tr.update_clinical_record_for} ${ctx.patientName} (${context.tr.dob_short}: ${ctx.dob})',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textSecondary,
                    ),
                  ),
                  hGap20,
                  _buildVitalsCard(ctx),
                  hGap16,
                  _buildMediaCard(ctx, state.isUploadingPhoto),
                  hGap16,
                  _buildDocumentationCard(ctx),
                  hGap16,
                  _buildSignatureCard(),
                  hGap16,
                  _buildCertification(),
                  hGap16,
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: state.isSubmitting
                              ? null
                              : () => _submit(context, isDraft: true),
                          style: OutlinedButton.styleFrom(
                            minimumSize: Size(0, 54.h),
                            foregroundColor: context.customColors.textPrimary,
                            side: BorderSide(
                              color: context.customColors.borderStrong,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                          ),
                          child: Text(context.tr.save_as_draft),
                        ),
                      ),
                      wGap12,
                      Expanded(
                        child: ElevatedButton(
                          onPressed: !_certified || state.isSubmitting
                              ? null
                              : () => _submit(context, isDraft: false),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.customColors.brandPrimary,
                            disabledBackgroundColor:
                                context.customColors.hintDisabled,
                            foregroundColor: Colors.white,
                            minimumSize: Size(0, 54.h),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                          ),
                          child: state.isSubmitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(context.tr.submit_documentation),
                        ),
                      ),
                    ],
                  ),
                  hGap40,
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _submit(BuildContext context, {required bool isDraft}) {
    if (!(_formKey.currentState?.validate() ?? false)) {
      AppHelper.showToast(
        context.tr.please_fill_required_fields,
        isError: true,
      );
      return;
    }
    context.read<PatientDocumentationCubit>().submit(
      visitId: widget.visitId,
      vitals: {
        'bp': _bpController.text,
        'hr': _hrController.text,
        'spo2': _spo2Controller.text,
        'temp': _tempController.text,
      },
      clinicalAssessment: _assessmentController.text,
      isDraft: isDraft,
    );
  }

  Widget _buildLoadingSkeleton(BuildContext context) {
    Widget cardShell({required Widget child}) => Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: child,
    );

    return AppSkeletonizer(
      enabled: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Bone.text(words: 6),
          hGap20,
          // Vitals card skeleton
          cardShell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Bone.circle(size: 20.r),
                        wGap8,
                        const Bone.text(width: 140),
                      ],
                    ),
                    const Bone.text(width: 70),
                  ],
                ),
                hGap16,
                for (var i = 0; i < 4; i++) ...[
                  Bone(
                    width: double.infinity,
                    height: 48.h,
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  if (i != 3) hGap10,
                ],
                hGap16,
                Bone(
                  width: double.infinity,
                  height: 6.h,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ],
            ),
          ),
          hGap16,
          // Media card skeleton
          cardShell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Bone.circle(size: 20.r),
                    wGap8,
                    const Bone.text(width: 80),
                  ],
                ),
                hGap12,
                Bone(
                  width: double.infinity,
                  height: 80.h,
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ],
            ),
          ),
          hGap16,
          // Documentation card skeleton
          cardShell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Bone.circle(size: 20.r),
                    wGap8,
                    const Bone.text(width: 150),
                  ],
                ),
                hGap12,
                const Bone.button(width: double.infinity),
                hGap10,
                const Bone.button(width: double.infinity),
                hGap16,
                const Bone.text(width: 130),
                hGap8,
                Bone(
                  width: double.infinity,
                  height: 90.h,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ],
            ),
          ),
          hGap16,
          // Signature card skeleton
          cardShell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Bone.text(width: 160),
                    Bone.text(width: 60),
                  ],
                ),
                hGap12,
                Bone(
                  width: double.infinity,
                  height: 140.h,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ],
            ),
          ),
          hGap16,
          // Certification skeleton
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: context.customColors.accentBlueBg,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Bone.circle(size: 20.r),
                wGap8,
                const Expanded(child: Bone.text(words: 5)),
              ],
            ),
          ),
          hGap16,
          Row(
            children: [
              const Expanded(child: Bone.button(width: double.infinity)),
              wGap12,
              const Expanded(child: Bone.button(width: double.infinity)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVitalsCard(PatientDocumentationContext ctx) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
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
                    Icons.monitor_heart_outlined,
                    color: context.customColors.textPrimary,
                  ),
                  wGap8,
                  Text(
                    context.tr.biometric_vitals,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Text(
                ctx.lastUpdatedLabel,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: context.customColors.textMuted,
                ),
              ),
            ],
          ),
          hGap16,
          _vitalField(
            context.tr.blood_pressure_label.toUpperCase(),
            _bpController,
            _bpFocus,
            'mmHg',
            '120/80',
            Icons.favorite_border,
          ),
          hGap10,
          _vitalField(
            context.tr.heart_rate_label.toUpperCase(),
            _hrController,
            _hrFocus,
            'BPM',
            '72',
            Icons.monitor_heart_outlined,
            keyboardType: TextInputType.number,
          ),
          hGap10,
          _vitalField(
            context.tr.oxygen_sat_short,
            _spo2Controller,
            _spo2Focus,
            '%',
            '98',
            Icons.air_outlined,
            keyboardType: TextInputType.number,
          ),
          hGap10,
          _vitalField(
            context.tr.temp_short,
            _tempController,
            _tempFocus,
            '°F',
            '98.6',
            Icons.thermostat_outlined,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
          ),
          hGap16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.data_completeness,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: context.customColors.textSecondary,
                ),
              ),
              Text(
                '${(_completeness * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.accentBlue,
                ),
              ),
            ],
          ),
          hGap6,
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: LinearProgressIndicator(
              value: _completeness,
              minHeight: 6.h,
              backgroundColor: context.customColors.borderStrong,
              color: context.customColors.accentBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _vitalField(
    String label,
    TextEditingController controller,
    FocusNode focusNode,
    String unit,
    String hint,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    final isFocused = focusNode.hasFocus;
    final hasValue = controller.text.trim().isNotEmpty;
    final accentColor = isFocused
        ? context.customColors.accentBlue
        : hasValue
        ? context.customColors.textPrimary
        : context.customColors.textMuted;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isFocused
            ? context.customColors.surface
            : context.customColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isFocused
              ? context.customColors.accentBlue
              : context.customColors.borderStrong,
          width: isFocused ? 1.4 : 1,
        ),
        boxShadow: isFocused
            ? [
                BoxShadow(
                  color: context.customColors.accentBlue.withValues(
                    alpha: 0.10,
                  ),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 32.w,
            height: 32.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, size: 16.sp, color: accentColor),
          ),
          wGap10,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                    color: accentColor,
                  ),
                ),
                TextFormField(
                  controller: controller,
                  focusNode: focusNode,
                  keyboardType: keyboardType,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? context.tr.required_field
                      : null,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: TextStyle(
                      color: context.customColors.hintDisabled,
                      fontWeight: FontWeight.w600,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    errorStyle: TextStyle(fontSize: 9.sp, height: 0.7),
                    contentPadding: EdgeInsets.symmetric(vertical: 6.h),
                  ),
                ),
              ],
            ),
          ),
          wGap8,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: isFocused
                  ? context.customColors.accentBlueBg
                  : context.customColors.surfaceMuted,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              unit,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
                color: accentColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaCard(PatientDocumentationContext ctx, bool isUploading) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.camera_alt_outlined,
                color: context.customColors.textPrimary,
              ),
              wGap8,
              Text(
                context.tr.media_label,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              const Spacer(),
              if (ctx.photos.isNotEmpty)
                Text(
                  '${ctx.photos.length}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textMuted,
                  ),
                ),
            ],
          ),
          hGap12,
          InkWell(
            onTap: isUploading ? null : _showPhotoSourceSheet,
            borderRadius: BorderRadius.circular(14.r),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 24.h),
              decoration: BoxDecoration(
                color: context.customColors.scaffoldBackground,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: context.customColors.borderStrong),
              ),
              child: isUploading
                  ? Column(
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: context.customColors.brandPrimary,
                          ),
                        ),
                        hGap6,
                        Text(
                          context.tr.uploading_label,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: context.customColors.textSecondary,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        Icon(
                          Icons.add_a_photo_outlined,
                          color: context.customColors.textMuted,
                        ),
                        hGap6,
                        Text(
                          context.tr.upload_symptom_photo,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: context.customColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          if (ctx.photos.isNotEmpty) ...[
            hGap12,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8.w,
                mainAxisSpacing: 8.h,
              ),
              itemCount: ctx.photos.length,
              itemBuilder: (context, i) {
                final photo = ctx.photos[i];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: photo.url.isNotEmpty
                      ? Image.network(
                          photo.url,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: context.customColors.surfaceMuted,
                            child: Icon(
                              Icons.broken_image_outlined,
                              color: context.customColors.textMuted,
                            ),
                          ),
                          loadingBuilder: (context, child, progress) =>
                              progress == null
                              ? child
                              : Container(
                                  color: context.customColors.surfaceMuted,
                                  child: const Center(
                                    child: SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  ),
                                ),
                        )
                      : Container(
                          color: context.customColors.surfaceMuted,
                          child: Icon(
                            Icons.image_outlined,
                            color: context.customColors.textMuted,
                          ),
                        ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDocumentationCard(PatientDocumentationContext ctx) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.assignment_outlined,
                color: context.customColors.textPrimary,
              ),
              wGap8,
              Text(
                context.tr.documentation_forms,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
            ],
          ),
          hGap12,
          _actionButton(
            context.tr.request_lab_test,
            Icons.biotech_outlined,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider(
                    create: (_) => di<ServiceRequestCubit>(),
                    child: LabTestRequestView(
                      visitId: widget.visitId,
                      patientName: ctx.patientName,
                    ),
                  ),
                ),
              );
            },
          ),
          hGap10,
          _actionButton(context.tr.request_radiology, Icons.image_outlined, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (_) => di<ServiceRequestCubit>(),
                  child: RadiologyRequestView(
                    visitId: widget.visitId,
                    patientName: ctx.patientName,
                  ),
                ),
              ),
            );
          }),
          hGap16,
          /*Text(
            context.tr.lab_reports_findings,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textMuted,
            ),
          ),*/
          hGap10,
          ...ctx.reports.map(
            (r) => Container(
              margin: EdgeInsets.only(bottom: 8.h),
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: context.customColors.scaffoldBackground,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.description_outlined,
                    color: context.customColors.textSecondary,
                    size: 20,
                  ),
                  wGap10,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          r.fileName,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: context.customColors.textPrimary,
                          ),
                        ),
                        Text(
                          '${r.uploadedLabel} • ${r.sizeLabel}',
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: context.customColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.download_outlined,
                    color: context.customColors.textMuted,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
          /*OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.upload_file_outlined, size: 16),
            label: Text(context.tr.upload_new_report),
            style: OutlinedButton.styleFrom(
              minimumSize: Size(double.infinity, 44.h),
              foregroundColor: context.customColors.textSecondary,
              side: BorderSide(color: context.customColors.borderStrong),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          hGap16,*/
          Text(
            context.tr.clinical_assessment_caps,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textMuted,
            ),
          ),
          hGap8,
          TextFormField(
            controller: _assessmentController,
            maxLines: 4,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (v) => (v == null || v.trim().isEmpty)
                ? context.tr.required_field
                : null,
            decoration: InputDecoration(
              hintText: context.tr.type_clinical_findings,
              filled: true,
              fillColor: context.customColors.scaffoldBackground,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide.none,
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: context.customColors.dangerStrong,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: context.customColors.dangerStrong,
                  width: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(String label, IconData icon, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: context.customColors.brandPrimary,
        foregroundColor: Colors.white,
        minimumSize: Size(double.infinity, 48.h),
        alignment: Alignment.centerLeft,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }

  Widget _buildSignatureCard() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.provider_digital_signature,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              TextButton(
                onPressed: () => _signatureController.clear(),
                child: Text(
                  context.tr.clear_pad,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.customColors.accentBlue,
                  ),
                ),
              ),
            ],
          ),
          Container(
            height: 140.h,
            decoration: BoxDecoration(
              color: context.customColors.scaffoldBackground,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: context.customColors.borderStrong),
            ),
            child: Signature(
              controller: _signatureController,
              backgroundColor: Colors.transparent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCertification() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.accentBlueBg,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Checkbox(
            value: _certified,
            onChanged: (v) => setState(() => _certified = v ?? false),
            activeColor: context.customColors.brandPrimary,
          ),
          Expanded(
            child: Text(
              context.tr.certify_documentation_accurate,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.customColors.textPrimary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
