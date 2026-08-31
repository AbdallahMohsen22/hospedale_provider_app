import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_nurse/clinical/data/repo/nurse_journal_repo.dart';
import 'package:hospedale_provider_app/features/main_nurse/clinical/logic/nurse_journal_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class NurseJournalCubit extends Cubit<NurseJournalState> {
  NurseJournalCubit(this._repo) : super(const NurseJournalState.initial());
  final NurseJournalRepo _repo;

  Future<void> loadFilters() async {
    try {
      final response = await _repo.getFilters();
      if ((response.status ?? false) && response.data != null) {
        emit(NurseJournalState.filtersSuccess(response.data!));
      } else {
        emit(
          NurseJournalState.filtersError(
            response.message ?? "Failed to load filters",
          ),
        );
      }
    } catch (e) {
      emit(NurseJournalState.filtersError(e.toString()));
    }
  }

  Future<void> search({
    String? site,
    String? department,
    String? query,
    int page = 1,
  }) async {
    emit(const NurseJournalState.searchLoading());
    try {
      final response = await _repo.searchJournals(
        site: site,
        department: department,
        query: query,
        page: page,
        perPage: 10,
      );
      if (response.status ?? false) {
        emit(NurseJournalState.searchSuccess(response.data?.items ?? []));
      } else {
        emit(
          NurseJournalState.searchError(
            response.message ?? "Failed to search journals",
          ),
        );
      }
    } catch (e) {
      emit(NurseJournalState.searchError(e.toString()));
    }
  }

  Future<void> getDetail(int id) async {
    emit(const NurseJournalState.detailLoading());
    try {
      final response = await _repo.getJournalDetail(id);
      if ((response.status ?? false) && response.data != null) {
        emit(NurseJournalState.detailSuccess(response.data!));
      } else {
        emit(
          NurseJournalState.detailError(
            response.message ?? "Failed to load journal",
          ),
        );
      }
    } catch (e) {
      emit(NurseJournalState.detailError(e.toString()));
    }
  }
}
