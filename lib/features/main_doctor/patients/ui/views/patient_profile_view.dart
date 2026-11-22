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
              _buildPackages(extras.packages),
              hGap16,
              _buildPreviousReports(extras.reports, profile.visits),
              hGap16,
              if (extras.vitals.isNotEmpty) ...[
                _buildVitalsSummary(extras.vitals),
                hGap16,
              ],
              _buildVisitsList(profile.visits),
              hGap16,
              if (extras.conditions.isNotEmpty) ...[
                _buildChronicConditions(extras.conditions),
                hGap16,
              ],
              _buildAllergies(patient?.allergies),
              hGap16,
              _buildCurrentMedications(extras.medications),
              hGap16,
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
        wGap12,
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
        ),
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

  Widget _buildPackages(List<Map<String, dynamic>> packages) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.card_membership_rounded,
              size: 20,
              color: context.customColors.brandPrimary,
            ),
            wGap8,
            Text(
              isAr ? "نظام الباقات والزيارات المعتمدة" : "Care Packages & Plans",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
        ),
        hGap12,
        if (packages.isEmpty)
          Container(
            padding: EdgeInsets.all(16.r),
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: context.customColors.border),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: context.customColors.textMuted,
                  size: 20,
                ),
                wGap12,
                Expanded(
                  child: Text(
                    isAr
                        ? "لا توجد باقات أو خطط تأمين نشطة مسجلة حالياً لهذا المريض"
                        : "No active care packages registered for this patient",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          ...packages.map((pkg) => _buildPackageCard(pkg, isAr)),
      ],
    );
  }

  Widget _buildPackageCard(Map<String, dynamic> pkg, bool isAr) {
    final name = (pkg['name'] ??
            pkg['package_name'] ??
            pkg['title'] ??
            (isAr ? 'باقة الرعاية المنزلية' : 'Care Package'))
        .toString();
    final policy =
        (pkg['policy_number'] ?? pkg['code'] ?? pkg['id_number'] ?? '')
            .toString();
    final total =
        (pkg['total_visits'] ?? pkg['visits_count'] ?? pkg['total_sessions'] ?? 0)
            as num;
    final completed =
        (pkg['completed_visits'] ??
                pkg['used_visits'] ??
                pkg['attended_sessions'] ??
                0) as num;
    final remaining =
        (pkg['remaining_visits'] ??
                pkg['available_visits'] ??
                (total > completed ? total - completed : 0)) as num;
    final progress =
        total > 0 ? (completed / total).clamp(0.0, 1.0) : 0.0;
    final sessions = (pkg['visits'] ?? pkg['sessions']) as List<dynamic>?;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.borderStrong),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  name,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color:
                      context.customColors.brandPrimary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  "${(progress * 100).toInt()}%",
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.brandPrimary,
                  ),
                ),
              ),
            ],
          ),
          if (policy.isNotEmpty) ...[
            hGap4,
            Text(
              "${isAr ? 'رقم البوليصة / الكود' : 'Policy #'}: $policy",
              style: TextStyle(
                fontSize: 11.sp,
                color: context.customColors.textMuted,
              ),
            ),
          ],
          hGap12,
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8.h,
              backgroundColor: context.customColors.surfaceMuted,
              valueColor: AlwaysStoppedAnimation<Color>(
                context.customColors.brandPrimary,
              ),
            ),
          ),
          hGap12,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildPackageMetric(
                label: isAr ? "إجمالي الزيارات" : "Total",
                value: "$total",
                color: context.customColors.textPrimary,
              ),
              _buildPackageMetric(
                label: isAr ? "المكتملة" : "Completed",
                value: "$completed",
                color: context.customColors.success,
              ),
              _buildPackageMetric(
                label: isAr ? "المتبقية" : "Remaining",
                value: "$remaining",
                color: context.customColors.brandPrimary,
              ),
            ],
          ),
          if (sessions != null && sessions.isNotEmpty) ...[
            const Divider(height: 20),
            Text(
              isAr ? "الزيارات التابعة للباقة:" : "Package Visits:",
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textPrimary,
              ),
            ),
            hGap8,
            ...sessions.map((s) {
              final sMap =
                  s is Map<String, dynamic> ? s : <String, dynamic>{};
              final isCompleted = sMap['status'] == 'completed';
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 4.h),
                child: Row(
                  children: [
                    Icon(
                      isCompleted ? Icons.check_circle : Icons.schedule,
                      size: 16,
                      color: isCompleted
                          ? context.customColors.success
                          : context.customColors.warning,
                    ),
                    wGap8,
                    Expanded(
                      child: Text(
                        (sMap['title'] ??
                                sMap['service'] ??
                                sMap['date'] ??
                                '')
                            .toString(),
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.customColors.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      (sMap['status'] ?? '').toString().toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w700,
                        color: context.customColors.textMuted,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  Widget _buildPackageMetric({
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            color: context.customColors.textMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildPreviousReports(
    List<Map<String, dynamic>> reports,
    List<DoctorPatientVisit>? visits,
  ) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final hasReports = reports.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.summarize_outlined,
              size: 20,
              color: context.customColors.brandPrimary,
            ),
            wGap8,
            Text(
              isAr
                  ? "التقارير الطبية السابقة للزيارات"
                  : "Previous Visit Reports",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ],
        ),
        hGap12,
        if (!hasReports)
          Container(
            padding: EdgeInsets.all(16.r),
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: context.customColors.border),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.assignment_late_outlined,
                  color: context.customColors.textMuted,
                  size: 20,
                ),
                wGap12,
                Expanded(
                  child: Text(
                    isAr
                        ? "لا توجد تقارير طبية سابقة معتمدة حتى الآن لهذا المريض"
                        : "No previous clinical reports on file for this patient",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          ...reports.map((report) => _buildReportCard(report, isAr)),
      ],
    );
  }

  Widget _buildReportCard(Map<String, dynamic> report, bool isAr) {
    final title = (report['title'] ??
            report['service'] ??
            report['reason'] ??
            (isAr ? 'تقرير زيارة سريرية' : 'Clinical Visit Report'))
        .toString();
    final date = (report['created_at'] ??
            report['date'] ??
            report['visit_date'] ??
            '')
        .toString();
    final complaint =
        (report['chief_complaint'] ?? report['complaint'] ?? '').toString();
    final assessment = (report['assessment'] ??
            report['diagnosis'] ??
            report['findings'] ??
            '')
        .toString();
    final treatment = (report['treatment_given'] ??
            report['treatment'] ??
            report['notes'] ??
            '')
        .toString();
    final doctorName =
        (report['doctor_name'] ?? report['provider_name'] ?? '').toString();

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.borderStrong),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),
              if (date.isNotEmpty)
                Text(
                  date.length > 10 ? date.substring(0, 10) : date,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
            ],
          ),
          if (doctorName.isNotEmpty) ...[
            hGap4,
            Text(
              "${isAr ? 'الطبيب المعالج' : 'Doctor'}: $doctorName",
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: context.customColors.brandPrimary,
              ),
            ),
          ],
          if (complaint.isNotEmpty) ...[
            hGap8,
            _buildReportSnippet(
              label: isAr ? "الشكوى الرئيسية" : "Chief Complaint",
              value: complaint,
            ),
          ],
          if (assessment.isNotEmpty) ...[
            hGap6,
            _buildReportSnippet(
              label: isAr ? "التشخيص / التقييم" : "Assessment",
              value: assessment,
            ),
          ],
          if (treatment.isNotEmpty) ...[
            hGap6,
            _buildReportSnippet(
              label: isAr ? "العلاج والتوصيات" : "Treatment Given",
              value: treatment,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReportSnippet({
    required String label,
    required String value,
  }) {
    return Container(
      padding: EdgeInsets.all(8.r),
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.customColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              color: context.customColors.textMuted,
            ),
          ),
          hGap2,
          Text(
            value,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: context.customColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVitalsSummary(List<Map<String, dynamic>> vitals) {
    if (vitals.isEmpty) return const SizedBox.shrink();
    final latest = vitals.first;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    final bpSystolic = latest['bp_systolic'] ?? latest['systolic'];
    final bpDiastolic = latest['bp_diastolic'] ?? latest['diastolic'];
    final heartRate = latest['heart_rate'] ?? latest['pulse'];
    final temp = latest['temp_c'] ?? latest['temperature'];
    final spo2 = latest['spo2'] ?? latest['oxygen_saturation'];
    final glucose = latest['glucose_mgdl'] ?? latest['glucose'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.monitor_heart_rounded,
              size: 20,
              color: context.customColors.danger,
            ),
            wGap8,
            Text(
              isAr ? "ملخص العلامات الحيوية الأخيرة" : "Recent Vital Signs",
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
            color: context.customColors.surface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: context.customColors.borderStrong),
          ),
          child: Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: [
              if (bpSystolic != null && bpDiastolic != null)
                _buildVitalMetric(
                  icon: Icons.speed,
                  label: isAr ? "ضغط الدم" : "BP",
                  value: "$bpSystolic/$bpDiastolic",
                  unit: "mmHg",
                ),
              if (heartRate != null)
                _buildVitalMetric(
                  icon: Icons.favorite,
                  label: isAr ? "النبض" : "Heart Rate",
                  value: "$heartRate",
                  unit: "bpm",
                ),
              if (temp != null)
                _buildVitalMetric(
                  icon: Icons.thermostat,
                  label: isAr ? "الحرارة" : "Temp",
                  value: "$temp",
                  unit: "°C",
                ),
              if (spo2 != null)
                _buildVitalMetric(
                  icon: Icons.air,
                  label: isAr ? "الأكسجين" : "SpO2",
                  value: "$spo2",
                  unit: "%",
                ),
              if (glucose != null)
                _buildVitalMetric(
                  icon: Icons.bloodtype,
                  label: isAr ? "السكر" : "Glucose",
                  value: "$glucose",
                  unit: "mg/dL",
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVitalMetric({
    required IconData icon,
    required String label,
    required String value,
    required String unit,
  }) {
    return Container(
      width: 140.w,
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: context.customColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: context.customColors.brandPrimary),
          wGap8,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
                Text(
                  "$value $unit",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentMedications(List<Map<String, dynamic>> medications) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  isAr
                      ? "الوصفات الطبية والعلاج"
                      : "Prescriptions & Medications",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ],
            ),
            TextButton.icon(
              onPressed: () => _showAddPrescriptionSheet(isAr),
              icon: const Icon(Icons.add_circle_outline, size: 16),
              label: Text(
                isAr ? "إضافة علاج" : "Add Rx",
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: TextButton.styleFrom(
                foregroundColor: context.customColors.brandPrimary,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              ),
            ),
          ],
        ),
        hGap12,
        if (medications.isEmpty)
          Container(
            padding: EdgeInsets.all(16.r),
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: context.customColors.border),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.medication_outlined,
                  color: context.customColors.textMuted,
                  size: 20,
                ),
                wGap12,
                Expanded(
                  child: Text(
                    isAr
                        ? "لا توجد وصفات طبية أو أدوية نشطة مسجلة حالياً"
                        : "No active prescriptions or medications recorded",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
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
                        Container(
                          padding: EdgeInsets.all(8.r),
                          decoration: BoxDecoration(
                            color: context.customColors.accentBlueBg,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.medication_liquid_outlined,
                            size: 18,
                            color: context.customColors.accentBlue,
                          ),
                        ),
                        wGap12,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (medications[i]['name'] ??
                                        medications[i]['medication_name'] ??
                                        medications[i]['title'] ??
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
                                  if (medications[i]['dosage'] != null ||
                                      medications[i]['dose'] != null)
                                    (medications[i]['dosage'] ??
                                            medications[i]['dose'])
                                        .toString(),
                                  if (medications[i]['frequency'] != null)
                                    medications[i]['frequency'].toString(),
                                  if (medications[i]['duration_days'] != null)
                                    "${medications[i]['duration_days']} ${isAr ? 'أيام' : 'days'}",
                                ].join(' • '),
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  color: context.customColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 3.h,
                          ),
                          decoration: BoxDecoration(
                            color: context.customColors.successBg,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            isAr ? "نشط" : "Active",
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w700,
                              color: context.customColors.success,
                            ),
                          ),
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

  Future<void> _showAddPrescriptionSheet(bool isAr) async {
    final medNameController = TextEditingController();
    final doseController = TextEditingController();
    final freqController = TextEditingController();
    final durationController = TextEditingController();
    final notesController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
          left: 20.w,
          right: 20.w,
          top: 20.h,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isAr
                          ? "إضافة وصفة طبية / علاج"
                          : "Add Prescription / Treatment",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(sheetContext),
                    ),
                  ],
                ),
                hGap16,
                TextFormField(
                  controller: medNameController,
                  decoration: InputDecoration(
                    labelText:
                        isAr ? "اسم الدواء / العلاج *" : "Medication Name *",
                    hintText:
                        isAr ? "مثال: Panadol 500mg" : "e.g. Panadol 500mg",
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? (isAr
                          ? "يرجى كتابة اسم الدواء"
                          : "Please enter medication name")
                      : null,
                ),
                hGap12,
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: doseController,
                        decoration: InputDecoration(
                          labelText: isAr ? "الجرعة" : "Dose",
                          hintText: isAr ? "مثال: 500 ملغ" : "e.g. 500mg",
                        ),
                      ),
                    ),
                    wGap12,
                    Expanded(
                      child: TextFormField(
                        controller: freqController,
                        decoration: InputDecoration(
                          labelText: isAr ? "التكرار" : "Frequency",
                          hintText:
                              isAr ? "مثال: مرتين يومياً" : "e.g. Twice daily",
                        ),
                      ),
                    ),
                  ],
                ),
                hGap12,
                TextFormField(
                  controller: durationController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: isAr ? "المدة (بالأيام)" : "Duration (days)",
                    hintText: isAr ? "مثال: 7" : "e.g. 7",
                  ),
                ),
                hGap12,
                TextFormField(
                  controller: notesController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: isAr
                        ? "تعليمات الاستخدام / ملاحظات"
                        : "Instructions / Notes",
                    hintText: isAr
                        ? "مثال: يؤخذ بعد الأكل مع كوب ماء"
                        : "e.g. Take after meals",
                  ),
                ),
                hGap24,
                ElevatedButton(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;
                    Navigator.pop(sheetContext);
                    final success = await context
                        .read<PatientProfileCubit>()
                        .addPrescription(
                      widget.patientId,
                      {
                        'medication_name': medNameController.text.trim(),
                        'dose': doseController.text.trim(),
                        'frequency': freqController.text.trim(),
                        'duration_days': durationController.text.trim(),
                        'instructions': notesController.text.trim(),
                      },
                    );
                    if (mounted) {
                      AppHelper.showToast(
                        success
                            ? (isAr
                                ? "تم حفظ الوصفة الطبية بنجاح"
                                : "Prescription added successfully")
                            : (isAr
                                ? "فشل حفظ الوصفة"
                                : "Failed to add prescription"),
                        isError: !success,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.customColors.brandPrimary,
                    foregroundColor: context.customColors.onBrandPrimary,
                    minimumSize: Size(double.infinity, 48.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    isAr ? "حفظ وإرسال الوصفة" : "Save Prescription",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                hGap24,
              ],
            ),
          ),
        ),
      ),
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
          onTap: () => Navigator.pushNamed(
            context,
            clinicalFormsPageRoute,
            arguments: widget.patientId,
          ),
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
