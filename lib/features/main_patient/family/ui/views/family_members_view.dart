import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/family_member_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_state.dart';
import 'package:hospedale_provider_app/features/main_patient/family/ui/views/add_member_view.dart';
import 'package:hospedale_provider_app/features/main_patient/family/ui/views/one_family_member_details_view.dart';

class FamilyMembersView extends StatelessWidget {
  const FamilyMembersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<FamilyCubit>()..getFamilyMembers(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: _buildAppBar(context),
        body: BlocBuilder<FamilyCubit, FamilyState>(
          builder: (context, state) {
            return state.maybeWhen(
              getMembersLoading: () =>
                  const Center(child: CircularProgressIndicator()),
              getMembersSuccess: (members) {
                if (members.isEmpty) {
                  return _buildEmptyState(context);
                }
                return _buildMembersList(context, members);
              },
              getMembersError: (error) => Center(child: Text(error)),
              orElse: () => const Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      /*leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
        onPressed: () => Navigator.of(context).pop(),
      ),*/
      title: Text(
        context.tr.family_members_label,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w800,
          color: AppColors.primaryColor,
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 16.w),
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: Builder(
              builder: (context) => IconButton(
                icon: Icon(
                  Icons.person_add_alt_1,
                  color: AppColors.primaryColor,
                  size: 20.sp,
                ),
                onPressed: () =>
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (navContext) => BlocProvider.value(
                          value: context.read<FamilyCubit>(),
                          child: const AddMemberView(),
                        ),
                      ),
                    ).then((_) {
                      if (context.mounted) {
                        context.read<FamilyCubit>().getFamilyMembers();
                      }
                    }),
              ),
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: const Color(0xFFF1F5F9), height: 1),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(32.r),
            decoration: const BoxDecoration(
              color: Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.people_outline,
              size: 64,
              color: Color(0xFF94A3B8),
            ),
          ),
          hGap24,
          Text(
            context.tr.no_members_added,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
            ),
          ),
          hGap8,
          Text(
            context.tr.add_family_desc,
            style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B)),
          ),
          hGap32,
          ElevatedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (navContext) => BlocProvider.value(
                  value: context.read<FamilyCubit>(),
                  child: const AddMemberView(),
                ),
              ),
            ).then((_) => context.read<FamilyCubit>().getFamilyMembers()),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(
              context.tr.add_first_member,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMembersList(
    BuildContext context,
    List<FamilyMemberData> members,
  ) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.your_family,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryColor,
            ),
          ),
          hGap4,
          Text(
            context.tr.manage_health_profiles,
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF64748B),
            ),
          ),
          hGap24,
          ...members.map((member) => _buildMemberItem(context, member)),
          hGap16,
          _buildAddAnotherMemberButton(context),
          hGap40,
        ],
      ),
    );
  }

  Widget _buildMemberItem(BuildContext context, FamilyMemberData member) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: InkWell(
        onTap: () =>
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (navContext) => BlocProvider.value(
                  value: context.read<FamilyCubit>(),
                  child: OneFamilyMemberDetailsView(member: member),
                ),
              ),
            ).then((value) {
              if (value == true) {
                context.read<FamilyCubit>().getFamilyMembers();
              }
            }),
        borderRadius: BorderRadius.circular(20.r),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24.r,
                  backgroundColor: const Color(0xFFF1F5F9),
                  child: Icon(
                    Icons.person,
                    color: AppColors.primaryColor,
                    size: 24.r,
                  ),
                ),
                wGap16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            member.fullName ?? "",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          wGap8,
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Text(
                              member.relationship?.toUpperCase() ?? "",
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ],
                      ),
                      hGap4,
                      Text(
                        "${member.age ?? 0} ${context.tr.years_old} • ${member.bloodType ?? context.tr.na_value}",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF94A3B8),
                        ),
                      ),
                      if (member.nationalId != null &&
                          member.nationalId!.isNotEmpty) ...[
                        hGap4,
                        Text(
                          "${context.tr.national_id_number}: ${member.nationalId}",
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            hGap16,
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () =>
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (navContext) => BlocProvider.value(
                              value: context.read<FamilyCubit>(),
                              child: OneFamilyMemberDetailsView(member: member),
                            ),
                          ),
                        ).then((value) {
                          if (value == true) {
                            context.read<FamilyCubit>().getFamilyMembers();
                          }
                        }),
                    icon: const Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: Colors.white,
                    ),
                    label: Text(context.tr.see_details),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
                /*wGap12,
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.medical_information_outlined,
                      size: 18,
                      color: Color(0xFF64748B),
                    ),
                    label: const Text("Medical Data"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF64748B),
                      side: const BorderSide(color: Color(0xFFF1F5F9)),
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  ),
                ),*/
              ],
            ),
            hGap12,
            const Divider(color: Color(0xFFF1F5F9)),
          ],
        ),
      ),
    );
  }

  Widget _buildAddAnotherMemberButton(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (navContext) => BlocProvider.value(
            value: context.read<FamilyCubit>(),
            child: const AddMemberView(),
          ),
        ),
      ).then((_) => context.read<FamilyCubit>().getFamilyMembers()),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFCBD5E1)),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add_circle_outline, color: Color(0xFF64748B)),
            wGap8,
            Text(
              context.tr.add_another_member,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
