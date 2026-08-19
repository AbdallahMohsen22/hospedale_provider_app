import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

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
            //_buildOfficialBadge(context),
            //hGap24,
            _buildHeader(context),
            hGap24,
            _buildSection(
              context: context,
              number: "1",
              title: context.tr.data_collection_title,
              icon: Icons.storage_outlined,
              content: context.tr.data_collection_content,
            ),
            hGap16,
            _buildSection(
              context: context,
              number: "2",
              title: context.tr.how_we_use_data_title,
              icon: Icons.visibility_outlined,
              content: context.tr.how_we_use_data_content,
              child: Column(
                children: [
                  _buildSubFeature(
                    context,
                    context.tr.service_delivery_title,
                    context.tr.service_delivery_desc,
                  ),
                  hGap16,
                  _buildSubFeature(
                    context,
                    context.tr.personalization_title,
                    context.tr.personalization_desc,
                  ),
                ],
              ),
            ),
            hGap16,
            _buildSection(
              context: context,
              number: "3",
              title: context.tr.data_security_title,
              icon: Icons.security_outlined,
              content: context.tr.data_security_content,
            ),
            hGap24,
            _buildSecurityBanner(context),
            hGap32,
            _buildSection(
              context: context,
              number: "4",
              title: context.tr.legal_rights_title,
              icon: Icons.gavel_outlined,
              content: context.tr.legal_rights_content,
            ),
            /*hGap40,
            _buildActionButtons(context),*/
            hGap20,
            _buildFooter(context),
            hGap20,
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
        context.tr.privacy_policy_title,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w800,
          color: context.customColors.textPrimary,
        ),
      ),
      /*actions: [
        IconButton(
          icon: const Icon(Icons.print_outlined, color: AppColors.primaryColor),
          onPressed: () {},
        ),
      ],*/
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.privacy_matters,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w900,
            color: context.customColors.textPrimary,
          ),
        ),
        hGap16,
        Text(
          context.tr.privacy_desc,
          style: TextStyle(
            fontSize: 13.sp,
            color: context.customColors.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSection({
    required BuildContext context,
    required String number,
    required String title,
    required IconData icon,
    required String content,
    Widget? child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: context.customColors.brandPrimary,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                icon,
                color: context.customColors.onBrandPrimary,
                size: 20,
              ),
            ),
            wGap16,
            Expanded(
              child: Text(
                "$number. $title",
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        hGap16,
        Text(
          content,
          style: TextStyle(
            fontSize: 13.sp,
            color: context.customColors.textSecondary,
            height: 1.5,
          ),
        ),
        if (child != null) ...[
          hGap20,
          child,
        ],
      ],
    );
  }

  Widget _buildSubFeature(BuildContext context, String title, String desc) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          hGap4,
          Text(
            desc,
            style: TextStyle(
              fontSize: 11.sp,
              color: context.customColors.textMuted,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityBanner(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.verified_user_outlined,
            color: context.customColors.textPrimary,
            size: 18,
          ),
          wGap12,
          Expanded(
            child: Text(
              context.tr.encryption_desc,
              style: TextStyle(
                fontSize: 11.sp,
                color: context.customColors.textSecondary,
                height: 1.4,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            context.tr.policy_questions,
            style: TextStyle(
              fontSize: 10.sp,
              color: context.customColors.textMuted,
            ),
          ),
          hGap4,
          Text(
            "privacy@example.com",
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
