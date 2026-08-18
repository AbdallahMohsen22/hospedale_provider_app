import 'package:hospedale_provider_app/features/main_doctor/earnings/data/models/earnings_model.dart';

class EarningsState {
  const EarningsState({
    this.isLoading = false,
    this.summary,
    this.errorMessage,
    this.isRequestingPayout = false,
    this.payoutResult,
  });

  final bool isLoading;
  final EarningsSummary? summary;
  final String? errorMessage;
  final bool isRequestingPayout;
  final PayoutRequestResult? payoutResult;

  EarningsState copyWith({
    bool? isLoading,
    EarningsSummary? summary,
    String? errorMessage,
    bool clearError = false,
    bool? isRequestingPayout,
    PayoutRequestResult? payoutResult,
  }) {
    return EarningsState(
      isLoading: isLoading ?? this.isLoading,
      summary: summary ?? this.summary,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      isRequestingPayout: isRequestingPayout ?? this.isRequestingPayout,
      payoutResult: payoutResult ?? this.payoutResult,
    );
  }
}
