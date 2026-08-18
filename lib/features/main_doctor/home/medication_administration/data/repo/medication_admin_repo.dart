import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/data/models/medication_admin_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class MedicationAdminRepo {
  MedicationAdminRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<MedicationAdminContext> getContext(int visitId) async {
    final visitDetails = await _apiClient.getVisitDetails(visitId);
    final medicationsJson = await _apiClient.getVisitMedications(visitId);
    return MedicationAdminContext.fromJson(
      patientName: visitDetails.data?.patient?.fullName ?? '',
      medicationsJson: medicationsJson,
    );
  }

  Future<void> confirmAdministration({
    required int visitId,
    required String medication,
    required String dose,
    required String route,
    required List<String> reactions,
    required String notes,
  }) async {
    await _apiClient.administerVisitMedication(visitId, {
      'medication': medication,
      'dose': dose,
      'route': route,
      'reactions': reactions,
      'notes': notes,
    });
  }
}
