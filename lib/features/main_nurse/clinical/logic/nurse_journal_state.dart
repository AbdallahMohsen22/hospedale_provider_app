import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_nurse/clinical/data/models/nurse_journal_model.dart';

part 'nurse_journal_state.freezed.dart';

@freezed
class NurseJournalState with _$NurseJournalState {
  const factory NurseJournalState.initial() = _Initial;

  const factory NurseJournalState.filtersSuccess(
    NurseJournalFiltersData filters,
  ) = _FiltersSuccess;
  const factory NurseJournalState.filtersError(String message) = _FiltersError;

  const factory NurseJournalState.searchLoading() = _SearchLoading;
  const factory NurseJournalState.searchSuccess(
    List<NurseJournalItem> journals,
  ) = _SearchSuccess;
  const factory NurseJournalState.searchError(String message) = _SearchError;

  const factory NurseJournalState.detailLoading() = _DetailLoading;
  const factory NurseJournalState.detailSuccess(
    NurseJournalDetailData journal,
  ) = _DetailSuccess;
  const factory NurseJournalState.detailError(String message) = _DetailError;
}
