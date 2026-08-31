// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nurse_visit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NurseWaitingPatientsResponseModel _$NurseWaitingPatientsResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseWaitingPatientsResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => NurseWaitingPatientItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NurseWaitingPatientsResponseModelToJson(
  NurseWaitingPatientsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseWaitingPatientItem _$NurseWaitingPatientItemFromJson(
  Map<String, dynamic> json,
) => NurseWaitingPatientItem(
  id: (json['id'] as num?)?.toInt(),
  fullName: json['full_name'] as String?,
  dateOfBirth: json['date_of_birth'] as String?,
  age: (json['age'] as num?)?.toInt(),
  gender: json['gender'] as String?,
  lastVisitAt: json['last_visit_at'] as String?,
  serviceName: json['service_name'] as String?,
  visitsCompleted: (json['visits_completed'] as num?)?.toInt(),
  visitsTotal: (json['visits_total'] as num?)?.toInt(),
  status: json['status'] as String?,
  department: json['department'] as String?,
);

Map<String, dynamic> _$NurseWaitingPatientItemToJson(
  NurseWaitingPatientItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'full_name': instance.fullName,
  'date_of_birth': instance.dateOfBirth,
  'age': instance.age,
  'gender': instance.gender,
  'last_visit_at': instance.lastVisitAt,
  'service_name': instance.serviceName,
  'visits_completed': instance.visitsCompleted,
  'visits_total': instance.visitsTotal,
  'status': instance.status,
  'department': instance.department,
};

NursePatientSearchResponseModel _$NursePatientSearchResponseModelFromJson(
  Map<String, dynamic> json,
) => NursePatientSearchResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => NursePatientSearchItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NursePatientSearchResponseModelToJson(
  NursePatientSearchResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NursePatientSearchItem _$NursePatientSearchItemFromJson(
  Map<String, dynamic> json,
) => NursePatientSearchItem(
  id: (json['id'] as num?)?.toInt(),
  fullName: json['full_name'] as String?,
  phone: json['phone'] as String?,
  age: (json['age'] as num?)?.toInt(),
  gender: json['gender'] as String?,
);

Map<String, dynamic> _$NursePatientSearchItemToJson(
  NursePatientSearchItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'full_name': instance.fullName,
  'phone': instance.phone,
  'age': instance.age,
  'gender': instance.gender,
};

NurseVisitsResponseModel _$NurseVisitsResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseVisitsResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseVisitsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseVisitsResponseModelToJson(
  NurseVisitsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseVisitsData _$NurseVisitsDataFromJson(
  Map<String, dynamic> json,
) => NurseVisitsData(
  metrics: json['metrics'] == null
      ? null
      : NurseVisitsMetrics.fromJson(json['metrics'] as Map<String, dynamic>),
  summary: json['summary'] == null
      ? null
      : NurseVisitsMetrics.fromJson(json['summary'] as Map<String, dynamic>),
  tabs: (json['tabs'] as List<dynamic>?)
      ?.map((e) => NurseVisitsTab.fromJson(e as Map<String, dynamic>))
      .toList(),
  visits: (json['visits'] as List<dynamic>?)
      ?.map((e) => NurseVisitListItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NurseVisitsDataToJson(NurseVisitsData instance) =>
    <String, dynamic>{
      'metrics': instance.metrics,
      'summary': instance.summary,
      'tabs': instance.tabs,
      'visits': instance.visits,
    };

NurseVisitsMetrics _$NurseVisitsMetricsFromJson(Map<String, dynamic> json) =>
    NurseVisitsMetrics(
      totalVisits: (json['total_visits'] as num?)?.toInt(),
      completed: (json['completed'] as num?)?.toInt(),
      inProgress: (json['in_progress'] as num?)?.toInt(),
      remaining: (json['remaining'] as num?)?.toInt(),
    );

Map<String, dynamic> _$NurseVisitsMetricsToJson(NurseVisitsMetrics instance) =>
    <String, dynamic>{
      'total_visits': instance.totalVisits,
      'completed': instance.completed,
      'in_progress': instance.inProgress,
      'remaining': instance.remaining,
    };

NurseVisitsTab _$NurseVisitsTabFromJson(Map<String, dynamic> json) =>
    NurseVisitsTab(
      key: json['key'] as String?,
      label: json['label'] as String?,
      active: json['active'] as bool?,
      count: (json['count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$NurseVisitsTabToJson(NurseVisitsTab instance) =>
    <String, dynamic>{
      'key': instance.key,
      'label': instance.label,
      'active': instance.active,
      'count': instance.count,
    };

NurseVisitListItem _$NurseVisitListItemFromJson(Map<String, dynamic> json) =>
    NurseVisitListItem(
      id: (json['id'] as num?)?.toInt(),
      patientId: (json['patient_id'] as num?)?.toInt(),
      patientName: json['patient_name'] as String?,
      patientPhone: json['patient_phone'] as String?,
      serviceName: json['service_name'] as String?,
      address: json['address'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      scheduledAt: json['scheduled_at'] as String?,
      status: json['status'] as String?,
      priority: json['priority'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$NurseVisitListItemToJson(NurseVisitListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'patient_id': instance.patientId,
      'patient_name': instance.patientName,
      'patient_phone': instance.patientPhone,
      'service_name': instance.serviceName,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'scheduled_at': instance.scheduledAt,
      'status': instance.status,
      'priority': instance.priority,
      'notes': instance.notes,
    };

NurseVisitDetailResponseModel _$NurseVisitDetailResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseVisitDetailResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseVisitListItem.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseVisitDetailResponseModelToJson(
  NurseVisitDetailResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseVisitTasksResponseModel _$NurseVisitTasksResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseVisitTasksResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => NurseVisitTaskItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NurseVisitTasksResponseModelToJson(
  NurseVisitTasksResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseVisitTaskItem _$NurseVisitTaskItemFromJson(Map<String, dynamic> json) =>
    NurseVisitTaskItem(
      id: json['id'],
      title: json['title'] as String?,
      isCompleted: json['is_completed'] as bool?,
    );

Map<String, dynamic> _$NurseVisitTaskItemToJson(NurseVisitTaskItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'is_completed': instance.isCompleted,
    };
