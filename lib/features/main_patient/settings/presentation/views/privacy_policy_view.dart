import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
              number: "1",
              title: context.tr.data_collection_title,
              icon: Icons.storage_outlined,
              content: context.tr.data_collection_content,
            ),
            hGap16,
            _buildSection(
              number: "2",
              title: context.tr.how_we_use_data_title,
              icon: Icons.visibility_outlined,
              content: context.tr.how_we_use_data_content,
              child: Column(
                children: [
                  _buildSubFeature(
                    context.tr.service_delivery_title,
                    context.tr.service_delivery_desc,
                  ),
                  hGap16,
                  _buildSubFeature(
                    context.tr.personalization_title,
                    context.tr.personalization_desc,
                  ),
                ],
              ),
            ),
            hGap16,
            _buildSection(
              number: "3",
              title: context.tr.data_security_title,
              icon: Icons.security_outlined,
              content: context.tr.data_security_content,
            ),
            hGap24,
            _buildSecurityBanner(context),
            hGap32,
            _buildSection(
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
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        context.tr.privacy_policy_title,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w800,
          color: AppColors.primaryColor,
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

  Widget _buildOfficialBadge(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.official_doc,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF64748B),
                  letterSpacing: 0.5,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  context.tr.active_label,
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF166534),
                  ),
                ),
              ),
            ],
          ),
          hGap16,
          Container(
            height: 6.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(3.r),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.7,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(3.r),
                ),
              ),
            ),
          ),
          hGap16,
          Text(
            context.tr.compliance_version,
            style: TextStyle(fontSize: 10.sp, color: const Color(0xFF94A3B8)),
          ),
        ],
      ),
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
            color: AppColors.primaryColor,
          ),
        ),
        hGap16,
        Text(
          context.tr.privacy_desc,
          style: TextStyle(
            fontSize: 13.sp,
            color: const Color(0xFF64748B),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSection({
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
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            wGap16,
            Expanded(
              child: Text(
                "$number. $title",
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryColor,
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
            color: const Color(0xFF64748B),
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

  Widget _buildSubFeature(String title, String desc) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryColor,
            ),
          ),
          hGap4,
          Text(
            desc,
            style: TextStyle(
              fontSize: 11.sp,
              color: const Color(0xFF94A3B8),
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
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.verified_user_outlined,
            color: AppColors.primaryColor,
            size: 18,
          ),
          wGap12,
          Expanded(
            child: Text(
              context.tr.encryption_desc,
              style: TextStyle(
                fontSize: 11.sp,
                color: const Color(0xFF64748B),
                height: 1.4,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(
          Icons.file_download_outlined,
          color: Colors.white,
          size: 18,
        ),
        label: Text(
          context.tr.request_export,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            context.tr.policy_questions,
            style: TextStyle(fontSize: 10.sp, color: const Color(0xFF94A3B8)),
          ),
          hGap4,
          Text(
            "privacy@example.com",
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
