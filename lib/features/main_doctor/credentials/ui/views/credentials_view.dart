import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/credentials/data/models/credential_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/credentials/logic/credentials_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/credentials/logic/credentials_state.dart';

class CredentialsView extends StatefulWidget {
  const CredentialsView({super.key});

  @override
  State<CredentialsView> createState() => _CredentialsViewState();
}

class _CredentialsViewState extends State<CredentialsView> {
  @override
  void initState() {
    super.initState();
    context.read<CredentialsCubit>().getCredentials();
  }

  Future<void> _pickDocument() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png'],
    );
    final path = result?.files.single.path;
    final name = result?.files.single.name;
    if (path != null && name != null && mounted) {
      context.read<CredentialsCubit>().uploadDocument(File(path), name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.credentials_title,
          style: TextStyle(
            fontSize: 17.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<CredentialsCubit, CredentialsState>(
        builder: (context, state) {
          final data = state.data;
          if (state.isLoading && data == null) {
            return _buildCredentialsSkeleton(context);
          }
          if (data == null) return const SizedBox.shrink();
          return ResponsiveScaffoldBody(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                Text(
                  context.tr.professional_credentials,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                hGap6,
                Text(
                  context.tr.credentials_subtitle,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: context.customColors.textSecondary,
                  ),
                ),
                hGap24,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.tr.active_documents,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    Text(
                      '${data.documents.length} ${context.tr.total_caps}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: context.customColors.textMuted,
                      ),
                    ),
                  ],
                ),
                hGap12,
                ...data.documents.map(_buildDocumentCard),
                hGap16,
                InkWell(
                  onTap: state.isUploading ? null : _pickDocument,
                  borderRadius: BorderRadius.circular(16.r),
                  child: DottedContainer(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 28.h),
                      child: Column(
                        children: [
                          state.isUploading
                              ? CircularProgressIndicator(
                                  color: context.customColors.brandPrimary,
                                )
                              : Icon(
                                  Icons.upload_file_outlined,
                                  color: context.customColors.textMuted,
                                  size: 28,
                                ),
                          hGap8,
                          Text(
                            context.tr.upload_new_document,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                              color: context.customColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                hGap24,
                Text(
                  context.tr.verification_history,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                hGap16,
                _buildHistoryTimeline(data.history),
                hGap100,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCredentialsSkeleton(BuildContext context) {
    const placeholder = CredentialsData(
      documents: [
        CredentialDocument(
          id: '1',
          title: 'Medical License',
          status: 'verified',
          expiresLabel: 'Expires: 01/01/2030',
        ),
        CredentialDocument(
          id: '2',
          title: 'Malpractice Insurance',
          status: 'pending',
        ),
      ],
      history: [
        VerificationEvent(title: 'Document submitted', date: '01/01/2026'),
        VerificationEvent(title: 'Verification complete', date: '02/01/2026'),
      ],
    );
    return ResponsiveScaffoldBody(
      child: AppSkeletonizer(
        enabled: true,
        child: ListView(
          padding: EdgeInsets.all(16.r),
          children: [
            Text(
              context.tr.professional_credentials,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            hGap6,
            Text(
              context.tr.credentials_subtitle,
              style: TextStyle(
                fontSize: 13.sp,
                color: context.customColors.textSecondary,
              ),
            ),
            hGap24,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.tr.active_documents,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  '${placeholder.documents.length} ${context.tr.total_caps}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              ],
            ),
            hGap12,
            ...placeholder.documents.map(_buildDocumentCard),
            hGap16,
            DottedContainer(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 28.h),
                child: Column(
                  children: [
                    Icon(
                      Icons.upload_file_outlined,
                      color: context.customColors.textMuted,
                      size: 28,
                    ),
                    hGap8,
                    Text(
                      context.tr.upload_new_document,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                        color: context.customColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            hGap24,
            Text(
              context.tr.verification_history,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            hGap16,
            _buildHistoryTimeline(placeholder.history),
            hGap100,
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentCard(CredentialDocument doc) {
    final palette = switch (doc.status) {
      'verified' => (
        context.customColors.successBg,
        context.customColors.success,
        context.tr.verified_label,
      ),
      'expiring' => (
        context.customColors.dangerBg,
        context.customColors.dangerStrong,
        context.tr.expiring_soon,
      ),
      _ => (
        context.customColors.surfaceMuted,
        context.customColors.textSecondary,
        context.tr.pending_label,
      ),
    };
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: context.customColors.accentBlueBg,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              Icons.badge_outlined,
              color: context.customColors.accentBlue,
            ),
          ),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doc.title,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                if (doc.expiresLabel != null)
                  Text(
                    doc.expiresLabel!,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textMuted,
                    ),
                  )
                else
                  Text(
                    context.tr.awaiting_verification,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: palette.$1,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              palette.$3,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w800,
                color: palette.$2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryTimeline(List<VerificationEvent> events) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < events.length; i++)
            _buildTimelineRow(events[i], isLast: i == events.length - 1),
        ],
      ),
    );
  }

  Widget _buildTimelineRow(VerificationEvent event, {required bool isLast}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 8,
                height: 8,
                margin: EdgeInsets.only(top: 5.h),
                decoration: BoxDecoration(
                  color: context.customColors.brandPrimary,
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1.5,
                    color: context.customColors.borderStrong,
                  ),
                ),
            ],
          ),
          wGap12,
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  Text(
                    event.date,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                  if (event.detail != null) ...[
                    hGap4,
                    Text(
                      '"${event.detail}"',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontStyle: FontStyle.italic,
                        color: context.customColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DottedContainer extends StatelessWidget {
  const DottedContainer({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.borderStrong),
      ),
      child: child,
    );
  }
}
