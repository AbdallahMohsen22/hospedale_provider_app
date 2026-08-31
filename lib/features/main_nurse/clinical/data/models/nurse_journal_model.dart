import 'package:hospedale_provider_app/core/shared/models/pagination_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'nurse_journal_model.g.dart';

@JsonSerializable()
class NurseJournalFiltersResponseModel {
  NurseJournalFiltersResponseModel({this.status, this.message, this.data});

  factory NurseJournalFiltersResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$NurseJournalFiltersResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseJournalFiltersData? data;
}

@JsonSerializable()
class NurseJournalFiltersData {
  NurseJournalFiltersData({this.sites, this.departments});

  factory NurseJournalFiltersData.fromJson(Map<String, dynamic> json) =>
      _$NurseJournalFiltersDataFromJson(json);
  final List<String>? sites;
  final List<String>? departments;
}

/// GET /nurse/journals wraps the list in `data.items` (the API also
/// duplicates the same array as `data.journals` - `items` is used here)
/// alongside `data.pagination`, rather than returning a bare list.
@JsonSerializable()
class NurseJournalsResponseModel {
  NurseJournalsResponseModel({this.status, this.message, this.data});

  factory NurseJournalsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NurseJournalsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseJournalsData? data;
}

@JsonSerializable()
class NurseJournalsData {
  NurseJournalsData({this.items, this.pagination});

  factory NurseJournalsData.fromJson(Map<String, dynamic> json) =>
      _$NurseJournalsDataFromJson(json);
  final List<NurseJournalItem>? items;
  final PaginationModel? pagination;
}

/// Field names match the live GET /nurse/journals response exactly. Note
/// `id` is a display code (e.g. "JRN-01"), not the numeric primary key -
/// `journalId` is what the {id} path segment on GET /nurse/journals/{id}
/// actually expects.
@JsonSerializable()
class NurseJournalItem {
  NurseJournalItem({
    this.id,
    this.journalId,
    this.journalName,
    this.title,
    this.policyTypes,
    this.patientName,
    this.idNumber,
    this.patientHomeAddress,
    this.department,
    this.policyNumber,
    this.site,
    this.lastEntry,
    this.updatedAt,
    this.updatedAtHuman,
    this.typedBy,
    this.notes,
  });

  factory NurseJournalItem.fromJson(Map<String, dynamic> json) =>
      _$NurseJournalItemFromJson(json);
  final String? id;
  @JsonKey(name: 'journal_id')
  final int? journalId;
  @JsonKey(name: 'journal_name')
  final String? journalName;
  final String? title;
  @JsonKey(name: 'policy_types')
  final String? policyTypes;
  @JsonKey(name: 'patient_name')
  final String? patientName;
  @JsonKey(name: 'id_number')
  final String? idNumber;
  @JsonKey(name: 'patient_home_address')
  final String? patientHomeAddress;
  final String? department;
  @JsonKey(name: 'policy_number')
  final String? policyNumber;
  final String? site;
  @JsonKey(name: 'last_entry')
  final String? lastEntry;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'updated_at_human')
  final String? updatedAtHuman;
  @JsonKey(name: 'typed_by')
  final String? typedBy;
  final String? notes;
}

@JsonSerializable()
class NurseJournalDetailResponseModel {
  NurseJournalDetailResponseModel({this.status, this.message, this.data});

  factory NurseJournalDetailResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$NurseJournalDetailResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseJournalDetailData? data;
}

/// GET /nurse/journals/{id} returns a much sparser, differently-shaped
/// payload than the search-list row ([NurseJournalItem]) - just the signed
/// clinical note and its authorship, not the site/department/policy
/// metadata the list carries. Kept as its own model rather than reusing
/// [NurseJournalItem] so real fields (`clinical_note`, `signed_at`,
/// `author`) aren't silently dropped by a field-name mismatch.
@JsonSerializable()
class NurseJournalDetailData {
  NurseJournalDetailData({
    this.id,
    this.journalName,
    this.patientName,
    this.clinicalNote,
    this.signedAt,
    this.author,
  });

  factory NurseJournalDetailData.fromJson(Map<String, dynamic> json) =>
      _$NurseJournalDetailDataFromJson(json);
  final String? id;
  @JsonKey(name: 'journal_name')
  final String? journalName;
  @JsonKey(name: 'patient_name')
  final String? patientName;
  @JsonKey(name: 'clinical_note')
  final String? clinicalNote;
  @JsonKey(name: 'signed_at')
  final String? signedAt;
  final String? author;
}
