import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/data/models/medication_admin_model.dart';

class MedicationAdminState {
  const MedicationAdminState({
    this.isLoading = false,
    this.isSubmitting = false,
    this.submitted = false,
    this.context,
  });

  final bool isLoading;
  final bool isSubmitting;
  final bool submitted;
  final MedicationAdminContext? context;

  MedicationAdminState copyWith({
    bool? isLoading,
    bool? isSubmitting,
    bool? submitted,
    MedicationAdminContext? context,
  }) {
    return MedicationAdminState(
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      submitted: submitted ?? this.submitted,
      context: context ?? this.context,
    );
  }
}
