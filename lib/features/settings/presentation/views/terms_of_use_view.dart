import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class TermsOfUseView extends StatefulWidget {
  const TermsOfUseView({super.key});

  @override
  State<TermsOfUseView> createState() => _TermsOfUseViewState();
}

class _TermsOfUseViewState extends State<TermsOfUseView> {
  final List<bool> _isOpen = [true, false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.surface,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            hGap16,
            _buildExpandableSection(
              context: context,
              index: 0,
              title: context.tr.medical_disclaimer_title,
              content: context.tr.medical_disclaimer_content,
            ),
            _buildExpandableSection(
              context: context,
              index: 1,
              title: context.tr.privacy_security_title,
              content: context.tr.privacy_security_content,
            ),
            _buildExpandableSection(
              context: context,
              index: 2,
              title: context.tr.telehealth_consent_title,
              content: context.tr.telehealth_consent_content,
            ),
            _buildExpandableSection(
              context: context,
              index: 3,
              title: context.tr.user_resp_title,
              content: context.tr.user_resp_content,
            ),
            _buildExpandableSection(
              context: context,
              index: 4,
              title: context.tr.liability_indemnity_title,
              content: context.tr.liability_indemnity_content,
            ),
            /*hGap24,
            _buildAcceptanceSection(),
            hGap24,*/
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: context.customColors.surface,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        context.tr.legal_agreements,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w800,
          color: context.customColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          "assets/images/legal_agreements.png",
          fit: BoxFit.contain,
        ),
        hGap16,
        Text(
          context.tr.terms_of_service,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w900,
            color: context.customColors.textPrimary,
          ),
        ),
        hGap8,
        Text(
          context.tr.last_updated_legal,
          style: TextStyle(
            fontSize: 11.sp,
            color: context.customColors.textMuted,
          ),
        ),
        hGap16,
        Text(
          context.tr.welcome_legal,
          style: TextStyle(
            fontSize: 13.sp,
            color: context.customColors.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildExpandableSection({
    required BuildContext context,
    required int index,
    required String title,
    required String content,
  }) {
    final isOpen = _isOpen[index];
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: isOpen
            ? context.customColors.scaffoldBackground
            : context.customColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isOpen
              ? context.customColors.brandPrimary
              : context.customColors.borderStrong,
          width: isOpen ? 1.5 : 1,
        ),
      ),
      child: Column(
        children: [
          ListTile(
            onTap: () => setState(() => _isOpen[index] = !isOpen),
            leading: Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: context.customColors.brandPrimary,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                "0${index + 1}",
                style: TextStyle(
                  color: context.customColors.onBrandPrimary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            title: Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
            trailing: Icon(
              isOpen ? Icons.expand_less : Icons.expand_more,
              color: context.customColors.textPrimary,
            ),
          ),
          if (isOpen)
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 20.h),
              child: Text(
                content,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.customColors.textSecondary,
                  height: 1.5,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
