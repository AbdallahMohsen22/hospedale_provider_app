// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_assignments_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailableAssignmentsResponseModel _$AvailableAssignmentsResponseModelFromJson(
  Map<String, dynamic> json,
) => AvailableAssignmentsResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => AssignmentModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AvailableAssignmentsResponseModelToJson(
  AvailableAssignmentsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

ActiveAssignmentResponseModel _$ActiveAssignmentResponseModelFromJson(
  Map<String, dynamic> json,
) => ActiveAssignmentResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : ActiveAssignmentModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ActiveAssignmentResponseModelToJson(
  ActiveAssignmentResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

AssignmentModel _$AssignmentModelFromJson(Map<String, dynamic> json) =>
    AssignmentModel(
      assignmentId: (json['assignment_id'] as num?)?.toInt(),
      roleAssigned: json['role_assigned'] as String?,
      assignedAt: json['assigned_at'] as String?,
      visit: json['visit'] == null
          ? null
          : VisitModel.fromJson(json['visit'] as Map<String, dynamic>),
      expiresAt: json['expires_at'] as String?,
    );

Map<String, dynamic> _$AssignmentModelToJson(AssignmentModel instance) =>
    <String, dynamic>{
      'assignment_id': instance.assignmentId,
      'role_assigned': instance.roleAssigned,
      'assigned_at': instance.assignedAt,
      'visit': instance.visit,
      'expires_at': instance.expiresAt,
    };

ActiveAssignmentModel _$ActiveAssignmentModelFromJson(
  Map<String, dynamic> json,
) => ActiveAssignmentModel(
  assignmentId: (json['assignment_id'] as num?)?.toInt(),
  assignmentStatus: json['assignment_status'] as String?,
  roleAssigned: json['role_assigned'] as String?,
  assignedAt: json['assigned_at'] as String?,
  visit: json['visit'] == null
      ? null
      : VisitModel.fromJson(json['visit'] as Map<String, dynamic>),
  estimatedCompensation: servicePriceFromJson(json['estimated_compensation']),
);

Map<String, dynamic> _$ActiveAssignmentModelToJson(
  ActiveAssignmentModel instance,
) => <String, dynamic>{
  'assignment_id': instance.assignmentId,
  'assignment_status': instance.assignmentStatus,
  'role_assigned': instance.roleAssigned,
  'assigned_at': instance.assignedAt,
  'visit': instance.visit,
  'estimated_compensation': instance.estimatedCompensation,
};

VisitModel _$VisitModelFromJson(Map<String, dynamic> json) => VisitModel(
  id: (json['id'] as num?)?.toInt(),
  status: json['status'] as String?,
  scheduledAt: json['scheduled_at'] as String?,
  address: addressFromJson(json['address']),
  latitude: json['latitude'] as String?,
  longitude: json['longitude'] as String?,
  priority: json['priority'] as String?,
  notes: json['notes'] as String?,
  service: json['service'] == null
      ? null
      : ServiceModel.fromJson(json['service'] as Map<String, dynamic>),
  patient: json['patient'] == null
      ? null
      : PatientModel.fromJson(json['patient'] as Map<String, dynamic>),
  appointmentMode: json['appointment_mode'] as String?,
);

Map<String, dynamic> _$VisitModelToJson(VisitModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'scheduled_at': instance.scheduledAt,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'priority': instance.priority,
      'notes': instance.notes,
      'service': instance.service,
      'patient': instance.patient,
      'appointment_mode': instance.appointmentMode,
    };

AddressModel _$AddressModelFromJson(Map<String, dynamic> json) => AddressModel(
  city: json['city'] as String?,
  street: json['street'] as String?,
  houseNumber: json['house_number'] as String?,
  apartmentNumber: json['apartment_number'] as String?,
  type: json['type'] as String?,
  label: json['label'] as String?,
);

Map<String, dynamic> _$AddressModelToJson(AddressModel instance) =>
    <String, dynamic>{
      'city': instance.city,
      'street': instance.street,
      'house_number': instance.houseNumber,
      'apartment_number': instance.apartmentNumber,
      'type': instance.type,
      'label': instance.label,
    };

ServiceModel _$ServiceModelFromJson(Map<String, dynamic> json) => ServiceModel(
  name: json['name'] as String?,
  nameEn: json['name_en'] as String?,
  nameAr: json['name_ar'] as String?,
  nameHe: json['name_he'] as String?,
  price: servicePriceFromJson(json['price']),
  durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
);

Map<String, dynamic> _$ServiceModelToJson(ServiceModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'name_he': instance.nameHe,
      'price': instance.price,
      'duration_minutes': instance.durationMinutes,
    };

PatientModel _$PatientModelFromJson(Map<String, dynamic> json) => PatientModel(
  id: (json['id'] as num?)?.toInt(),
  fullName: json['full_name'] as String?,
  phone: json['phone'] as String?,
  age: (json['age'] as num?)?.toInt(),
  gender: json['gender'] as String?,
  bloodType: json['blood_type'] as String?,
  address: json['address'] as String?,
);

Map<String, dynamic> _$PatientModelToJson(PatientModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'phone': instance.phone,
      'age': instance.age,
      'gender': instance.gender,
      'blood_type': instance.bloodType,
      'address': instance.address,
    };

AcceptAssignmentResponseModel _$AcceptAssignmentResponseModelFromJson(
  Map<String, dynamic> json,
) => AcceptAssignmentResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'],
);

Map<String, dynamic> _$AcceptAssignmentResponseModelToJson(
  AcceptAssignmentResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
