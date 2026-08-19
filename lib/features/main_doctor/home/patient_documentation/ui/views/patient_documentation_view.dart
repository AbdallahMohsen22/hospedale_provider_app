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
  final SignatureController _signatureController = SignatureController(
    penStrokeWidth: 2,
    penColor: const Color(0xFF13354E),
  );
  final _imagePicker = ImagePicker();
  bool _certified = false;

  Future<void> _pickAndUploadPhoto(ImageSource source) async {
    final image = await _imagePicker.pickImage(
      source: source,
      imageQuality: 85,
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
              leading: const Icon(
                Icons.photo_camera_outlined,
                color: Color(0xFF13354E),
              ),
              title: Text(context.tr.take_photo),
              onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(
                Icons.photo_library_outlined,
                color: Color(0xFF13354E),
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
    context.read<PatientDocumentationCubit>().getContext(widget.visitId);
    for (final c in [
      _bpController,
      _hrController,
      _spo2Controller,
      _tempController,
    ]) {
      c.addListener(() => setState(() {}));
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
          return const Scaffold(
            backgroundColor: Color(0xFFF8FAFC),
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF13354E)),
            ),
          );
        }
        if (ctx == null) return const SizedBox.shrink();
        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              context.tr.patient_documentation,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF13354E),
              ),
            ),
          ),
          body: ResponsiveScaffoldBody(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                Text(
                  '${context.tr.update_clinical_record_for} ${ctx.patientName} (${context.tr.dob_short}: ${ctx.dob})',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF64748B),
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
                          foregroundColor: const Color(0xFF13354E),
                          side: const BorderSide(color: Color(0xFFE2E8F0)),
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
                          backgroundColor: const Color(0xFF13354E),
                          disabledBackgroundColor: const Color(0xFFCBD5E1),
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
        );
      },
    );
  }

  void _submit(BuildContext context, {required bool isDraft}) {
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

  Widget _buildVitalsCard(PatientDocumentationContext ctx) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.monitor_heart_outlined,
                    color: Color(0xFF13354E),
                  ),
                  wGap8,
                  Text(
                    context.tr.biometric_vitals,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF13354E),
                    ),
                  ),
                ],
              ),
              Text(
                ctx.lastUpdatedLabel,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: const Color(0xFF94A3B8),
                ),
              ),
            ],
          ),
          hGap16,
          _vitalField(
            context.tr.blood_pressure_label.toUpperCase(),
            _bpController,
            'mmHg',
            '120/80',
          ),
          hGap12,
          _vitalField(
            context.tr.heart_rate_label.toUpperCase(),
            _hrController,
            'BPM',
            '72',
          ),
          hGap12,
          _vitalField(context.tr.oxygen_sat_short, _spo2Controller, '%', '98'),
          hGap12,
          _vitalField(context.tr.temp_short, _tempController, '°F', '98.6'),
          hGap16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.data_completeness,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
              Text(
                '${(_completeness * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF2563EB),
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
              backgroundColor: const Color(0xFFE2E8F0),
              color: const Color(0xFF2563EB),
            ),
          ),
        ],
      ),
    );
  }

  Widget _vitalField(
    String label,
    TextEditingController controller,
    String unit,
    String hint,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
                TextField(
                  controller: controller,
                  keyboardType: TextInputType.text,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF13354E),
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: const TextStyle(color: Color(0xFFCBD5E1)),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                  ),
                ),
              ],
            ),
          ),
          Text(
            unit,
            style: TextStyle(fontSize: 11.sp, color: const Color(0xFF94A3B8)),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaCard(PatientDocumentationContext ctx, bool isUploading) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.camera_alt_outlined, color: Color(0xFF13354E)),
              wGap8,
              Text(
                context.tr.media_label,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
                ),
              ),
              const Spacer(),
              if (ctx.photos.isNotEmpty)
                Text(
                  '${ctx.photos.length}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF94A3B8),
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
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: isUploading
                  ? Column(
                      children: [
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Color(0xFF13354E),
                          ),
                        ),
                        hGap6,
                        Text(
                          context.tr.uploading_label,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        const Icon(
                          Icons.add_a_photo_outlined,
                          color: Color(0xFF94A3B8),
                        ),
                        hGap6,
                        Text(
                          context.tr.upload_symptom_photo,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: const Color(0xFF64748B),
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
                            color: const Color(0xFFF1F5F9),
                            child: const Icon(
                              Icons.broken_image_outlined,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                          loadingBuilder: (context, child, progress) =>
                              progress == null
                              ? child
                              : Container(
                                  color: const Color(0xFFF1F5F9),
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
                          color: const Color(0xFFF1F5F9),
                          child: const Icon(
                            Icons.image_outlined,
                            color: Color(0xFF94A3B8),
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.assignment_outlined, color: Color(0xFF13354E)),
              wGap8,
              Text(
                context.tr.documentation_forms,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF13354E),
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
          Text(
            context.tr.lab_reports_findings,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF94A3B8),
            ),
          ),
          hGap10,
          ...ctx.reports.map(
            (r) => Container(
              margin: EdgeInsets.only(bottom: 8.h),
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.description_outlined,
                    color: Color(0xFF64748B),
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
                            color: const Color(0xFF13354E),
                          ),
                        ),
                        Text(
                          '${r.uploadedLabel} • ${r.sizeLabel}',
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.download_outlined,
                    color: Color(0xFF94A3B8),
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.upload_file_outlined, size: 16),
            label: Text(context.tr.upload_new_report),
            style: OutlinedButton.styleFrom(
              minimumSize: Size(double.infinity, 44.h),
              foregroundColor: const Color(0xFF64748B),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          hGap16,
          Text(
            context.tr.clinical_assessment_caps,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF94A3B8),
            ),
          ),
          hGap8,
          TextField(
            controller: _assessmentController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: context.tr.type_clinical_findings,
              filled: true,
              fillColor: const Color(0xFFF8FAFC),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide.none,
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
        backgroundColor: const Color(0xFF13354E),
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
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
                  color: const Color(0xFF13354E),
                ),
              ),
              TextButton(
                onPressed: () => _signatureController.clear(),
                child: Text(
                  context.tr.clear_pad,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF2563EB),
                  ),
                ),
              ),
            ],
          ),
          Container(
            height: 140.h,
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: const Color(0xFFE2E8F0)),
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
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Checkbox(
            value: _certified,
            onChanged: (v) => setState(() => _certified = v ?? false),
            activeColor: const Color(0xFF13354E),
          ),
          Expanded(
            child: Text(
              context.tr.certify_documentation_accurate,
              style: TextStyle(
                fontSize: 12.sp,
                color: const Color(0xFF1E3A5F),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
