import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/data/models/clinical_forms_response_model.dart';

class ClinicalFormsState {
  const ClinicalFormsState({
    this.forms = const [],
    this.submissions = const [],
    this.selectedForm,
    this.selectedSubmission,
    this.isLoadingForms = false,
    this.isLoadingSubmissions = false,
    this.isLoadingFormDetails = false,
    this.isLoadingSubmissionDetails = false,
    this.isSubmitting = false,
    this.isDeleting = false,
    this.errorMessage,
    this.actionMessage,
  });

  final List<ClinicalFormModel> forms;
  final List<ClinicalFormSubmissionModel> submissions;
  final ClinicalFormModel? selectedForm;
  final ClinicalFormSubmissionModel? selectedSubmission;
  final bool isLoadingForms;
  final bool isLoadingSubmissions;
  final bool isLoadingFormDetails;
  final bool isLoadingSubmissionDetails;
  final bool isSubmitting;
  final bool isDeleting;
  final String? errorMessage;
  final String? actionMessage;

  bool get isInitialLoading => isLoadingForms && forms.isEmpty;

  ClinicalFormsState copyWith({
    List<ClinicalFormModel>? forms,
    List<ClinicalFormSubmissionModel>? submissions,
    ClinicalFormModel? selectedForm,
    ClinicalFormSubmissionModel? selectedSubmission,
    bool clearSelectedForm = false,
    bool clearSelectedSubmission = false,
    bool? isLoadingForms,
    bool? isLoadingSubmissions,
    bool? isLoadingFormDetails,
    bool? isLoadingSubmissionDetails,
    bool? isSubmitting,
    bool? isDeleting,
    String? errorMessage,
    String? actionMessage,
    bool clearErrorMessage = false,
    bool clearActionMessage = false,
  }) {
    return ClinicalFormsState(
      forms: forms ?? this.forms,
      submissions: submissions ?? this.submissions,
      selectedForm: clearSelectedForm
          ? null
          : selectedForm ?? this.selectedForm,
      selectedSubmission: clearSelectedSubmission
          ? null
          : selectedSubmission ?? this.selectedSubmission,
      isLoadingForms: isLoadingForms ?? this.isLoadingForms,
      isLoadingSubmissions: isLoadingSubmissions ?? this.isLoadingSubmissions,
      isLoadingFormDetails: isLoadingFormDetails ?? this.isLoadingFormDetails,
      isLoadingSubmissionDetails:
          isLoadingSubmissionDetails ?? this.isLoadingSubmissionDetails,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isDeleting: isDeleting ?? this.isDeleting,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
      actionMessage: clearActionMessage
          ? null
          : actionMessage ?? this.actionMessage,
    );
  }
}
