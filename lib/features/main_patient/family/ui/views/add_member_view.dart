import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/add_family_member_request_body.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/family_member_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_state.dart';
import 'package:intl/intl.dart';

class AddMemberView extends StatefulWidget {
  const AddMemberView({super.key, this.member});
  final FamilyMemberData? member;

  @override
  State<AddMemberView> createState() => _AddMemberViewState();
}

class _AddMemberViewState extends State<AddMemberView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _fullNameController;
  late TextEditingController _nationalIdController;
  late TextEditingController _phoneController;
  late TextEditingController _notesController;

  String? _selectedRelationship;
  String? _selectedBloodType;
  String _selectedGender = "male";
  String _selectedAllergies = "None";
  DateTime? _selectedDOB;

  final List<String> _relationships = [
    "Spouse",
    "Husband",
    "Wife",
    "Parent",
    "Father",
    "Mother",
    "Child",
    "Son",
    "Daughter",
    "Brother",
    "Sister",
    "Sibling",
    "Grandparent",
    "Grandfather",
    "Grandmother",
    "Grandchild",
    "Grandson",
    "Granddaughter",
    "Uncle",
    "Aunt",
    "Nephew",
    "Niece",
    "Cousin",
  ];

  final List<String> _bloodTypes = [
    "A+",
    "B+",
    "A-",
    "B-",
    "AB+",
    "AB-",
    "O+",
    "O-",
  ];
  final List<String> _allergiesOptions = ["Yes", "None"];

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController(text: widget.member?.fullName);
    _nationalIdController = TextEditingController(
      text: widget.member?.nationalId,
    );
    _phoneController = TextEditingController(text: widget.member?.phone);
    _notesController = TextEditingController(text: widget.member?.notes);

    if (widget.member != null) {
      _selectedRelationship = widget.member!.relationship;
      _selectedBloodType = widget.member!.bloodType;
      _selectedGender = widget.member!.gender?.toLowerCase() ?? "male";
      _selectedAllergies = widget.member!.allergies ?? "None";
      if (widget.member!.dateOfBirth != null) {
        try {
          _selectedDOB = DateFormat(
            "yyyy-MM-dd",
            "en",
          ).parse(widget.member!.dateOfBirth!);
        } catch (_) {}
      }
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _nationalIdController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDOB ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDOB) {
      setState(() {
        _selectedDOB = picked;
      });
    }
  }

  void _onSavePressed() {
    if (_formKey.currentState!.validate()) {
      if (_selectedDOB == null) {
        AppHelper.showToast(context.tr.select_dob, isError: true);
        return;
      }
      if (_selectedRelationship == null) {
        AppHelper.showToast(context.tr.select_relationship, isError: true);
        return;
      }
      if (_selectedBloodType == null) {
        AppHelper.showToast(context.tr.select_blood_type, isError: true);
        return;
      }

      final body = AddFamilyMemberRequestBody(
        fullName: _fullNameController.text,
        relationship: _selectedRelationship!,
        dateOfBirth: DateFormat("yyyy-MM-dd", "en").format(_selectedDOB!),
        gender: _selectedGender,
        phone: _phoneController.text,
        bloodType: _selectedBloodType!,
        allergies: _selectedAllergies,
        nationalId: _nationalIdController.text,
        relation: _selectedRelationship!.toLowerCase(),
        notes: _notesController.text.isNotEmpty
            ? _notesController.text
            : "Healthy",
      );

      if (widget.member != null) {
        context.read<FamilyCubit>().updateFamilyMember(
          widget.member!.id!,
          body,
        );
      } else {
        context.read<FamilyCubit>().addFamilyMember(body);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.member != null;

    return BlocListener<FamilyCubit, FamilyState>(
      listener: (context, state) {
        state.whenOrNull(
          addMemberSuccess: (response) {
            AppHelper.showToast(context.tr.member_added_success);
            Navigator.pop(context, true);
          },
          updateMemberSuccess: (response) {
            AppHelper.showToast(context.tr.member_updated_success);
            Navigator.pop(context, true);
          },
          addMemberError: (error) => AppHelper.showToast(error, isError: true),
          updateMemberError: (error) =>
              AppHelper.showToast(error, isError: true),
        );
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: _buildAppBar(context, isEditing),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFieldLabel(context.tr.fullName),
                hGap8,
                _buildTextField(
                  controller: _fullNameController,
                  hint: context.tr.full_name_hint,
                  validator: (value) =>
                      value!.isEmpty ? context.tr.required_field : null,
                ),
                hGap16,
                _buildFieldLabel(context.tr.national_id_number),
                hGap8,
                _buildTextField(
                  controller: _nationalIdController,
                  hint: "Ex : 29203201234567",
                  keyboardType: TextInputType.number,
                  validator: (value) =>
                      value!.isEmpty ? context.tr.required_field : null,
                ),
                hGap16,
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildFieldLabel(context.tr.relationship_label),
                          hGap8,
                          _buildDropdownField(
                            value: _selectedRelationship,
                            items: _relationships,
                            hint: context.tr.select_hint,
                            onChanged: (val) =>
                                setState(() => _selectedRelationship = val),
                          ),
                        ],
                      ),
                    ),
                    wGap16,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildFieldLabel(context.tr.blood_group),
                          hGap8,
                          _buildDropdownField(
                            value: _selectedBloodType,
                            items: _bloodTypes,
                            hint: context.tr.select_hint,
                            onChanged: (val) =>
                                setState(() => _selectedBloodType = val),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                hGap16,
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildFieldLabel(context.tr.dateOfBirth),
                          hGap8,
                          InkWell(
                            onTap: () => _selectDate(context),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 12.h,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                ),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    _selectedDOB != null
                                        ? DateFormat(
                                            "yyyy-MM-dd",
                                            "en",
                                          ).format(_selectedDOB!)
                                        : context.tr.dob_hint,
                                    style: TextStyle(
                                      color: _selectedDOB != null
                                          ? const Color(0xFF13354E)
                                          : const Color(0xFF94A3B8),
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  const Spacer(),
                                  const Icon(
                                    Icons.calendar_month_outlined,
                                    size: 20,
                                    color: Color(0xFF64748B),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    wGap16,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildFieldLabel(context.tr.phoneNumber),
                          hGap8,
                          _buildTextField(
                            controller: _phoneController,
                            hint: "+20...",
                            keyboardType: TextInputType.phone,
                            validator: (value) => value!.isEmpty
                                ? context.tr.required_field
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                hGap16,
                _buildFieldLabel(context.tr.gender),
                hGap8,
                _buildGenderSelection(),
                hGap16,
                _buildFieldLabel(context.tr.allergies_label),
                hGap8,
                _buildChoiceChips(
                  options: [context.tr.yes_label, context.tr.none_label],
                  selected: _selectedAllergies == "Yes"
                      ? context.tr.yes_label
                      : context.tr.none_label,
                  onSelected: (val) => setState(
                    () => _selectedAllergies = val == context.tr.yes_label
                        ? "Yes"
                        : "None",
                  ),
                ),
                hGap16,
                _buildFieldLabel(context.tr.notes_label),
                hGap8,
                _buildTextField(
                  controller: _notesController,
                  hint: context.tr.notes_hint_family,
                  maxLines: 3,
                ),
                hGap24,
                _buildSaveButton(isEditing),
                hGap24,
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isEditing) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        isEditing ? context.tr.edit_member : context.tr.add_member,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w800,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryColor,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      style: TextStyle(fontSize: 12.sp, color: AppColors.primaryColor),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: const Color(0xFF94A3B8), fontSize: 12.sp),
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: Color(0xFF13354E)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String? value,
    required List<String> items,
    required String hint,
    required void Function(String?) onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE2E8F0)),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(
            hint,
            style: TextStyle(color: const Color(0xFF94A3B8), fontSize: 12.sp),
          ),
          isExpanded: true,
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(
                _getRelationshipLabel(item),
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.primaryColor,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  String _getRelationshipLabel(String value) {
    if (value == "A+" ||
        value == "B+" ||
        value == "A-" ||
        value == "B-" ||
        value == "AB+" ||
        value == "AB-" ||
        value == "O+" ||
        value == "O-") {
      return value;
    }

    switch (value.toLowerCase()) {
      case 'spouse':
        return context.tr.relationship_spouse;
      case 'husband':
        return context.tr.relationship_husband;
      case 'wife':
        return context.tr.relationship_wife;
      case 'parent':
        return context.tr.relationship_parent;
      case 'father':
        return context.tr.relationship_father;
      case 'mother':
        return context.tr.relationship_mother;
      case 'child':
        return context.tr.relationship_child;
      case 'son':
        return context.tr.relationship_son;
      case 'daughter':
        return context.tr.relationship_daughter;
      case 'brother':
        return context.tr.relationship_brother;
      case 'sister':
        return context.tr.relationship_sister;
      case 'sibling':
        return context.tr.relationship_sibling;
      case 'grandparent':
        return context.tr.relationship_grandparent;
      case 'grandfather':
        return context.tr.relationship_grandfather;
      case 'grandmother':
        return context.tr.relationship_grandmother;
      case 'grandchild':
        return context.tr.relationship_grandchild;
      case 'grandson':
        return context.tr.relationship_grandson;
      case 'granddaughter':
        return context.tr.relationship_granddaughter;
      case 'uncle':
        return context.tr.relationship_uncle;
      case 'aunt':
        return context.tr.relationship_aunt;
      case 'nephew':
        return context.tr.relationship_nephew;
      case 'niece':
        return context.tr.relationship_niece;
      case 'cousin':
        return context.tr.relationship_cousin;
      default:
        return value;
    }
  }

  Widget _buildChoiceChips({
    required List<String> options,
    required String selected,
    required void Function(String) onSelected,
  }) {
    return Row(
      children: options.map((option) {
        final isSelected = selected == option;
        return Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: ChoiceChip(
            label: Text(option),
            selected: isSelected,
            onSelected: (_) => onSelected(option),
            selectedColor: const Color(0xFF13354E).withValues(alpha: 0.1),
            labelStyle: TextStyle(
              color: isSelected
                  ? const Color(0xFF13354E)
                  : const Color(0xFF64748B),
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
            ),
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
              side: BorderSide(
                color: isSelected
                    ? const Color(0xFF13354E)
                    : const Color(0xFFE2E8F0),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildGenderSelection() {
    final options = ["male", "female"];
    return Row(
      children: options.map((option) {
        final isSelected = _selectedGender == option;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: InkWell(
              onTap: () => setState(() => _selectedGender = option),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF13354E).withValues(alpha: 0.05)
                      : Colors.white,
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF13354E)
                        : const Color(0xFFE2E8F0),
                    width: isSelected ? 1.5 : 1,
                  ),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Text(
                    option == "male" ? context.tr.male : context.tr.female,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w400,
                      color: isSelected
                          ? const Color(0xFF13354E)
                          : const Color(0xFF64748B),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSaveButton(bool isEditing) {
    return BlocBuilder<FamilyCubit, FamilyState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          addMemberLoading: () => true,
          updateMemberLoading: () => true,
          orElse: () => false,
        );

        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading ? null : _onSavePressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 4,
            ),
            child: isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.save_outlined, color: Colors.white),
                      wGap12,
                      Text(
                        isEditing
                            ? context.tr.update_details
                            : context.tr.save_member,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
