import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/family_member_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_state.dart';
import 'package:hospedale_provider_app/features/main_patient/family/ui/views/add_member_view.dart';

class OneFamilyMemberDetailsView extends StatelessWidget {
  const OneFamilyMemberDetailsView({required this.member, super.key});
  final FamilyMemberData member;

  @override
  Widget build(BuildContext context) {
    return BlocListener<FamilyCubit, FamilyState>(
      listener: (context, state) {
        state.whenOrNull(
          deleteMemberSuccess: () {
            AppHelper.showToast(context.tr.member_removed_success);
            Navigator.pop(context, true);
          },
          deleteMemberError: (error) {
            AppHelper.showToast(error, isError: true);
          },
        );
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: _buildAppBar(context),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              hGap24,
              _buildDetailSection(context.tr.personal_info, [
                _buildDetailItem(
                  Icons.person_outline,
                  context.tr.relationship_spouse,
                  member.relationship ?? "",
                ),
                _buildDetailItem(
                  Icons.calendar_today_outlined,
                  context.tr.dateOfBirth,
                  member.dateOfBirth ?? "",
                ),
                _buildDetailItem(
                  Icons.cake_outlined,
                  context.tr.age_label,
                  "${member.age ?? 0} ${context.tr.years_old}",
                ),
                _buildDetailItem(
                  Icons.wc_outlined,
                  context.tr.gender,
                  member.gender?.toUpperCase() ?? "",
                ),
                _buildDetailItem(
                  Icons.badge_outlined,
                  context.tr.national_id_number,
                  member.nationalId ?? "",
                ),
              ]),
              hGap24,
              _buildDetailSection(context.tr.contact_medical, [
                _buildDetailItem(
                  Icons.phone_outlined,
                  context.tr.phoneNumber,
                  member.phone ?? "",
                ),
                _buildDetailItem(
                  Icons.bloodtype_outlined,
                  context.tr.blood_group,
                  member.bloodType ?? "",
                ),
                _buildDetailItem(
                  Icons.warning_amber_outlined,
                  context.tr.allergies_label,
                  member.allergies ?? context.tr.none_label,
                ),
              ]),
              hGap24,
              _buildNotesSection(context),
              hGap40,
              _buildActionButtons(context),
              hGap40,
            ],
          ),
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
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Text(
        context.tr.member_details,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40.r,
            backgroundColor: const Color(0xFFF1F5F9),
            child: Icon(
              Icons.person,
              color: AppColors.primaryColor,
              size: 40.r,
            ),
          ),
          hGap16,
          Text(
            member.fullName ?? "",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryColor,
            ),
          ),
          hGap4,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              member.relationship?.toUpperCase() ?? "",
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 10.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF94A3B8),
            letterSpacing: 1,
          ),
        ),
        hGap12,
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.all(12.r),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryColor, size: 18),
          wGap16,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: const Color(0xFF94A3B8),
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNotesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.notes_label,
          style: TextStyle(
            fontSize: 10.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF94A3B8),
            letterSpacing: 1,
          ),
        ),
        hGap12,
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Text(
            member.notes ?? context.tr.no_notes_provided,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.primaryColor,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () =>
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (navContext) => BlocProvider.value(
                      value: context.read<FamilyCubit>(),
                      child: AddMemberView(member: member),
                    ),
                  ),
                ).then((value) {
                  if (value == true) {
                    Navigator.pop(context, true);
                  }
                }),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),
            child: Text(
              context.tr.edit_member_details,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        hGap16,
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => _showDeleteConfirmation(context),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
              padding: EdgeInsets.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),
            child: Text(
              context.tr.remove_member,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.tr.remove_member),
        content: Text(
          context.tr.remove_member_confirm(
            member.fullName ?? context.tr.na_value,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.tr.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<FamilyCubit>().deleteFamilyMember(member.id!);
            },
            child: Text(
              context.tr.remove,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
