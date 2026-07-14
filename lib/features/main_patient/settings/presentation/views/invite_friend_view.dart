import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/invite_friend_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/invite_friend_state.dart';

class InviteFriendView extends StatefulWidget {
  const InviteFriendView({super.key});

  @override
  State<InviteFriendView> createState() => _InviteFriendViewState();
}

class _InviteFriendViewState extends State<InviteFriendView> {
  final TextEditingController _phoneController = TextEditingController();
  String? _generatedCode;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(context),
      body: BlocConsumer<InviteFriendCubit, InviteFriendState>(
        listener: (context, state) {
          state.maybeWhen(
            success: (response) {
              setState(() {
                _generatedCode = response.data?.invitationCode;
              });
              AppHelper.showToast(
                context.tr.invitation_sent,
              );
            },
            error: (message) {
              AppHelper.showToast(message, isError: true);
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              children: [
                hGap24,
                _buildIllustration(),
                Padding(
                  padding: EdgeInsets.all(24.r),
                  child: Column(
                    children: [
                      Text(
                        context.tr.share_love,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                      hGap16,
                      Text(
                        context.tr.invite_friends_desc,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF64748B),
                          height: 1.5,
                        ),
                      ),
                      hGap24,
                      _buildPhoneInput(state is Loading),
                      if (_generatedCode != null) ...[
                        hGap24,
                        _buildReferralCard(context, _generatedCode!),
                        hGap24,
                        // _buildSocialButtons(context),
                      ],
                      hGap24,
                      Text(
                        context.tr.terms_apply,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: const Color(0xFF94A3B8),
                          height: 1.4,
                        ),
                      ),
                      hGap40,
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPhoneInput(bool isLoading) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.friends_phone,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF94A3B8),
            letterSpacing: 1,
          ),
        ),
        hGap8,
        TextField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            hintText: context.tr.enter_phone_hint,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            suffixIcon: IconButton(
              icon: isLoading
                  ? SizedBox(
                      width: 20.r,
                      height: 20.r,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send, color: AppColors.primaryColor),
              onPressed: isLoading
                  ? null
                  : () {
                      if (_phoneController.text.isNotEmpty) {
                        context.read<InviteFriendCubit>().inviteFriend(
                          _phoneController.text,
                        );
                      } else {
                        AppHelper.showToast(
                          context.tr.enter_phone_error,
                          isError: true,
                        );
                      }
                    },
            ),
          ),
        ),
      ],
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF8FAFC),
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        context.tr.invite_friends_title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w800,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return Container(
      height: 160.h,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      decoration: BoxDecoration(
        color: const Color(0xFFE2E8F0),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Placeholder for the generated image
          // const Icon(Icons.group_add_outlined, size: 80, color: Color(0xFF13354E)),
          // Positioned(
          //   right: 80.w,
          //   top: 60.h,
          //   child: const Icon(Icons.card_giftcard, size: 40, color: Color(0xFF94A3B8)),
          // ),
          Image.asset(
            "assets/images/invite_friends.png",
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }

  Widget _buildReferralCard(BuildContext context, String code) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            context.tr.referral_code_label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF94A3B8),
              letterSpacing: 1,
            ),
          ),
          hGap16,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: const Color(0xFFE2E8F0),
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  code,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryColor,
                    letterSpacing: 2,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy, color: AppColors.primaryColor),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: code));
                    AppHelper.showToast(context.tr.referral_code_copied);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButtons(BuildContext context) {
    return Column(
      children: [
        _buildSocialButton(
          label: "Share on WhatsApp",
          icon: Icons.message,
          color: const Color(0xFF25D366),
          onTap: () {},
        ),
        hGap16,
        Row(
          children: [
            Expanded(
              child: _buildSocialButton(
                label: "SMS",
                icon: Icons.sms_outlined,
                color: const Color(0xFF13354E),
                onTap: () {},
              ),
            ),
            wGap16,
            Expanded(
              child: _buildSocialButton(
                label: "Other",
                icon: Icons.share_outlined,
                color: const Color(0xFFE2E8F0),
                textColor: const Color(0xFF13354E),
                iconColor: const Color(0xFF13354E),
                onTap: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    Color textColor = Colors.white,
    Color? iconColor,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: iconColor ?? textColor, size: 20),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        elevation: 0,
        padding: EdgeInsets.symmetric(vertical: 12.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
    );
  }
}
