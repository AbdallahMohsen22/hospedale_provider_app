import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/data/models/allergy_model.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/logic/allergies_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/logic/allergies_state.dart';
import 'package:toastification/toastification.dart';

class AllergiesView extends StatefulWidget {
  const AllergiesView({super.key});

  @override
  State<AllergiesView> createState() => _AllergiesViewState();
}

class _AllergiesViewState extends State<AllergiesView> {
  @override
  void initState() {
    super.initState();
    context.read<AllergiesCubit>().getPatientAllergies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.my_allergies_title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () => _showAddAllergyDialog(context),
            icon: Container(
              padding: EdgeInsets.all(6.r),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: AppColors.primaryColor),
            ),
          ),
          wGap12,
        ],
      ),
      body: BlocConsumer<AllergiesCubit, AllergiesState>(
        listener: (context, state) {
          state.maybeWhen(
            addAllergySuccess: (message) {
              context.defaultSnackBar(
                title: context.tr.success,
                description: message,
                type: ToastificationType.success,
              );
              context.read<AllergiesCubit>().getPatientAllergies();
            },
            addAllergyError: (message) {
              context.defaultSnackBar(
                title: "Error",
                description: message,
                type: ToastificationType.error,
              );
            },
            deleteAllergySuccess: (message) {
              context.defaultSnackBar(
                title: context.tr.remove,
                description: message,
                type: ToastificationType.success,
              );
              context.read<AllergiesCubit>().getPatientAllergies();
            },
            deleteAllergyError: (message) {
              context.defaultSnackBar(
                title: "Error",
                description: message,
                type: ToastificationType.error,
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            getPatientAllergiesLoading: () =>
                const Center(child: CircularProgressIndicator()),
            getPatientAllergiesError: (message) => Center(child: Text(message)),
            getPatientAllergiesSuccess: (allergies) {
              if (allergies.isEmpty) {
                return _buildEmptyState();
              }
              return ListView.separated(
                padding: EdgeInsets.all(16.r),
                itemCount: allergies.length,
                separatorBuilder: (context, index) => hGap16,
                itemBuilder: (context, index) {
                  return _AllergyCard(allergy: allergies[index]);
                },
              );
            },
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.medical_information_outlined,
            size: 60.sp,
            color: const Color(0xFF94A3B8),
          ),
          hGap24,
          Text(
            context.tr.no_allergies_listed,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
            ),
          ),
          hGap8,
          Text(
            context.tr.keep_profile_updated_desc,
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF64748B),
            ),
          ),
          hGap32,
          ElevatedButton.icon(
            onPressed: () => _showAddAllergyDialog(context),
            icon: const Icon(Icons.add),
            label: Text(context.tr.add_allergy_button),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddAllergyDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) => BlocProvider.value(
        value: context.read<AllergiesCubit>(),
        child: const _AddAllergyBottomSheet(),
      ),
    );
  }
}

class _AllergyCard extends StatelessWidget {
  const _AllergyCard({required this.allergy});
  final AllergyModel allergy;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      allergy.name ?? context.tr.unknown_allergy,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    hGap4,
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: _getCategoryColor(
                          allergy.category,
                        ).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        (allergy.category ?? context.tr.general_label)
                            .toUpperCase(),
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          color: _getCategoryColor(allergy.category),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _confirmDelete(context),
                icon: const Icon(Icons.delete_outline, color: Colors.red),
              ),
            ],
          ),
          hGap12,
          _buildInfoRow(
            Icons.warning_amber_rounded,
            context.tr.severity_label,
            allergy.pivot?.severity ?? context.tr.un_known,
          ),
          hGap8,
          _buildInfoRow(
            Icons.description_outlined,
            context.tr.reaction_label,
            allergy.pivot?.reaction ?? context.tr.no_description,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16.sp, color: const Color(0xFF64748B)),
        wGap8,
        RichText(
          text: TextSpan(
            style: TextStyle(fontSize: 11.sp, color: AppColors.primaryColor),
            children: [
              TextSpan(
                text: label,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              TextSpan(text: value),
            ],
          ),
        ),
      ],
    );
  }

  Color _getCategoryColor(String? category) {
    switch (category?.toLowerCase()) {
      case 'drug':
        return Colors.blue;
      case 'food':
        return Colors.orange;
      case 'environment':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.tr.delete_allergy_title),
        content: Text(context.tr.delete_allergy_confirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.tr.cancel_button),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<AllergiesCubit>().deletePatientAllergy(allergy.id!);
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

class _AddAllergyBottomSheet extends StatefulWidget {
  const _AddAllergyBottomSheet();

  @override
  State<_AddAllergyBottomSheet> createState() => _AddAllergyBottomSheetState();
}

class _AddAllergyBottomSheetState extends State<_AddAllergyBottomSheet> {
  AllergyModel? _selectedAllergy;
  int? _selectedAllergyId;
  String _severity = 'moderate';
  final TextEditingController _reactionController = TextEditingController();
  final TextEditingController _customAllergyController =
      TextEditingController();
  bool _isOtherSelected = false;

  @override
  void initState() {
    super.initState();
    context.read<AllergiesCubit>().getAllAllergies();
  }

  @override
  void dispose() {
    _reactionController.dispose();
    _customAllergyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.fromLTRB(
        24.w,
        24.h,
        24.w,
        MediaQuery.of(context).viewInsets.bottom + 24.h,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.tr.add_new_allergy_title,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            hGap20,
            Text(context.tr.select_allergy_type, style: _labelStyle()),
            hGap8,
            BlocBuilder<AllergiesCubit, AllergiesState>(
              buildWhen: (previous, current) => current.maybeWhen(
                getAllAllergiesLoading: () => true,
                getAllAllergiesSuccess: (_) => true,
                getAllAllergiesError: (_) => true,
                orElse: () => false,
              ),
              builder: (context, state) {
                return state.maybeWhen(
                  getAllAllergiesLoading: () =>
                      const Center(child: CircularProgressIndicator()),
                  getAllAllergiesSuccess: (allergies) {
                    final hasOther = allergies.any(
                      (a) =>
                          a.name?.toLowerCase() == 'other' ||
                          a.name?.toLowerCase() == 'others',
                    );

                    final itemsList = List<AllergyModel>.from(allergies);
                    final AllergyModel otherSentinel;

                    if (hasOther) {
                      otherSentinel = allergies.firstWhere(
                        (a) =>
                            a.name?.toLowerCase() == 'other' ||
                            a.name?.toLowerCase() == 'others',
                      );
                    } else {
                      otherSentinel = AllergyModel(
                        id: -999,
                        name: context.tr.other,
                      );
                      itemsList.add(otherSentinel);
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              isExpanded: true,
                              hint: Text(context.tr.choose_from_list),
                              value: _selectedAllergyId,
                              items: itemsList
                                  .map(
                                    (a) => DropdownMenuItem<int>(
                                      value: a.id,
                                      child: Text(a.name ?? ""),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) {
                                setState(() {
                                  _selectedAllergyId = val;
                                  final selected = itemsList.firstWhere(
                                    (a) => a.id == val,
                                  );
                                  _selectedAllergy = selected;
                                  _isOtherSelected =
                                      selected.id == otherSentinel.id ||
                                      selected.name?.toLowerCase() == 'other' ||
                                      selected.name?.toLowerCase() == 'others';
                                });
                              },
                            ),
                          ),
                        ),
                        if (_isOtherSelected) ...[
                          hGap20,
                          Text(
                            context.tr.custom_allergy_name,
                            style: _labelStyle(),
                          ),
                          hGap8,
                          TextField(
                            controller: _customAllergyController,
                            decoration: InputDecoration(
                              hintText: context.tr.write_your_allergy_hint,
                              filled: true,
                              fillColor: const Color(0xFFF1F5F9),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                  orElse: () => Text(context.tr.failed_load_allergies),
                );
              },
            ),
            hGap20,
            Text(context.tr.severity_title, style: _labelStyle()),
            hGap8,
            Row(
              children: ['mild', 'moderate', 'severe']
                  .map(
                    (s) => Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _severity = s),
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 4.w),
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          decoration: BoxDecoration(
                            color: _severity == s
                                ? AppColors.primaryColor
                                : const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Center(
                            child: Text(
                              s.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w800,
                                color: _severity == s
                                    ? Colors.white
                                    : const Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            hGap20,
            Text(context.tr.reaction_desc_label, style: _labelStyle()),
            hGap8,
            TextField(
              controller: _reactionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: context.tr.describe_reaction_hint,
                filled: true,
                fillColor: const Color(0xFFF1F5F9),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            hGap32,
            BlocBuilder<AllergiesCubit, AllergiesState>(
              builder: (context, state) {
                final isLoading = state.maybeWhen(
                  addAllergyLoading: () => true,
                  orElse: () => false,
                );
                final isButtonDisabled =
                    isLoading ||
                    _selectedAllergy == null ||
                    (_isOtherSelected &&
                        _customAllergyController.text.trim().isEmpty);

                return SizedBox(
                  width: double.infinity,
                  height: 44.h,
                  child: ElevatedButton(
                    onPressed: isButtonDisabled
                        ? null
                        : () {
                            final int finalAllergyId;
                            final String finalReaction;

                            if (_isOtherSelected) {
                              finalAllergyId = _selectedAllergy!.id == -999
                                  ? (context
                                        .read<AllergiesCubit>()
                                        .state
                                        .maybeWhen(
                                          getAllAllergiesSuccess: (list) =>
                                              list.isNotEmpty
                                              ? list.first.id!
                                              : 1,
                                          orElse: () => 1,
                                        ))
                                  : _selectedAllergy!.id!;

                              final customName = _customAllergyController.text
                                  .trim();
                              final reactionDesc = _reactionController.text
                                  .trim();
                              finalReaction = reactionDesc.isNotEmpty
                                  ? "$customName: $reactionDesc"
                                  : customName;
                            } else {
                              finalAllergyId = _selectedAllergy!.id!;
                              finalReaction = _reactionController.text.trim();
                            }

                            context.read<AllergiesCubit>().addPatientAllergy(
                              allergyId: finalAllergyId,
                              severity: _severity,
                              reaction: finalReaction,
                            );
                            Navigator.pop(context);
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            context.tr.save_allergy_button,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  TextStyle _labelStyle() => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    color: const Color(0xFF64748B),
  );
}
