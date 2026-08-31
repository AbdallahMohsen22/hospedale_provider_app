// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nurse_journal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NurseJournalFiltersResponseModel _$NurseJournalFiltersResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseJournalFiltersResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseJournalFiltersData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseJournalFiltersResponseModelToJson(
  NurseJournalFiltersResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseJournalFiltersData _$NurseJournalFiltersDataFromJson(
  Map<String, dynamic> json,
) => NurseJournalFiltersData(
  sites: (json['sites'] as List<dynamic>?)?.map((e) => e as String).toList(),
  departments: (json['departments'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$NurseJournalFiltersDataToJson(
  NurseJournalFiltersData instance,
) => <String, dynamic>{
  'sites': instance.sites,
  'departments': instance.departments,
};

NurseJournalsResponseModel _$NurseJournalsResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseJournalsResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseJournalsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseJournalsResponseModelToJson(
  NurseJournalsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseJournalsData _$NurseJournalsDataFromJson(Map<String, dynamic> json) =>
    NurseJournalsData(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => NurseJournalItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : PaginationModel.fromJson(
              json['pagination'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$NurseJournalsDataToJson(NurseJournalsData instance) =>
    <String, dynamic>{
      'items': instance.items,
      'pagination': instance.pagination,
    };

NurseJournalItem _$NurseJournalItemFromJson(Map<String, dynamic> json) =>
    NurseJournalItem(
      id: json['id'] as String?,
      journalId: (json['journal_id'] as num?)?.toInt(),
      journalName: json['journal_name'] as String?,
      title: json['title'] as String?,
      policyTypes: json['policy_types'] as String?,
      patientName: json['patient_name'] as String?,
      idNumber: json['id_number'] as String?,
      patientHomeAddress: json['patient_home_address'] as String?,
      department: json['department'] as String?,
      policyNumber: json['policy_number'] as String?,
      site: json['site'] as String?,
      lastEntry: json['last_entry'] as String?,
      updatedAt: json['updated_at'] as String?,
      updatedAtHuman: json['updated_at_human'] as String?,
      typedBy: json['typed_by'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$NurseJournalItemToJson(NurseJournalItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'journal_id': instance.journalId,
      'journal_name': instance.journalName,
      'title': instance.title,
      'policy_types': instance.policyTypes,
      'patient_name': instance.patientName,
      'id_number': instance.idNumber,
      'patient_home_address': instance.patientHomeAddress,
      'department': instance.department,
      'policy_number': instance.policyNumber,
      'site': instance.site,
      'last_entry': instance.lastEntry,
      'updated_at': instance.updatedAt,
      'updated_at_human': instance.updatedAtHuman,
      'typed_by': instance.typedBy,
      'notes': instance.notes,
    };

NurseJournalDetailResponseModel _$NurseJournalDetailResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseJournalDetailResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseJournalDetailData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseJournalDetailResponseModelToJson(
  NurseJournalDetailResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseJournalDetailData _$NurseJournalDetailDataFromJson(
  Map<String, dynamic> json,
) => NurseJournalDetailData(
  id: json['id'] as String?,
  journalName: json['journal_name'] as String?,
  patientName: json['patient_name'] as String?,
  clinicalNote: json['clinical_note'] as String?,
  signedAt: json['signed_at'] as String?,
  author: json['author'] as String?,
);

Map<String, dynamic> _$NurseJournalDetailDataToJson(
  NurseJournalDetailData instance,
) => <String, dynamic>{
  'id': instance.id,
  'journal_name': instance.journalName,
  'patient_name': instance.patientName,
  'clinical_note': instance.clinicalNote,
  'signed_at': instance.signedAt,
  'author': instance.author,
};
