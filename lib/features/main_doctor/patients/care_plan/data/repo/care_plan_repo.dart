import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/data/models/care_plan_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CarePlanRepo {
  CarePlanRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<CarePlanData> getCarePlan(int patientId) async {
    final json = await _apiClient.getPatientCarePlans(patientId);
    return CarePlanData.fromJson(json);
  }
}
