import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/clinical_forms_state.dart';

class ClinicalFormsCubit extends Cubit<ClinicalFormsState> {
  ClinicalFormsCubit(this._settingsRepo) : super(const ClinicalFormsState());

  final SettingsRepo _settingsRepo;

  Future<void> loadClinicalFormsPage() async {
    await Future.wait([
      getClinicalForms(),
      getMySubmissions(),
    ]);
  }

  Future<void> getClinicalForms() async {
    emit(
      state.copyWith(
        isLoadingForms: true,
        clearErrorMessage: true,
        clearActionMessage: true,
      ),
    );
    try {
      final response = await _settingsRepo.getClinicalForms();
      if (response.status ?? false) {
        emit(
          state.copyWith(
            forms: response.data ?? [],
            isLoadingForms: false,
          ),
        );
      } else {
        emit(
          state.copyWith(
            isLoadingForms: false,
            errorMessage:
                response.message ?? 'Failed to fetch clinical form templates.',
          ),
        );
      }
    } on Object catch (e) {
      emit(state.copyWith(isLoadingForms: false, errorMessage: e.toString()));
    }
  }

  Future<void> getMySubmissions() async {
    emit(
      state.copyWith(
        isLoadingSubmissions: true,
        clearErrorMessage: true,
      ),
    );
    try {
      final response = await _settingsRepo.getMyClinicalFormSubmissions();
      if (response.status ?? false) {
        emit(
          state.copyWith(
            submissions: response.data ?? [],
            isLoadingSubmissions: false,
          ),
        );
      } else {
        emit(
          state.copyWith(
            isLoadingSubmissions: false,
            errorMessage: response.message ?? 'Failed to fetch submissions.',
          ),
        );
      }
    } on Object catch (e) {
      emit(
        state.copyWith(isLoadingSubmissions: false, errorMessage: e.toString()),
      );
    }
  }

  Future<void> getClinicalFormDetails(int formId) async {
    emit(
      state.copyWith(
        isLoadingFormDetails: true,
        clearSelectedForm: true,
        clearErrorMessage: true,
      ),
    );
    try {
      final response = await _settingsRepo.getOneClinicalForm(formId);
      if ((response.status ?? false) && response.data != null) {
        emit(
          state.copyWith(
            selectedForm: response.data,
            isLoadingFormDetails: false,
          ),
        );
      } else {
        emit(
          state.copyWith(
            isLoadingFormDetails: false,
            errorMessage: response.message ?? 'Failed to fetch form details.',
          ),
        );
      }
    } on Object catch (e) {
      emit(
        state.copyWith(isLoadingFormDetails: false, errorMessage: e.toString()),
      );
    }
  }

  Future<void> getSubmissionDetails(int submissionId) async {
    emit(
      state.copyWith(
        isLoadingSubmissionDetails: true,
        clearSelectedSubmission: true,
        clearErrorMessage: true,
      ),
    );
    try {
      final response = await _settingsRepo.getOneClinicalFormSubmission(
        submissionId,
      );
      if ((response.status ?? false) && response.data != null) {
        emit(
          state.copyWith(
            selectedSubmission: response.data,
            isLoadingSubmissionDetails: false,
          ),
        );
      } else {
        emit(
          state.copyWith(
            isLoadingSubmissionDetails: false,
            errorMessage:
                response.message ?? 'Failed to fetch submission details.',
          ),
        );
      }
    } on Object catch (e) {
      emit(
        state.copyWith(
          isLoadingSubmissionDetails: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<bool> submitClinicalForm({
    required int formId,
    required Map<String, dynamic> answers,
  }) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        clearErrorMessage: true,
        clearActionMessage: true,
      ),
    );
    try {
      final response = await _settingsRepo.submitClinicalForm(
        formId: formId,
        answers: [jsonEncode(answers)],
      );
      if ((response.status ?? false) && response.data != null) {
        final updatedSubmissions = [response.data!, ...state.submissions];
        emit(
          state.copyWith(
            submissions: updatedSubmissions,
            selectedSubmission: response.data,
            isSubmitting: false,
            actionMessage: response.message ?? 'Form submitted successfully.',
          ),
        );
        await getMySubmissions();
        return true;
      }
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: response.message ?? 'Failed to submit form.',
        ),
      );
      return false;
    } on Object catch (e) {
      emit(state.copyWith(isSubmitting: false, errorMessage: e.toString()));
      return false;
    }
  }

  Future<bool> updateSubmission({
    required int submissionId,
    required Map<String, dynamic> answers,
  }) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        clearErrorMessage: true,
        clearActionMessage: true,
      ),
    );
    try {
      final response = await _settingsRepo.updateClinicalFormSubmission(
        submissionId: submissionId,
        answers: [jsonEncode(answers)],
      );
      if ((response.status ?? false) && response.data != null) {
        emit(
          state.copyWith(
            selectedSubmission: response.data,
            isSubmitting: false,
            actionMessage: response.message ?? 'Submission updated.',
          ),
        );
        await getMySubmissions();
        return true;
      }
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: response.message ?? 'Failed to update submission.',
        ),
      );
      return false;
    } on Object catch (e) {
      emit(state.copyWith(isSubmitting: false, errorMessage: e.toString()));
      return false;
    }
  }

  Future<bool> deleteSubmission(int submissionId) async {
    emit(
      state.copyWith(
        isDeleting: true,
        clearErrorMessage: true,
        clearActionMessage: true,
      ),
    );
    try {
      final response = await _settingsRepo.deleteClinicalFormSubmission(
        submissionId,
      );
      if (response.status ?? false) {
        emit(
          state.copyWith(
            submissions: state.submissions
                .where((submission) => submission.id != submissionId)
                .toList(),
            isDeleting: false,
            actionMessage:
                response.message ?? 'Submission deleted successfully.',
          ),
        );
        return true;
      }
      emit(
        state.copyWith(
          isDeleting: false,
          errorMessage: response.message ?? 'Failed to delete submission.',
        ),
      );
      return false;
    } on Object catch (e) {
      emit(state.copyWith(isDeleting: false, errorMessage: e.toString()));
      return false;
    }
  }

  void clearMessages() {
    emit(state.copyWith(clearErrorMessage: true, clearActionMessage: true));
  }
}
