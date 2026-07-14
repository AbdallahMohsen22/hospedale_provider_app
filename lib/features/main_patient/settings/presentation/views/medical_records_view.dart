import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/emr_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/emr_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/emr_state.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class MedicalRecordsView extends StatefulWidget {
  const MedicalRecordsView({super.key});

  @override
  State<MedicalRecordsView> createState() => _MedicalRecordsViewState();
}

class _MedicalRecordsViewState extends State<MedicalRecordsView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.medical_records,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF13354E),
          ),
        ),
        /*actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF13354E)),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(
              Icons.add_circle_outline,
              color: Color(0xFF13354E),
            ),
            onPressed: () {},
          ),
          wGap8,
        ],*/
      ),
      body: BlocBuilder<EmrCubit, EmrState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  hGap16,
                  Text(
                    context.tr.fetching_clinical_records,
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            error: (message) => Center(
              child: Padding(
                padding: EdgeInsets.all(24.r),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline_outlined,
                      color: Colors.red,
                      size: 48,
                    ),
                    hGap16,
                    Text(
                      context.tr.failed_to_load_records,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF13354E),
                      ),
                    ),
                    hGap8,
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                    hGap20,
                    ElevatedButton(
                      onPressed: () => context.read<EmrCubit>().getEmr(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF13354E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        context.tr.retry,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            success: (emrResponse) {
              final records = emrResponse.data ?? [];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  hGap16,
                  _buildActiveVisitCard(records),
                  hGap24,
                  _buildTabBar(),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildEmrListTab(records),
                        _buildEmrListTab(
                          records
                              .where(
                                (r) =>
                                    r.resourceType?.toLowerCase() ==
                                    'observation',
                              )
                              .toList(),
                        ),
                        _buildEmrListTab(
                          records
                              .where(
                                (r) =>
                                    r.resourceType?.toLowerCase() ==
                                    'condition',
                              )
                              .toList(),
                        ),
                        _buildEmrListTab(
                          records
                              .where(
                                (r) =>
                                    r.resourceType?.toLowerCase() ==
                                    'medicationrequest',
                              )
                              .toList(),
                        ),
                        _buildEmrListTab(
                          records
                              .where(
                                (r) =>
                                    r.resourceType?.toLowerCase() ==
                                    'procedure',
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildActiveVisitCard(List<EmrRecord> records) {
    // Find unique doctors in the EMR records
    final doctors = records
        .map((r) => r.doctor)
        .where((d) => d != null)
        .map((d) => d!.name)
        .toSet()
        .toList();
    final providerName = doctors.isNotEmpty ? "Dr. ${doctors.first}" : "";

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF10B981),
                  shape: BoxShape.circle,
                ),
              ),
              wGap8,
              Text(
                context.tr.clinical_portal_active,
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF10B981),
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          hGap12,
          Text(
            providerName,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          hGap8,
          Text(
            context.tr.clinical_portal_desc,
            style: TextStyle(
              fontSize: 13.sp,
              color: const Color(0xFF94A3B8),
              height: 1.4,
            ),
          ),
          /*hGap20,
          ElevatedButton.icon(
            onPressed: () {
              AppHelper.showToast(
                "Medical records shared with clinician successfully",
              );
            },
            icon: const Icon(
              Icons.share_outlined,
              size: 18,
              color: Color(0xFF1E293B),
            ),
            label: const Text(
              "Share records with provider",
              style: TextStyle(color: Color(0xFF1E293B)),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF1E293B),
              minimumSize: Size(double.infinity, 50.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 0,
              textStyle: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),*/
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        labelColor: const Color(0xFF13354E),
        unselectedLabelColor: const Color(0xFF94A3B8),
        indicatorColor: const Color(0xFF13354E),
        indicatorWeight: 3,
        labelStyle: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w800,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
        ),
        tabs: [
          Tab(text: context.tr.emr_tab_all),
          Tab(text: context.tr.emr_tab_observation),
          Tab(text: context.tr.emr_tab_condition),
          Tab(text: context.tr.emr_tab_medication_request),
          Tab(text: context.tr.emr_tab_procedure),
        ],
      ),
    );
  }

  Widget _buildEmrListTab(List<EmrRecord> records) {
    if (records.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.folder_open_outlined,
                size: 48.sp,
                color: const Color(0xFF94A3B8),
              ),
              hGap16,
              Text(
                context.tr.no_clinical_records_found,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      itemCount: records.length,
      itemBuilder: (context, index) {
        return _buildEmrCard(records[index]);
      },
    );
  }

  Widget _buildEmrCard(EmrRecord record) {
    final resourceType = record.resourceType ?? '';
    final isObservation = resourceType.toLowerCase() == 'observation';

    IconData icon = Icons.assignment_outlined;
    Color iconBgColor = const Color(0xFFF1F5F9);
    Color iconColor = const Color(0xFF13354E);

    if (isObservation) {
      icon = Icons.favorite_border_outlined;
      iconBgColor = const Color(0xFFFEF2F2);
      iconColor = const Color(0xFFEF4444);
    } else if (resourceType.toLowerCase() == 'medicationrequest') {
      icon = Icons.medication_outlined;
      iconBgColor = const Color(0xFFECFDF5);
      iconColor = const Color(0xFF10B981);
    } else if (resourceType.toLowerCase() == 'condition') {
      icon = Icons.healing_outlined;
      iconBgColor = const Color(0xFFFEF9C3);
      iconColor = const Color(0xFFCA8A04);
    } else if (resourceType.toLowerCase() == 'procedure') {
      icon = Icons.science_outlined;
      iconBgColor = const Color(0xFFE0F2FE);
      iconColor = const Color(0xFF0284C7);
    }

    String title = record.display ?? context.tr.medical_record;
    String valueText = '';
    String unit = '';
    String category = '';
    String code = '';
    String systemUrl = '';
    String categorySystemUrl = '';

    final data = record.data;
    if (data != null) {
      final codeObj = data['code'];
      if (codeObj is Map) {
        final coding = codeObj['coding'];
        if (coding is List && coding.isNotEmpty) {
          final firstCoding = coding.first;
          if (firstCoding is Map) {
            title = firstCoding['display'] ?? title;
            code = firstCoding['code'] ?? '';
            systemUrl = firstCoding['system'] ?? '';
          }
        }
      }

      final catObj = data['category'];
      if (catObj is List && catObj.isNotEmpty) {
        final firstCat = catObj.first;
        if (firstCat is Map) {
          final coding = firstCat['coding'];
          if (coding is List && coding.isNotEmpty) {
            final firstCoding = coding.first;
            if (firstCoding is Map) {
              category = firstCoding['display'] ?? firstCoding['code'] ?? '';
              categorySystemUrl = firstCoding['system'] ?? '';
            }
          }
        }
      }

      final valQuantity = data['valueQuantity'];
      if (valQuantity is Map) {
        final valNum = valQuantity['value'];
        unit = valQuantity['unit'] ?? valQuantity['code'] ?? '';
        valueText = valNum != null ? valNum.toString() : '';
      } else if (data['valueString'] != null) {
        valueText = data['valueString'].toString();
      }
    }

    if (valueText.isEmpty && !isObservation) {
      valueText = context.tr.prescribed;
    }

    String formattedDate = '';
    if (record.createdAt != null) {
      try {
        final date = DateTime.parse(record.createdAt!);
        final locale = Localizations.localeOf(context).languageCode;
        final dateStr = DateFormat.yMMMd(locale).format(date);
        final timeStr = DateFormat.jm(locale).format(date);
        formattedDate = "$dateStr • $timeStr";
      } catch (_) {
        formattedDate = record.createdAt!;
      }
    }

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Icon(icon, color: iconColor, size: 24.sp),
              ),
              wGap16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF13354E),
                      ),
                    ),
                    hGap4,
                    Text(
                      formattedDate,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFF94A3B8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              if (category.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(30.r),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Text(
                    category.toUpperCase(),
                    style: TextStyle(
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF64748B),
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
            ],
          ),
          hGap16,
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          hGap16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isObservation ? context.tr.emr_recorded_value : context.tr.emr_instruction_status,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                  hGap4,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        valueText,
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF13354E),
                        ),
                      ),
                      if (unit.isNotEmpty) ...[
                        wGap4,
                        Text(
                          unit,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              if (record.doctor != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      context.tr.assigned_provider,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                    hGap4,
                    Row(
                      children: [
                        if (record.doctor!.avatar != null) ...[
                          CircleAvatar(
                            radius: 10.r,
                            backgroundImage: NetworkImage(
                              record.doctor!.avatar!,
                            ),
                          ),
                          wGap8,
                        ],
                        Text(
                          record.doctor!.name ?? '',
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF475569),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
            ],
          ),
          if (categorySystemUrl.isNotEmpty || systemUrl.isNotEmpty) ...[
            hGap16,
            Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: const Color(0xFFF1F5F9)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.language_outlined,
                    size: 16.sp,
                    color: const Color(0xFF0284C7),
                  ),
                  wGap8,
                  Expanded(
                    child: Text(
                      context.tr.emr_coding_label(code.isNotEmpty ? '$code • $title' : title),
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF334155),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      final url = categorySystemUrl.isNotEmpty
                          ? categorySystemUrl
                          : systemUrl;
                      final uri = Uri.parse(url);
                      if (await canLaunchUrl(uri)) {
                        await launchUrl(
                          uri,
                          mode: LaunchMode.externalApplication,
                        );
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Text(
                        context.tr.launch_lexicon,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0284C7),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          hGap16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    record.isSigned ?? false
                        ? Icons.check_circle
                        : Icons.pending_outlined,
                    color: record.isSigned ?? false
                        ? const Color(0xFF10B981)
                        : const Color(0xFFF59E0B),
                    size: 16.sp,
                  ),
                  wGap8,
                  Text(
                    record.isSigned ?? false
                        ? context.tr.clinically_signed
                        : context.tr.awaiting_signature,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: record.isSigned ?? false
                          ? const Color(0xFF10B981)
                          : const Color(0xFFF59E0B),
                    ),
                  ),
                ],
              ),
              if (record.isSigned ?? false && record.signedAt != null)
                Text(
                  context.tr.signed_on(
                    DateFormat.yMMMd(Localizations.localeOf(context).languageCode)
                        .format(DateTime.parse(record.signedAt!)),
                  ),
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentsTab() {
    return ListView(
      padding: EdgeInsets.all(24.w),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.tr.recent_documents,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF13354E),
              ),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.upload_file_outlined, size: 18),
              label: Text(context.tr.upload),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF13354E),
              ),
            ),
          ],
        ),
        hGap16,
        _buildFileItem(
          icon: Icons.description_outlined,
          name: "Annual_Physical_2023.pdf",
          date: "Nov 12, 2023",
          size: "2.4 MB",
        ),
        _buildFileItem(
          icon: Icons.medical_services_outlined,
          name: "Immunization_Record.pdf",
          date: "Oct 28, 2023",
          size: "1.1 MB",
        ),
        _buildFileItem(
          icon: Icons.local_hospital_outlined,
          name: "Specialist_Referral.pdf",
          date: "Sep 15, 2023",
          size: "840 KB",
        ),
        _buildFileItem(
          icon: Icons.badge_outlined,
          name: "Insurance_Card_Front.jpg",
          date: "Aug 02, 2023",
          size: "3.2 MB",
        ),
        hGap24,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.tr.recent_lab_results,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF13354E),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                context.tr.viewAll,
                style: const TextStyle(color: Color(0xFF13354E)),
              ),
            ),
          ],
        ),
        hGap16,
        _buildFileItem(
          icon: Icons.biotech_outlined,
          name: "Blood_Work_Full_Panel.pdf",
          date: "Dec 01, 2023",
          size: "LabCorp",
          trailing: const Icon(
            Icons.download_outlined,
            color: Color(0xFF94A3B8),
          ),
        ),
      ],
    );
  }

  Widget _buildFileItem({
    required IconData icon,
    required String name,
    required String date,
    required String size,
    Widget? trailing,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFF1F5F9)),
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
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: const Color(0xFF13354E), size: 24.sp),
          ),
          wGap16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF13354E),
                  ),
                ),
                hGap4,
                Text(
                  "$date • $size",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
          trailing ?? const Icon(Icons.more_vert, color: Color(0xFF94A3B8)),
        ],
      ),
    );
  }
}
