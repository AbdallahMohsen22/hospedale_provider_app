import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/medical_files_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/medical_files_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/medical_files_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:dotted_border/dotted_border.dart';

class MedicalFilesView extends StatefulWidget {
  const MedicalFilesView({super.key});

  @override
  State<MedicalFilesView> createState() => _MedicalFilesViewState();
}

class _MedicalFilesViewState extends State<MedicalFilesView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.medical_files,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF13354E),
        onPressed: () => _showUploadBottomSheet(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: BlocConsumer<MedicalFilesCubit, MedicalFilesState>(
        listener: (context, state) {
          state.whenOrNull(
            uploadSuccess: (uploadedFile) {
              AppHelper.showToast(context.tr.medical_file_uploaded_success);
              context.read<MedicalFilesCubit>().getMedicalFiles();
            },
            error: (message) {
              AppHelper.showToast(message, isError: true);
            },
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const Center(child: CircularProgressIndicator()),
            success: (files) {
              if (files.isEmpty) {
                return _buildEmptyState(context);
              }
              return _buildFileList(files);
            },
            error: (message) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 48),
                  hGap16,
                  Text(
                    message,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  hGap16,
                  ElevatedButton(
                    onPressed: () =>
                        context.read<MedicalFilesCubit>().getMedicalFiles(),
                    child: Text(context.tr.retry),
                  ),
                ],
              ),
            ),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.r),
              decoration: const BoxDecoration(
                color: Color(0xFFF1F5F9),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.folder_open,
                size: 64.sp,
                color: const Color(0xFF94A3B8),
              ),
            ),
            hGap24,
            Text(
              context.tr.no_medical_files_found,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF13354E),
              ),
            ),
            hGap8,
            Text(
              context.tr.add_locations_desc,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: const Color(0xFF64748B),
              ),
            ),
            hGap24,
            CustomButton(
              label: context.tr.upload_medical_file,
              textStyle: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
              ),
              onPressed: () => _showUploadBottomSheet(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFileList(List<MedicalFileData> files) {
    return ListView.separated(
      padding: EdgeInsets.all(16.r),
      itemCount: files.length,
      separatorBuilder: (context, index) => hGap12,
      itemBuilder: (context, index) {
        final file = files[index];
        var uploadDate = '';
        try {
          if (file.uploadedAt != null) {
            uploadDate = DateFormat(
              'dd MMM yyyy',
            ).format(DateTime.parse(file.uploadedAt!));
          }
        } catch (_) {}

        IconData categoryIcon = Icons.description;
        Color categoryColor = const Color(0xFF13354E);

        if (file.category == 'lab_result') {
          categoryIcon = Icons.science_outlined;
          categoryColor = Colors.purple;
        } else if (file.category == 'prescription') {
          categoryIcon = Icons.receipt_long_outlined;
          categoryColor = Colors.teal;
        }

        return Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: const Color(0xFFE2E8F0)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: categoryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(categoryIcon, color: categoryColor, size: 24.sp),
              ),
              wGap16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      file.title ?? '',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF13354E),
                      ),
                    ),
                    hGap4,
                    Text(
                      file.category == 'lab_result'
                          ? context.tr.lab_result
                          : file.category == 'prescription'
                          ? context.tr.prescription
                          : context.tr.other,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: categoryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (file.description != null &&
                        file.description!.isNotEmpty) ...[
                      hGap4,
                      Text(
                        file.description!,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ],
                    hGap8,
                    Row(
                      children: [
                        if (file.fileSize != null) ...[
                          Text(
                            context.tr.file_size_label(file.fileSize!),
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: const Color(0xFF94A3B8),
                            ),
                          ),
                          wGap12,
                        ],
                        Text(
                          context.tr.uploaded_at_label(uploadDate),
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (file.fileUrl != null)
                IconButton(
                  icon: const Icon(Icons.open_in_new, color: Color(0xFF64748B)),
                  onPressed: () => _launchURL(file.fileUrl!),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      AppHelper.showToast("Could not open file URL", isError: true);
    }
  }

  void _showUploadBottomSheet(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final titleController = TextEditingController();
    final descController = TextEditingController();
    String? selectedImagePath;
    String? selectedImageName;
    String? selectedCategory;
    final medicalCubit = context.read<MedicalFilesCubit>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (sheetContext) {
        return BlocProvider.value(
          value: medicalCubit,
          child: StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  top: 24.h,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
                ),
                child: Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              context.tr.upload_medical_file,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF13354E),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ],
                        ),
                        hGap16,
                        GestureDetector(
                          onTap: () async {
                            final picker = ImagePicker();
                            final image = await picker.pickImage(
                              source: ImageSource.gallery,
                            );
                            if (image != null) {
                              setState(() {
                                selectedImagePath = image.path;
                                selectedImageName = image.name;
                              });
                            }
                          },
                          child: DottedBorder(
                            options: RoundedRectDottedBorderOptions(
                              radius: Radius.circular(16.r),
                              color: const Color(0xFFCBD5E1),
                              strokeWidth: 1.5,
                              dashPattern: const [6, 4],
                            ),
                            child: Container(
                              width: double.infinity,
                              height: 120.h,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: selectedImagePath == null
                                  ? Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.cloud_upload_outlined,
                                          size: 32.sp,
                                          color: const Color(0xFF64748B),
                                        ),
                                        hGap8,
                                        Text(
                                          context.tr.select_document_file,
                                          style: TextStyle(
                                            fontSize: 13.sp,
                                            color: const Color(0xFF64748B),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    )
                                  : Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.insert_drive_file,
                                          size: 32.sp,
                                          color: const Color(0xFF13354E),
                                        ),
                                        hGap8,
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 16.w,
                                          ),
                                          child: Text(
                                            selectedImageName ?? '',
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 13.sp,
                                              color: const Color(0xFF13354E),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        hGap4,
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              selectedImagePath = null;
                                              selectedImageName = null;
                                            });
                                          },
                                          child: Text(
                                            context.tr.delete,
                                            style: const TextStyle(
                                              color: Colors.red,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        ),
                        hGap16,
                        CustomFormField(
                          controller: titleController,
                          hint: context.tr.medical_file_title,
                          preIcon: const Icon(Icons.title),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return context.tr.title_required;
                            }
                            return null;
                          },
                        ),
                        hGap16,
                        DropdownButtonFormField<String>(
                          value: selectedCategory,
                          hint: Text(context.tr.select_category),
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.category_outlined),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16.r),
                              borderSide: const BorderSide(
                                color: Color(0xFFE2E8F0),
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16.r),
                              borderSide: const BorderSide(
                                color: Color(0xFFE2E8F0),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16.r),
                              borderSide: const BorderSide(
                                color: Color(0xFF13354E),
                                width: 1.5,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 16.h,
                            ),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'lab_result',
                              child: Text(context.tr.lab_result),
                            ),
                            DropdownMenuItem(
                              value: 'prescription',
                              child: Text(context.tr.prescription),
                            ),
                            DropdownMenuItem(
                              value: 'other',
                              child: Text(context.tr.other),
                            ),
                          ],
                          validator: (value) {
                            if (value == null) {
                              return context.tr.category_required;
                            }
                            return null;
                          },
                          onChanged: (value) {
                            selectedCategory = value;
                          },
                        ),
                        hGap16,
                        CustomFormField(
                          controller: descController,
                          hint: context.tr.medical_file_description,
                          preIcon: const Icon(Icons.description_outlined),
                          maxLines: 3,
                        ),
                        hGap24,
                        BlocBuilder<MedicalFilesCubit, MedicalFilesState>(
                          builder: (blocContext, state) {
                            final isSubmitting = state is Loading;
                            return SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: isSubmitting
                                    ? null
                                    : () {
                                        if (selectedImagePath == null) {
                                          AppHelper.showToast(
                                            context.tr.file_required,
                                            isError: true,
                                          );
                                          return;
                                        }
                                        if (formKey.currentState!.validate()) {
                                          medicalCubit.uploadMedicalFile(
                                            file: File(selectedImagePath!),
                                            title: titleController.text.trim(),
                                            category: selectedCategory!,
                                            description: descController.text
                                                .trim(),
                                          );
                                          Navigator.pop(context);
                                        }
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF13354E),
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(vertical: 16.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16.r),
                                  ),
                                ),
                                child: isSubmitting
                                    ? SizedBox(
                                        height: 20.h,
                                        width: 20.h,
                                        child: const CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Text(
                                        context.tr.upload,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w800,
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
              );
            },
          ),
        );
      },
    );
  }
}
