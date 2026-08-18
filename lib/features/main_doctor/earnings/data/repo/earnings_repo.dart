import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/data/models/earnings_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class EarningsRepo {
  EarningsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<EarningsSummary> getEarningsSummary() async {
    final json = await _apiClient.getEarnings();
    return EarningsSummary.fromJson(json);
  }

  Future<PayoutRequestResult> requestPayout({
    required double amount,
    required String methodId,
    required String destinationLabel,
  }) async {
    final json = await _apiClient.requestPayout({
      'amount': amount,
      'payout_method_id': methodId,
    });
    return PayoutRequestResult.fromJson(
      json,
      fallbackAmount: amount,
      fallbackDestinationLabel: destinationLabel,
    );
  }
}
