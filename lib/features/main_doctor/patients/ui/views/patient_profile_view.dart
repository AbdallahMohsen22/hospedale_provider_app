import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/patient_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/patient_profile_state.dart';

class PatientProfileView extends StatefulWidget {
  const PatientProfileView({required this.patientId, super.key});
  final int patientId;

  @override
  State<PatientProfileView> createState() => _PatientProfileViewState();
}

class _PatientProfileViewState extends State<PatientProfileView> {
  @override
  void initState() {
    super.initState();
    context.read<PatientProfileCubit>().getPatientProfile(widget.patientId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PatientProfileCubit, PatientProfileState>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          success: (profile) => _buildProfileContent(context, profile),
          error: (message) => Scaffold(
            body: Center(child: Text(message)),
          ),
          orElse: () => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
        );
      },
    );
  }

  Widget _buildProfileContent(
    BuildContext context,
    DoctorPatientProfileData profile,
  ) {
    final patient = profile.patient;
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.patient_profile_title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            _buildProfileHeader(patient),
            hGap16,
            _buildPatientInfo(patient),
            hGap16,
            _buildVisitsList(profile.visits),
            hGap16,
            //_buildChronicConditions(),
            //hGap16,
            _buildAllergies(patient?.allergies),
            hGap16,
            _buildClinicalForms(),
            hGap16,
            //_buildCurrentMedications(),
            //hGap16,
            //_buildEmergencyContact(),
            //hGap16,
            //_buildConsentsAndLegal(),
            //hGap60,
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(DoctorPatientDetail? patient) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 40.r,
              backgroundColor: const Color(0xFFE2E8F0),
              child: Icon(
                Icons.person,
                size: 40.r,
                color: const Color(0xFF94A3B8),
              ),
            ),
            /* Positioned(
              bottom: 4,
              right: 4,
              child: Container(
                width: 18.r,
                height: 18.r,
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
              ),
            ),*/
          ],
        ),
        hGap16,
        Text(
          patient?.fullName ?? context.tr.no_data,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryColor,
          ),
        ),
        hGap4,
        Text(
          "${context.tr.id_prefix}${patient?.id ?? "00000"}",
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF64748B),
          ),
        ),
        hGap8,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "\u{1F4C5} ${patient?.age ?? 0} ${context.tr.yrs_label}",
              style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B)),
            ),
            wGap16,
            Text(
              "\u{1F3AB} ${patient?.bloodType ?? context.tr.no_data}",
              style: TextStyle(fontSize: 12.sp, color: const Color(0xFF64748B)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPatientInfo(DoctorPatientDetail? patient) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          _buildInfoRow(
            Icons.phone_outlined,
            context.tr.phone_label,
            patient?.phone ?? context.tr.no_data,
          ),
          const Divider(height: 16),
          _buildInfoRow(
            Icons.location_on_outlined,
            context.tr.address_label,
            patient?.address ?? context.tr.no_data,
          ),
          const Divider(height: 16),
          _buildInfoRow(
            Icons.cake_outlined,
            context.tr.dob_label,
            patient?.dateOfBirth ?? context.tr.no_data,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primaryColor),
        wGap12,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.sp,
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
        ),
      ],
    );
  }

  Widget _buildVisitsList(List<DoctorPatientVisit>? visits) {
    if (visits == null || visits.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.history, size: 20, color: AppColors.primaryColor),
            wGap8,
            Text(
              context.tr.recent_visits,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
        hGap12,
        ...visits.map(_buildVisitCard),
      ],
    );
  }

  Widget _buildVisitCard(DoctorPatientVisit visit) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  visit.service ?? context.tr.service_label,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryColor,
                  ),
                ),
                Text(
                  visit.scheduledAt?.substring(0, 16).replaceFirst('T', ' ') ??
                      context.tr.date_label,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: visit.status == "completed"
                  ? const Color(0xFF10B981).withValues(alpha: 0.1)
                  : AppColors.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              visit.status?.toUpperCase() ?? context.tr.no_data,
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w800,
                color: visit.status == "completed"
                    ? const Color(0xFF10B981)
                    : AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChronicConditions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.assignment_outlined,
              size: 20,
              color: AppColors.primaryColor,
            ),
            wGap8,
            Text(
              context.tr.chronic_conditions,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        hGap12,
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: [
            _buildConditionTag("Type 2 Diabetes"),
            _buildConditionTag("Hypertension"),
            _buildConditionTag("Asthma"),
            _buildAddTag(),
          ],
        ),
      ],
    );
  }

  Widget _buildConditionTag(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF1E293B),
        ),
      ),
    );
  }

  Widget _buildAddTag() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.add, size: 16, color: Color(0xFF94A3B8)),
          wGap4,
          Text(
            context.tr.add_label,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllergies(List<dynamic>? allergies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              size: 20,
              color: Color(0xFFEF4444),
            ),
            wGap8,
            Text(
              context.tr.allergies_label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        hGap12,
        if (allergies == null || allergies.isEmpty)
          Text(
            context.tr.no_allergies_reported,
            style: TextStyle(fontSize: 12.sp, color: const Color(0xFF94A3B8)),
          )
        else
          ...allergies.map(
            (allergy) => _buildAllergyCard(
              Icons.warning,
              allergy.toString(),
              context.tr.reaction_not_specified,
              const Color(0xFFFEF2F2),
              const Color(0xFFEF4444),
            ),
          ),
      ],
    );
  }

  Widget _buildAllergyCard(
    IconData icon,
    String title,
    String subtitle,
    Color bgColor,
    Color iconColor,
  ) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          wGap16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryColor,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: iconColor.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentMedications() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.medical_information_outlined,
              size: 20,
              color: Color(0xFF13354E),
            ),
            wGap8,
            Text(
              context.tr.current_medications,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        hGap12,
        _buildMedicationItem("Metformin", "500mg \u{2022} Twice daily"),
        const Divider(height: 1),
        _buildMedicationItem("Lisinopril", "10mg \u{2022} Daily morning"),
        const Divider(height: 1),
        _buildMedicationItem("Albuterol Inhaler", "As needed for asthma"),
      ],
    );
  }

  Widget _buildMedicationItem(String name, String dosage) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryColor,
                  ),
                ),
                Text(
                  dosage,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Color(0xFFE2E8F0)),
        ],
      ),
    );
  }

  Widget _buildEmergencyContact() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.group_outlined,
              size: 20,
              color: Color(0xFF13354E),
            ),
            wGap8,
            Text(
              context.tr.emergency_contact,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        hGap12,
        Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Sarah Thompson",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    Text(
                      "Wife",
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFF64748B),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    hGap8,
                    Row(
                      children: [
                        const Icon(
                          Icons.phone,
                          size: 14,
                          color: AppColors.primaryColor,
                        ),
                        wGap8,
                        Text(
                          "+1 (555) 012-3456",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: const BoxDecoration(
                  color: Color(0xFF13354E),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.phone, color: Colors.white, size: 18),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConsentsAndLegal() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.gavel_outlined,
              size: 20,
              color: Color(0xFF13354E),
            ),
            wGap8,
            Text(
              context.tr.consents_and_legal,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        hGap12,
        _buildToggleItem(
          "Consent to treatment",
          "Authorization for medical procedures",
          true,
        ),
        hGap8,
        _buildToggleItem(
          "Share medical information",
          "Allow data exchange with partners",
          false,
        ),
      ],
    );
  }

  Widget _buildToggleItem(String title, String subtitle, bool value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryColor,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: (v) {},
            activeThumbColor: AppColors.primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildClinicalForms() {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.assignment_outlined,
              size: 20,
              color: Color(0xFF13354E),
            ),
            wGap8,
            Text(
              context.tr.clinical_forms,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        hGap12,
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, clinicalFormsPageRoute),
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
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.description_outlined,
                    color: AppColors.primaryColor,
                    size: 20,
                  ),
                ),
                wGap16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.tr.clinical_forms,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      hGap4,
                      Text(
                        isAr ? "اضغط لعرض أو تعبئة النماذج الطبية" : "Tap to view or fill clinical forms",
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: const Color(0xFF94A3B8),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Transform.flip(
                  flipX: isAr,
                  child: const Icon(
                    Icons.arrow_forward_ios,
                    color: Color(0xFF94A3B8),
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
