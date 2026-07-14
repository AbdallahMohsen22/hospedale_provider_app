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
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            hGap16,
            _buildExpandableSection(
              index: 0,
              title: context.tr.medical_disclaimer_title,
              content: context.tr.medical_disclaimer_content,
            ),
            _buildExpandableSection(
              index: 1,
              title: context.tr.privacy_security_title,
              content: context.tr.privacy_security_content,
            ),
            _buildExpandableSection(
              index: 2,
              title: context.tr.telehealth_consent_title,
              content: context.tr.telehealth_consent_content,
            ),
            _buildExpandableSection(
              index: 3,
              title: context.tr.user_resp_title,
              content: context.tr.user_resp_content,
            ),
            _buildExpandableSection(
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
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        context.tr.legal_agreements,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w800,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }

  Widget _buildHeader() {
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
            color: AppColors.primaryColor,
          ),
        ),
        hGap8,
        Text(
          context.tr.last_updated_legal,
          style: TextStyle(fontSize: 11.sp, color: const Color(0xFF94A3B8)),
        ),
        hGap16,
        Text(
          context.tr.welcome_legal,
          style: TextStyle(
            fontSize: 13.sp,
            color: const Color(0xFF64748B),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildExpandableSection({
    required int index,
    required String title,
    required String content,
  }) {
    final isOpen = _isOpen[index];
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: isOpen ? const Color(0xFFF8FAFC) : Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isOpen ? AppColors.primaryColor : const Color(0xFFE2E8F0),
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
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                "0${index + 1}",
                style: TextStyle(
                  color: Colors.white,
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
                color: AppColors.primaryColor,
              ),
            ),
            trailing: Icon(
              isOpen ? Icons.expand_less : Icons.expand_more,
              color: AppColors.primaryColor,
            ),
          ),
          if (isOpen)
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 20.h),
              child: Text(
                content,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: const Color(0xFF64748B),
                  height: 1.5,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAcceptanceSection() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: true,
              onChanged: (v) {},
              activeColor: AppColors.primaryColor,
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: Text.rich(
                  TextSpan(
                    text: context.tr.confirm_read,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: const Color(0xFF64748B),
                    ),
                    children: [
                      TextSpan(
                        text: context.tr.terms_conditions,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      TextSpan(text: context.tr.and),
                      TextSpan(
                        text: context.tr.privacy_policy_title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        hGap16,
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              side: const BorderSide(color: Color(0xFFE2E8F0), width: 1.5),
            ),
            child: Text(
              context.tr.download_pdf,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ),
        hGap16,
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              padding: EdgeInsets.symmetric(vertical: 18.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(
              context.tr.accept_continue,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
