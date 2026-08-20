import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_state.dart';

class PatientsView extends StatefulWidget {
  const PatientsView({super.key});

  @override
  State<PatientsView> createState() => _PatientsViewState();
}

class _PatientsViewState extends State<PatientsView> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<DoctorPatientsCubit>().getDoctorPatients();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        /*leading: IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF13354E)),
          onPressed: () {},
        ),*/
        title: Text(
          context.tr.patients_label,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
        centerTitle: true,
        /*actions: [
          Container(
            margin: EdgeInsets.only(right: 16.w, top: 10.h, bottom: 10.h),
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: const Icon(
              Icons.notifications_none,
              color: Color(0xFF13354E),
              size: 20,
            ),
          ),
        ],*/
      ),
      body: ResponsiveScaffoldBody(
        child: Column(
          children: [
            _buildSearchBar(),
            //_buildTabs(),
            Expanded(
              child: BlocBuilder<DoctorPatientsCubit, DoctorPatientsState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    loading: () => Column(
                      children: [
                        AppSkeletonCard(
                          margin: EdgeInsets.only(
                            left: 16.w,
                            right: 16.w,
                            bottom: 16.h,
                          ),
                        ),
                        AppSkeletonCard(
                          margin: EdgeInsets.only(
                            left: 16.w,
                            right: 16.w,
                            bottom: 16.h,
                          ),
                        ),
                        AppSkeletonCard(
                          margin: EdgeInsets.only(
                            left: 16.w,
                            right: 16.w,
                            bottom: 16.h,
                          ),
                        ),
                      ],
                    ),
                    success: (patients) {
                      if (patients.isEmpty) {
                        return Center(
                          child: Text(context.tr.no_patients_found),
                        );
                      }
                      return ListView.builder(
                        padding: EdgeInsets.only(
                          left: 16.w,
                          right: 16.w,
                          bottom: 150.w,
                        ),
                        itemCount: patients.length,
                        itemBuilder: (context, index) {
                          return _buildPatientListItem(patients[index]);
                        },
                      );
                    },
                    error: (message) => Center(child: Text(message)),
                    orElse: () => const SizedBox.shrink(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: EdgeInsets.all(16.r),
      child: TextField(
        controller: _searchController,
        onChanged: (query) {
          context.read<DoctorPatientsCubit>().searchPatients(query);
        },
        decoration: InputDecoration(
          fillColor: context.customColors.surface,
          prefixIcon: Icon(Icons.search, color: context.customColors.textMuted),
          hintText: context.tr.search_patients_hint,
          hintStyle: TextStyle(
            fontSize: 12.sp,
            color: context.customColors.textMuted,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: context.customColors.borderStrong),
          ),
        ),
      ),
    );
  }

  Widget _buildPatientListItem(DoctorPatientListItem patient) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => context.pushNamed(
          patientProfilePageRoute,
          arguments: patient.id,
        ),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 24.r,
                  backgroundColor: context.customColors.surfaceMuted,
                  child: Icon(
                    Icons.person,
                    color: context.customColors.textMuted,
                  ),
                ),
                Positioned(
                  top: 2,
                  right: 2,
                  child: Container(
                    width: 10.r,
                    height: 10.r,
                    decoration: BoxDecoration(
                      color: context.customColors.success,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: context.customColors.surface,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            wGap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    patient.fullName ?? "N/A",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  hGap2,
                  Text(
                    patient.lastVisit != null
                        ? "${context.tr.last_visit}: ${patient.lastVisit!.substring(0, 10)}"
                        : context.tr.no_recent_visits,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: context.customColors.borderStrong),
          ],
        ),
      ),
    );
  }
}
