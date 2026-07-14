import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/utils/result.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/data/models/allergy_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AllergiesRepo {

  AllergiesRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<Result<AllergyResponse>> getAllAllergies() async {
    try {
      final response = await _apiClient.getAllAllergies();
      return Result.ok(response);
    } catch (e) {
      return Result.error(ErrorHandler.handle(e));
    }
  }

  Future<Result<AllergyResponse>> getPatientAllergies() async {
    try {
      final response = await _apiClient.getPatientAllergies();
      return Result.ok(response);
    } catch (e) {
      return Result.error(ErrorHandler.handle(e));
    }
  }

  Future<Result<GeneralAllergyResponse>> addPatientAllergy({
    required int allergyId,
    required String severity,
    required String reaction,
  }) async {
    try {
      final response = await _apiClient.addPatientAllergy({
        'allergy_id': allergyId,
        'severity': severity,
        'reaction': reaction,
      });
      return Result.ok(response);
    } catch (e) {
      return Result.error(ErrorHandler.handle(e));
    }
  }

  Future<Result<GeneralAllergyResponse>> deletePatientAllergy(int id) async {
    try {
      final response = await _apiClient.deletePatientAllergy(id);
      return Result.ok(response);
    } catch (e) {
      return Result.error(ErrorHandler.handle(e));
    }
  }
}
