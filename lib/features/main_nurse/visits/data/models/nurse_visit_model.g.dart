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
      scheduledDate: json['scheduled_date'] as String?,
      scheduledTime: json['scheduled_time'] as String?,
      timeFormatted: json['time_formatted'] as String?,
      status: json['status'] as String?,
      priority: json['priority'] as String?,
      notes: json['notes'] as String?,
      appointmentMode: json['appointment_mode'] as String?,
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
      'scheduled_date': instance.scheduledDate,
      'scheduled_time': instance.scheduledTime,
      'time_formatted': instance.timeFormatted,
      'status': instance.status,
      'priority': instance.priority,
      'notes': instance.notes,
      'appointment_mode': instance.appointmentMode,
    };

NurseRouteResponseModel _$NurseRouteResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseRouteResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseRouteData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseRouteResponseModelToJson(
  NurseRouteResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseRouteData _$NurseRouteDataFromJson(Map<String, dynamic> json) =>
    NurseRouteData(
      stops: (json['stops'] as List<dynamic>?)
          ?.map((e) => NurseVisitListItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NurseRouteDataToJson(NurseRouteData instance) =>
    <String, dynamic>{'stops': instance.stops};

NurseVisitDetailResponseModel _$NurseVisitDetailResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseVisitDetailResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseVisitDetailData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseVisitDetailResponseModelToJson(
  NurseVisitDetailResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseVisitDetailData _$NurseVisitDetailDataFromJson(
  Map<String, dynamic> json,
) => NurseVisitDetailData(
  id: (json['id'] as num?)?.toInt(),
  visitCode: json['visit_code'] as String?,
  patient: json['patient'] == null
      ? null
      : NurseVisitPatient.fromJson(json['patient'] as Map<String, dynamic>),
  serviceName: json['service_name'] as String?,
  scheduledDate: json['scheduled_date'] as String?,
  scheduledTime: json['scheduled_time'] as String?,
  status: json['status'] as String?,
  latestVitals: json['latest_vitals'] == null
      ? null
      : NurseVisitVitals.fromJson(
          json['latest_vitals'] as Map<String, dynamic>,
        ),
  tasks: (json['tasks'] as List<dynamic>?)
      ?.map((e) => NurseVisitTaskItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  prescribedMedications: (json['prescribed_medications'] as List<dynamic>?)
      ?.map((e) => NurseVisitMedication.fromJson(e as Map<String, dynamic>))
      .toList(),
  appointmentMode: json['appointment_mode'] as String?,
);

Map<String, dynamic> _$NurseVisitDetailDataToJson(
  NurseVisitDetailData instance,
) => <String, dynamic>{
  'id': instance.id,
  'visit_code': instance.visitCode,
  'patient': instance.patient,
  'service_name': instance.serviceName,
  'scheduled_date': instance.scheduledDate,
  'scheduled_time': instance.scheduledTime,
  'status': instance.status,
  'latest_vitals': instance.latestVitals,
  'tasks': instance.tasks,
  'prescribed_medications': instance.prescribedMedications,
  'appointment_mode': instance.appointmentMode,
};

NurseVisitPatient _$NurseVisitPatientFromJson(Map<String, dynamic> json) =>
    NurseVisitPatient(
      id: (json['id'] as num?)?.toInt(),
      idNumber: json['id_number'] as String?,
      nationalId: json['national_id'] as String?,
      fullName: json['full_name'] as String?,
      age: (json['age'] as num?)?.toDouble(),
      gender: json['gender'] as String?,
      bloodType: json['blood_type'] as String?,
      phone: json['phone'] as String?,
      emergencyPhone: json['emergency_phone'] as String?,
      address: json['address'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      allergies: (json['allergies'] as List<dynamic>?)
          ?.map((e) => NurseVisitAllergy.fromJson(e as Map<String, dynamic>))
          .toList(),
      chronicConditions: (json['chronic_conditions'] as List<dynamic>?)
          ?.map(
            (e) =>
                NurseVisitChronicCondition.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      activePackage: json['active_package'] == null
          ? null
          : NurseVisitActivePackage.fromJson(
              json['active_package'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$NurseVisitPatientToJson(NurseVisitPatient instance) =>
    <String, dynamic>{
      'id': instance.id,
      'id_number': instance.idNumber,
      'national_id': instance.nationalId,
      'full_name': instance.fullName,
      'age': instance.age,
      'gender': instance.gender,
      'blood_type': instance.bloodType,
      'phone': instance.phone,
      'emergency_phone': instance.emergencyPhone,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'allergies': instance.allergies,
      'chronic_conditions': instance.chronicConditions,
      'active_package': instance.activePackage,
    };

NurseVisitAllergy _$NurseVisitAllergyFromJson(Map<String, dynamic> json) =>
    NurseVisitAllergy(
      id: (json['id'] as num?)?.toInt(),
      allergen: json['allergen'] as String?,
      severity: json['severity'] as String?,
      reaction: json['reaction'] as String?,
    );

Map<String, dynamic> _$NurseVisitAllergyToJson(NurseVisitAllergy instance) =>
    <String, dynamic>{
      'id': instance.id,
      'allergen': instance.allergen,
      'severity': instance.severity,
      'reaction': instance.reaction,
    };

NurseVisitChronicCondition _$NurseVisitChronicConditionFromJson(
  Map<String, dynamic> json,
) => NurseVisitChronicCondition(
  name: json['name'] as String?,
  icdCode: json['icd_code'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$NurseVisitChronicConditionToJson(
  NurseVisitChronicCondition instance,
) => <String, dynamic>{
  'name': instance.name,
  'icd_code': instance.icdCode,
  'status': instance.status,
};

NurseVisitActivePackage _$NurseVisitActivePackageFromJson(
  Map<String, dynamic> json,
) => NurseVisitActivePackage(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  policyNumber: json['policy_number'] as String?,
  completedVisits: (json['completed_visits'] as num?)?.toInt(),
  totalVisits: (json['total_visits'] as num?)?.toInt(),
  remainingVisits: (json['remaining_visits'] as num?)?.toInt(),
);

Map<String, dynamic> _$NurseVisitActivePackageToJson(
  NurseVisitActivePackage instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'policy_number': instance.policyNumber,
  'completed_visits': instance.completedVisits,
  'total_visits': instance.totalVisits,
  'remaining_visits': instance.remainingVisits,
};

NurseVisitVitals _$NurseVisitVitalsFromJson(Map<String, dynamic> json) =>
    NurseVisitVitals(
      bloodPressure: json['blood_pressure'] as String?,
      heartRate: json['heart_rate'],
      temperature: json['temperature'],
      oxygenSaturation: json['oxygen_saturation'],
      bloodGlucose: json['blood_glucose'],
      respiratoryRate: json['respiratory_rate'],
      painLevel: json['pain_level'] as String?,
      recordedAt: json['recorded_at'] as String?,
    );

Map<String, dynamic> _$NurseVisitVitalsToJson(NurseVisitVitals instance) =>
    <String, dynamic>{
      'blood_pressure': instance.bloodPressure,
      'heart_rate': instance.heartRate,
      'temperature': instance.temperature,
      'oxygen_saturation': instance.oxygenSaturation,
      'blood_glucose': instance.bloodGlucose,
      'respiratory_rate': instance.respiratoryRate,
      'pain_level': instance.painLevel,
      'recorded_at': instance.recordedAt,
    };

NurseVisitMedication _$NurseVisitMedicationFromJson(
  Map<String, dynamic> json,
) => NurseVisitMedication(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  dose: json['dose'] as String?,
  route: json['route'] as String?,
  scheduledTime: json['scheduled_time'] as String?,
  allergyWarning: json['allergy_warning'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$NurseVisitMedicationToJson(
  NurseVisitMedication instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'dose': instance.dose,
  'route': instance.route,
  'scheduled_time': instance.scheduledTime,
  'allergy_warning': instance.allergyWarning,
  'status': instance.status,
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
      completedAt: json['completed_at'] as String?,
    );

Map<String, dynamic> _$NurseVisitTaskItemToJson(NurseVisitTaskItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'is_completed': instance.isCompleted,
      'completed_at': instance.completedAt,
    };
