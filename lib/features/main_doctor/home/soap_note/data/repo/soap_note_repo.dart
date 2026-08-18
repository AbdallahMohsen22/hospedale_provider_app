import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/data/models/soap_note_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SoapNoteRepo {
  SoapNoteRepo(this._apiClient);
  final ApiClient _apiClient;

  /// Generates a fresh AI draft for the visit (LLM-backed job) and pairs
  /// it with the DDx suggestions endpoint.
  Future<SoapNoteDraft> getDraft(int visitId) async {
    final results = await Future.wait([
      _apiClient.generateSoapNote({'visit_id': visitId}),
      _apiClient.getDdxSuggestions(visitId),
    ]);
    return SoapNoteDraft.fromJson(results[0], results[1]);
  }

  Future<void> finalizeSoapNote(int visitId) async {
    await _apiClient.finalizeVisitSoapNote(visitId);
  }
}
