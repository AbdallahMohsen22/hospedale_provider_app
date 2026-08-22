import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/patient_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/patient_profile_state.dart';
import 'package:url_launcher/url_launcher.dart';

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
          loading: () => _buildProfileSkeleton(context),
          success: (profile, extras) =>
              _buildProfileContent(context, profile, extras),
          error: (message) => Scaffold(
            body: Center(child: Text(message)),
          ),
          orElse: () => _buildProfileSkeleton(context),
        );
      },
    );
  }

  Widget _buildProfileSkeleton(BuildContext context) {
    final placeholderPatient = DoctorPatientDetail(
      fullName: 'Loading Patient Name',
      id: 0,
      age: 0,
      bloodType: 'A+',
    );
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.patient_profile_title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: AppSkeletonizer(
            enabled: true,
            child: Column(
              children: [
                _buildProfileHeader(placeholderPatient),
                hGap16,
                _buildPatientInfo(placeholderPatient),
                hGap16,
                _buildCareTools(context),
                hGap16,
                AppSkeletonCard(margin: EdgeInsets.only(bottom: 12.h)),
                AppSkeletonCard(margin: EdgeInsets.only(bottom: 12.h)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileContent(
    BuildContext context,
    DoctorPatientProfileData profile,
    PatientProfileExtras extras,
  ) {
    final patient = profile.patient;
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.patient_profile_title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
      ),
      body: ResponsiveScaffoldBody(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              _buildProfileHeader(patient),
              hGap16,
              _buildPatientInfo(patient),
              hGap16,
              _buildCareTools(context),
              hGap16,
              _buildVisitsList(profile.visits),
              hGap16,
              if (extras.conditions.isNotEmpty) ...[
                _buildChronicConditions(extras.conditions),
                hGap16,
              ],
              _buildAllergies(patient?.allergies),
              hGap16,
              if (extras.medications.isNotEmpty) ...[
                _buildCurrentMedications(extras.medications),
                hGap16,
              ],
              if (extras.emergencyContact != null) ...[
                _buildEmergencyContact(extras.emergencyContact!),
                hGap16,
              ],
              _buildClinicalForms(),
              hGap16,
              if (extras.consents.isNotEmpty) ...[
                _buildConsentsAndLegal(extras.consents),
                hGap16,
              ],
              hGap60,
            ],
          ),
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
              backgroundColor: context.customColors.borderStrong,
              child: Icon(
                Icons.person,
                size: 40.r,
                color: context.customColors.textMuted,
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
            color: context.customColors.textPrimary,
          ),
        ),
        hGap4,
        Text(
          "${context.tr.id_prefix}${patient?.id ?? "00000"}",
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textSecondary,
          ),
        ),
        hGap8,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "\u{1F4C5} ${patient?.age ?? 0} ${context.tr.yrs_label}",
              style: TextStyle(
                fontSize: 12.sp,
                color: context.customColors.textSecondary,
              ),
            ),
            wGap16,
            Text(
              "\u{1F3AB} ${patient?.bloodType ?? context.tr.no_data}",
              style: TextStyle(
                fontSize: 12.sp,
                color: context.customColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCareTools(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _careToolButton(
            context,
            icon: Icons.timeline_outlined,
            label: context.tr.health_feed_label,
            onTap: () => context.pushNamed(
              healthFeedPageRoute,
              arguments: widget.patientId,
            ),
          ),
        ),
        /*wGap12,
        Expanded(
          child: _careToolButton(
            context,
            icon: Icons.flag_outlined,
            label: context.tr.care_plan_label,
            onTap: () => context.pushNamed(
              carePlanPageRoute,
              arguments: widget.patientId,
            ),
          ),
        ),*/
      ],
    );
  }

  Widget _careToolButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: context.customColors.borderStrong),
        ),
        child: Column(
          children: [
            Icon(icon, color: context.customColors.textPrimary, size: 20),
            hGap6,
            Text(
              label,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPatientInfo(DoctorPatientDetail? patient) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.borderStrong),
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
        Icon(icon, size: 20, color: context.customColors.textPrimary),
        wGap12,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: context.customColors.textMuted,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.textPrimary,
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
            Icon(
              Icons.history,
              size: 20,
              color: context.customColors.textPrimary,
            ),
            wGap8,
            Text(
              context.tr.recent_visits,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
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
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.borderStrong),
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
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  visit.scheduledAt?.substring(0, 16).replaceFirst('T', ' ') ??
                      context.tr.date_label,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: visit.status == "completed"
                  ? context.customColors.success.withValues(alpha: 0.1)
                  : context.customColors.brandPrimary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              visit.status?.toUpperCase() ?? context.tr.no_data,
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w800,
                color: visit.status == "completed"
                    ? context.customColors.success
                    : context.customColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChronicConditions(List<Map<String, dynamic>> conditions) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.monitor_heart_outlined,
              size: 20,
              color: context.customColors.textPrimary,
            ),
            wGap8,
            Text(
              context.tr.chronic_conditions_label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
        ),
        hGap12,
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: conditions
              .map(
                (c) => Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: context.customColors.accentBlueBg,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    (c['name'] ?? c['condition_name'] ?? '').toString(),
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: context.customColors.accentBlue,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildCurrentMedications(List<Map<String, dynamic>> medications) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.medication_outlined,
              size: 20,
              color: context.customColors.textPrimary,
            ),
            wGap8,
            Text(
              context.tr.current_medications_label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
        ),
        hGap12,
        Container(
          decoration: BoxDecoration(
            color: context.customColors.surface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: context.customColors.borderStrong),
          ),
          child: Column(
            children: [
              for (var i = 0; i < medications.length; i++)
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    border: i == medications.length - 1
                        ? null
                        : Border(
                            bottom: BorderSide(
                              color: context.customColors.border,
                            ),
                          ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (medications[i]['name'] ??
                                      medications[i]['medication_name'] ??
                                      '')
                                  .toString(),
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700,
                                color: context.customColors.textPrimary,
                              ),
                            ),
                            Text(
                              [
                                medications[i]['dosage'],
                                medications[i]['frequency'],
                              ].where((e) => e != null).join(' • '),
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: context.customColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: context.customColors.borderStrong,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEmergencyContact(Map<String, dynamic> contact) {
    final phone = (contact['phone'] ?? '').toString();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.contact_emergency_outlined,
              size: 20,
              color: context.customColors.textPrimary,
            ),
            wGap8,
            Text(
              context.tr.emergency_contact_label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
        ),
        hGap12,
        Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: context.customColors.scaffoldBackground,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      (contact['name'] ?? context.tr.no_data).toString(),
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    Text(
                      (contact['relationship'] ?? '').toString(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: context.customColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (phone.isNotEmpty)
                IconButton(
                  onPressed: () => launchUrl(Uri.parse('tel:$phone')),
                  icon: Icon(
                    Icons.phone,
                    color: context.customColors.textPrimary,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: context.customColors.brandPrimary,
                    foregroundColor: Colors.white,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConsentsAndLegal(List<Map<String, dynamic>> consents) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.gavel_outlined,
              size: 20,
              color: context.customColors.textPrimary,
            ),
            wGap8,
            Text(
              context.tr.consents_legal_label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
        ),
        hGap12,
        Container(
          decoration: BoxDecoration(
            color: context.customColors.surface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: context.customColors.borderStrong),
          ),
          child: Column(
            children: [
              for (var i = 0; i < consents.length; i++)
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    border: i == consents.length - 1
                        ? null
                        : Border(
                            bottom: BorderSide(
                              color: context.customColors.border,
                            ),
                          ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          (consents[i]['title'] ??
                                  consents[i]['name'] ??
                                  consents[i]['type'] ??
                                  '')
                              .toString(),
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: context.customColors.textPrimary,
                          ),
                        ),
                      ),
                      Icon(
                        (consents[i]['granted'] == true ||
                                consents[i]['status'] == 'granted')
                            ? Icons.check_circle
                            : Icons.remove_circle_outline,
                        color:
                            (consents[i]['granted'] == true ||
                                consents[i]['status'] == 'granted')
                            ? context.customColors.success
                            : context.customColors.hintDisabled,
                        size: 20,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAllergies(List<dynamic>? allergies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.warning_amber_rounded,
              size: 20,
              color: context.customColors.danger,
            ),
            wGap8,
            Text(
              context.tr.allergies_label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
        ),
        hGap12,
        if (allergies == null || allergies.isEmpty)
          Text(
            context.tr.no_allergies_reported,
            style: TextStyle(
              fontSize: 12.sp,
              color: context.customColors.textMuted,
            ),
          )
        else
          ...allergies.map(
            (allergy) => _buildAllergyCard(
              Icons.warning,
              allergy.toString(),
              context.tr.reaction_not_specified,
              context.customColors.dangerBg,
              context.customColors.danger,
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
              color: context.customColors.surface,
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
                    color: context.customColors.textPrimary,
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

  Widget _buildClinicalForms() {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.assignment_outlined,
              size: 20,
              color: context.customColors.textPrimary,
            ),
            wGap8,
            Text(
              context.tr.clinical_forms,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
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
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: context.customColors.borderStrong),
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
                    color: context.customColors.brandPrimary.withValues(
                      alpha: 0.1,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.description_outlined,
                    color: context.customColors.textPrimary,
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
                          color: context.customColors.textPrimary,
                        ),
                      ),
                      hGap4,
                      Text(
                        isAr
                            ? "اضغط لعرض أو تعبئة النماذج الطبية"
                            : "Tap to view or fill clinical forms",
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.customColors.textMuted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Transform.flip(
                  flipX: isAr,
                  child: Icon(
                    Icons.arrow_forward_ios,
                    color: context.customColors.textMuted,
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
