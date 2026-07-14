import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/contact_us_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/contact_us_state.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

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
          context.tr.contact_us,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryColor,
          ),
        ),
      ),
      body: BlocBuilder<ContactUsCubit, ContactUsState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (message) => Center(child: Text(message)),
            success: (response) {
              final data = response.data;
              if (data == null) return const Center(child: Text("No data available"));

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    hGap24,
                    _buildHeader(context),
                    hGap24,
                    _buildContactCard(
                      icon: Icons.email_outlined,
                      title: context.tr.email_label,
                      value: data.email ?? "N/A",
                      onTap: () => _launchURL("mailto:${data.email}"),
                      color: const Color(0xFF3B82F6),
                    ),
                    hGap16,
                    _buildContactCard(
                      icon: Icons.phone_outlined,
                      title: context.tr.phone,
                      value: data.phone ?? "N/A",
                      onTap: () => _launchURL("tel:${data.phone}"),
                      color: const Color(0xFF10B981),
                    ),
                    hGap16,
                    _buildContactCard(
                      icon: Icons.chat_outlined,
                      title: context.tr.whatsapp_label,
                      value: data.whatsapp ?? "N/A",
                      onTap: () => _launchURL("https://wa.me/${data.whatsapp?.replaceAll('+', '')}"),
                      color: const Color(0xFF25D366),
                    ),
                    hGap16,
                    _buildContactCard(
                      icon: Icons.location_on_outlined,
                      title: context.tr.address_label,
                      value: data.address ?? "N/A",
                      onTap: () {}, // Could launch maps
                      color: const Color(0xFFF59E0B),
                    ),
                    hGap24,
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(16.r),
          decoration: const BoxDecoration(
            color: Color(0xFFF1F5F9),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.contact_support_outlined,
            size: 48.sp,
            color: AppColors.primaryColor,
          ),
        ),
        hGap16,
        Text(
          context.tr.how_can_we_help,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryColor,
          ),
        ),
        hGap8,
        Text(
          context.tr.assist_desc,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12.sp,
            color: const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
    required Color color,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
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
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20.sp),
            ),
            wGap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16.sp,
              color: const Color(0xFFCBD5E1),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      debugPrint("Could not launch $url");
    }
  }
}
