import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/utils/json_extract.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/data/models/service_request_model.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

@lazySingleton
class ServiceRequestsRepo {
  ServiceRequestsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<ServiceRequestResult> submitLabRequest({
    required int visitId,
    required List<String> tests,
    required String priority,
    required String notes,
  }) async {
    final json = await _apiClient.submitVisitLabRequest(visitId, {
      'tests': tests,
      'priority': priority,
      'notes': notes,
    });
    return ServiceRequestResult.fromJson(
      json,
      fallbackServiceType: 'Laboratory Request',
      fallbackDate: DateFormat('MMM d, yyyy').format(DateTime.now()),
    );
  }

  Future<ServiceRequestResult> submitRadiologyRequest({
    required int visitId,
    required String scanType,
    required String region,
    required String priority,
    required String notes,
  }) async {
    final json = await _apiClient.submitVisitRadiologyRequest(visitId, {
      'scan_type': scanType,
      'anatomical_region': region,
      'priority': priority,
      'notes': notes,
    });
    return ServiceRequestResult.fromJson(
      json,
      fallbackServiceType: 'Radiology Request',
      fallbackDate: DateFormat('MMM d, yyyy').format(DateTime.now()),
    );
  }

  Future<List<String>> getLabTestsCatalogue() async {
    final json = await _apiClient.getLabTestsCatalogue();
    final list = extractRawJsonList(json, keys: const ['tests']);
    return list?.map((e) => e.toString()).toList() ?? const [];
  }

  Future<List<String>> getRadiologyScanTypes() async {
    final json = await _apiClient.getRadiologyScanTypes();
    final list = extractRawJsonList(json, keys: const ['scan_types']);
    return list?.map((e) => e.toString()).toList() ?? const [];
  }

  Future<List<String>> getRadiologyAnatomicalRegions() async {
    final json = await _apiClient.getRadiologyAnatomicalRegions();
    final list = extractRawJsonList(json, keys: const ['regions']);
    return list?.map((e) => e.toString()).toList() ?? const [];
  }
}
