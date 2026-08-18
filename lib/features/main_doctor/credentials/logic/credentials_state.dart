import 'package:hospedale_provider_app/features/main_doctor/credentials/data/models/credential_model.dart';

class CredentialsState {
  const CredentialsState({
    this.isLoading = false,
    this.isUploading = false,
    this.data,
    this.errorMessage,
  });

  final bool isLoading;
  final bool isUploading;
  final CredentialsData? data;
  final String? errorMessage;

  CredentialsState copyWith({
    bool? isLoading,
    bool? isUploading,
    CredentialsData? data,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CredentialsState(
      isLoading: isLoading ?? this.isLoading,
      isUploading: isUploading ?? this.isUploading,
      data: data ?? this.data,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
