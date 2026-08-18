import 'package:hospedale_provider_app/features/main_doctor/availability/data/models/availability_model.dart';

class AvailabilityState {
  const AvailabilityState({
    this.isLoading = false,
    this.isSaving = false,
    this.data,
  });

  final bool isLoading;
  final bool isSaving;
  final AvailabilityData? data;

  AvailabilityState copyWith({
    bool? isLoading,
    bool? isSaving,
    AvailabilityData? data,
  }) {
    return AvailabilityState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      data: data ?? this.data,
    );
  }
}
