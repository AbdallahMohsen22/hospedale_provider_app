import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/data/models/patient_documentation_model.dart';

class PatientDocumentationState {
  const PatientDocumentationState({
    this.isLoading = false,
    this.isSubmitting = false,
    this.isUploadingPhoto = false,
    this.submitted = false,
    this.context,
  });

  final bool isLoading;
  final bool isSubmitting;
  final bool isUploadingPhoto;
  final bool submitted;
  final PatientDocumentationContext? context;

  PatientDocumentationState copyWith({
    bool? isLoading,
    bool? isSubmitting,
    bool? isUploadingPhoto,
    bool? submitted,
    PatientDocumentationContext? context,
  }) {
    return PatientDocumentationState(
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isUploadingPhoto: isUploadingPhoto ?? this.isUploadingPhoto,
      submitted: submitted ?? this.submitted,
      context: context ?? this.context,
    );
  }
}
