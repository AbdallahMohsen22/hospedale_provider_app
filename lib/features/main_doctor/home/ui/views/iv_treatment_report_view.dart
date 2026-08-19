import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_details_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_state.dart';

class IVTreatmentReportView extends StatefulWidget {
  const IVTreatmentReportView({required this.visitId, super.key});
  final int visitId;

  @override
  State<IVTreatmentReportView> createState() => _IVTreatmentReportViewState();
}

class _IVTreatmentReportViewState extends State<IVTreatmentReportView> {
  static const _fallbackFluids = [
    "Normal Saline",
    "Multivitamin",
    "Lactated Ringer",
    "Dextrose 5%",
  ];
  static const _sites = ["L. Forearm", "R. Forearm", "L. Hand", "R. Hand"];

  final _batchController = TextEditingController();
  final _dripRateController = TextEditingController();

  List<Map<String, dynamic>> _fluids = [];
  String? _selectedFluidId;
  String _selectedFluidLabel = "";
  String _selectedSite = "R. Forearm";
  VisitDetailsData? visitDetails;

  @override
  void initState() {
    super.initState();
    context.read<AssignmentsCubit>().getVisitDetails(widget.visitId);
    context.read<AssignmentsCubit>().getIvFluidsCatalogue();
  }

  @override
  void dispose() {
    _batchController.dispose();
    _dripRateController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_selectedFluidLabel.isEmpty) {
      AppHelper.showToast(context.tr.select_fluid_type, isError: true);
      return;
    }
    context.read<AssignmentsCubit>().submitIvReport(widget.visitId, {
      if (_selectedFluidId != null) 'fluid_type_id': _selectedFluidId,
      'fluid_type': _selectedFluidLabel,
      'batch_number': _batchController.text,
      'drip_rate': _dripRateController.text,
      'insertion_site': _selectedSite,
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AssignmentsCubit, AssignmentsState>(
      listener: (context, state) {
        state.maybeWhen(
          getVisitDetailsSuccess: (details) =>
              setState(() => visitDetails = details),
          getIvFluidsSuccess: (fluids) => setState(() => _fluids = fluids),
          submitIvReportSuccess: () {
            AppHelper.showToast(context.tr.iv_report_submitted);
            Navigator.pop(context);
          },
          submitIvReportError: (message) =>
              AppHelper.showToast(message, isError: true),
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isSubmitting = state.maybeWhen(
          submitIvReportLoading: () => true,
          orElse: () => false,
        );
        final fluidOptions = _fluids.isNotEmpty
            ? _fluids
                  .map(
                    (f) => (f['name'] ?? f['label'] ?? '').toString(),
                  )
                  .where((s) => s.isNotEmpty)
                  .toList()
            : _fallbackFluids;

        return Scaffold(
          backgroundColor: context.customColors.scaffoldBackground,
          appBar: AppBar(
            backgroundColor: context.customColors.surface,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                size: 16,
                color: context.customColors.textPrimary,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              context.tr.iv_treatment_report_title,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
            ),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPatientHeader(),
                hGap24,
                _buildSectionLabel(context.tr.iv_fluid_type_caps),
                hGap12,
                _buildFluidSelection(fluidOptions),
                hGap24,
                Row(
                  children: [
                    Expanded(
                      child: _buildInputField(
                        context.tr.batch_number_caps,
                        _batchController,
                      ),
                    ),
                    wGap16,
                    Expanded(
                      child: _buildInputField(
                        context.tr.drip_rate_caps,
                        _dripRateController,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                hGap24,
                _buildSectionLabel(context.tr.insertion_site_caps),
                hGap12,
                _buildInsertionSiteGrid(),
                hGap100,
              ],
            ),
          ),
          bottomNavigationBar: _buildBottomButton(isSubmitting),
        );
      },
    );
  }

  Widget _buildPatientHeader() {
    final patient = visitDetails?.patient;
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28.r,
            backgroundColor: context.customColors.borderStrong,
            child: Icon(
              Icons.person,
              color: context.customColors.textSecondary,
            ),
          ),
          wGap16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patient?.fullName ?? context.tr.patient,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  "${patient?.age ?? ''} ${context.tr.yrs_label} • ${patient?.bloodType ?? '--'}",
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: context.customColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w800,
        color: context.customColors.textSecondary,
      ),
    );
  }

  Widget _buildFluidSelection(List<String> fluidOptions) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: fluidOptions.length,
      itemBuilder: (context, index) {
        final fluid = fluidOptions[index];
        final isSelected = _selectedFluidLabel == fluid;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedFluidLabel = fluid;
              final match = _fluids.firstWhere(
                (f) => (f['name'] ?? f['label'])?.toString() == fluid,
                orElse: () => const {},
              );
              _selectedFluidId = match['id']?.toString();
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: isSelected
                    ? context.customColors.brandPrimary
                    : context.customColors.borderStrong,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Text(
                  fluid,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: isSelected
                        ? context.customColors.textPrimary
                        : context.customColors.textSecondary,
                  ),
                ),
                if (isSelected)
                  Positioned(
                    right: 8,
                    child: Icon(
                      Icons.check_circle,
                      size: 16,
                      color: context.customColors.textPrimary,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInputField(
    String label,
    TextEditingController controller, {
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textMuted,
          ),
        ),
        hGap8,
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: TextStyle(
            fontSize: 14.sp,
            color: context.customColors.textPrimary,
          ),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),
            filled: true,
            fillColor: context.customColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: context.customColors.borderStrong),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInsertionSiteGrid() {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.customColors.border),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.person,
            size: 120,
            color: context.customColors.hintDisabled.withValues(alpha: 0.5),
          ),
          Column(
            children: [
              Expanded(
                child: Row(
                  children: [
                    _buildSiteButton(_sites[0]),
                    _buildSiteButton(_sites[1]),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    _buildSiteButton(_sites[2]),
                    _buildSiteButton(_sites[3]),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSiteButton(String site) {
    final isSelected = _selectedSite == site;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedSite = site),
        child: Container(
          margin: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: isSelected
                ? context.customColors.brandPrimary.withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isSelected
                  ? context.customColors.brandPrimary
                  : context.customColors.borderStrong,
            ),
          ),
          child: Center(
            child: Text(
              site,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w800,
                color: isSelected
                    ? context.customColors.textPrimary
                    : context.customColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButton(bool isSubmitting) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(color: context.customColors.surface),
      child: SafeArea(
        child: ElevatedButton.icon(
          onPressed: isSubmitting ? null : _submit,
          icon: isSubmitting
              ? SizedBox(
                  width: 18.w,
                  height: 18.h,
                  child: const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : const Icon(Icons.check_circle_outline),
          label: Text(context.tr.submit_iv_report),
          style: ElevatedButton.styleFrom(
            backgroundColor: context.customColors.brandPrimary,
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 60.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
          ),
        ),
      ),
    );
  }
}
