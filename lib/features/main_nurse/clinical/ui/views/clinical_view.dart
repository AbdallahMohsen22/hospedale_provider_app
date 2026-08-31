import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_nurse/clinical/data/models/nurse_journal_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/clinical/logic/nurse_journal_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/clinical/logic/nurse_journal_state.dart';

/// "Select Journal" - backed by the real GET /nurse/journal-filters and
/// GET /nurse/journals endpoints.
class ClinicalView extends StatefulWidget {
  const ClinicalView({super.key});

  @override
  State<ClinicalView> createState() => _ClinicalViewState();
}

class _ClinicalViewState extends State<ClinicalView> {
  final _searchController = TextEditingController();
  String? _selectedSite;
  String? _selectedDepartment;
  bool _searched = false;

  @override
  void initState() {
    super.initState();
    context.read<NurseJournalCubit>().loadFilters();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search() {
    setState(() => _searched = true);
    context.read<NurseJournalCubit>().search(
      site: _selectedSite,
      department: _selectedDepartment,
      query: _searchController.text.trim().isEmpty
          ? null
          : _searchController.text.trim(),
    );
  }

  void _openJournal(NurseJournalItem journal) {
    if (journal.journalId == null) return;
    context.read<NurseJournalCubit>().getDetail(journal.journalId!);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) {
        return BlocProvider.value(
          value: context.read<NurseJournalCubit>(),
          child: DraggableScrollableSheet(
            initialChildSize: 0.6,
            minChildSize: 0.4,
            maxChildSize: 0.9,
            expand: false,
            builder: (context, scrollController) {
              return BlocBuilder<NurseJournalCubit, NurseJournalState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    detailLoading: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    detailError: (message) => Center(child: Text(message)),
                    detailSuccess: (detail) => SingleChildScrollView(
                      controller: scrollController,
                      padding: EdgeInsets.all(20.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            detail.journalName ??
                                detail.title ??
                                journal.journalName ??
                                journal.title ??
                                '',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w800,
                              color: context.customColors.textPrimary,
                            ),
                          ),
                          if (detail.patientName != null) ...[
                            hGap4,
                            Text(
                              detail.patientName!,
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: context.customColors.textSecondary,
                              ),
                            ),
                          ],
                          hGap12,
                          if (detail.department != null)
                            _detailField(
                              context,
                              context.tr.journal_department_label,
                              detail.department!,
                            ),
                          if (detail.policyTypes != null)
                            _detailField(
                              context,
                              context.tr.select_journal_title,
                              detail.policyTypes!,
                            ),
                          if (detail.patientHomeAddress != null)
                            _detailField(
                              context,
                              context.tr.home_visit_address_label,
                              detail.patientHomeAddress!,
                            ),
                          if (detail.typedBy != null)
                            _detailField(
                              context,
                              context.tr.nurse,
                              detail.typedBy!,
                            ),
                          if (detail.lastEntry != null)
                            _detailField(
                              context,
                              context.tr.est_time_label,
                              detail.lastEntry!,
                            ),
                          hGap16,
                          Text(
                            detail.notes ??
                                context.tr.clinical_not_available_yet,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: context.customColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    orElse: () => const SizedBox.shrink(),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.scaffoldBackground,
        elevation: 0,
        centerTitle: false,
        title: Text(
          context.tr.select_journal_title,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.select_journal_subtitle,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.customColors.textSecondary,
                ),
              ),
              hGap16,
              _buildCard(
                child: BlocBuilder<NurseJournalCubit, NurseJournalState>(
                  buildWhen: (previous, current) => current.maybeMap(
                    filtersSuccess: (_) => true,
                    orElse: () => false,
                  ),
                  builder: (context, state) {
                    final filters = state.maybeWhen(
                      filtersSuccess: (filters) => filters,
                      orElse: () => null,
                    );
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFieldLabel(context.tr.search),
                        hGap6,
                        TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: context.tr.clinical_search_hint,
                            hintStyle: TextStyle(
                              color: context.customColors.hintDisabled,
                              fontSize: 13.sp,
                            ),
                            prefixIcon: Icon(
                              Icons.search,
                              color: context.customColors.textMuted,
                            ),
                            counter: const Offstage(),
                          ),
                        ),
                        hGap16,
                        _buildFieldLabel(context.tr.journal_site_label),
                        hGap6,
                        _buildDropdown(
                          hint: context.tr.select_site_hint,
                          value: _selectedSite,
                          items: filters?.sites ?? const [],
                          onChanged: (v) => setState(() => _selectedSite = v),
                        ),
                        hGap16,
                        _buildFieldLabel(context.tr.journal_department_label),
                        hGap6,
                        _buildDropdown(
                          hint: context.tr.select_department_hint,
                          value: _selectedDepartment,
                          items: filters?.departments ?? const [],
                          onChanged: (v) =>
                              setState(() => _selectedDepartment = v),
                        ),
                        hGap20,
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _search,
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  context.customColors.brandPrimary,
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            child: Text(
                              context.tr.search,
                              style: TextStyle(
                                color: context.customColors.onBrandPrimary,
                                fontWeight: FontWeight.w700,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              hGap16,
              _buildCard(
                child: BlocBuilder<NurseJournalCubit, NurseJournalState>(
                  buildWhen: (previous, current) => current.maybeMap(
                    searchLoading: (_) => true,
                    searchSuccess: (_) => true,
                    searchError: (_) => true,
                    orElse: () => false,
                  ),
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.tr.journal_search_results_label,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w800,
                            color: context.customColors.textPrimary,
                          ),
                        ),
                        hGap16,
                        state.maybeWhen(
                          searchLoading: () => Padding(
                            padding: EdgeInsets.symmetric(vertical: 24.h),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                          searchError: (message) =>
                              Center(child: Text(message)),
                          searchSuccess: (journals) {
                            if (journals.isEmpty) {
                              return _buildEmptyResults(context, _searched);
                            }
                            return Column(
                              children: journals
                                  .map((j) => _buildJournalRow(context, j))
                                  .toList(),
                            );
                          },
                          orElse: () => _buildEmptyResults(context, false),
                        ),
                      ],
                    );
                  },
                ),
              ),
              hGap100,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyResults(BuildContext context, bool searched) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 24.h),
        child: Column(
          children: [
            Icon(
              Icons.menu_book_outlined,
              size: 48.sp,
              color: context.customColors.hintDisabled,
            ),
            hGap12,
            Text(
              searched
                  ? context.tr.no_waiting_patients
                  : context.tr.clinical_not_available_yet,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: context.customColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJournalRow(BuildContext context, NurseJournalItem journal) {
    return InkWell(
      onTap: () => _openJournal(journal),
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: context.customColors.accentBlueBg,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.folder_outlined,
                size: 18.sp,
                color: context.customColors.accentBlue,
              ),
            ),
            wGap12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    journal.journalName ??
                        journal.title ??
                        journal.patientName ??
                        '',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      color: context.customColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (journal.updatedAtHuman != null)
                    Text(
                      journal.updatedAtHuman!,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: context.customColors.textMuted,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailField(BuildContext context, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90.w,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: context.customColors.textMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.customColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w600,
        color: context.customColors.textSecondary,
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      items: items
          .map((item) => DropdownMenuItem(value: item, child: Text(item)))
          .toList(),
      onChanged: items.isEmpty ? null : onChanged,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: context.customColors.hintDisabled,
          fontSize: 13.sp,
        ),
      ),
    );
  }
}
