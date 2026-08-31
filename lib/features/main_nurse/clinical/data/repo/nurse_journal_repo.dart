import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/clinical/data/models/nurse_journal_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NurseJournalRepo {
  NurseJournalRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<NurseJournalFiltersResponseModel> getFilters() {
    return _apiClient.getNurseJournalFilters();
  }

  Future<NurseJournalsResponseModel> searchJournals({
    String? site,
    String? department,
    String? query,
    int? page,
    int? perPage,
  }) {
    return _apiClient.getNurseJournals(site, department, query, page, perPage);
  }

  Future<NurseJournalDetailResponseModel> getJournalDetail(int id) {
    return _apiClient.getNurseJournalDetail(id);
  }

  Future<BaseResponseModel> createJournal(Map<String, dynamic> body) {
    return _apiClient.createNurseJournal(body);
  }
}
