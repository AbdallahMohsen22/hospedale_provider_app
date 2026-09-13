// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisitDetailsResponseModel _$VisitDetailsResponseModelFromJson(
  Map<String, dynamic> json,
) => VisitDetailsResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : VisitDetailsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VisitDetailsResponseModelToJson(
  VisitDetailsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

VisitDetailsData _$VisitDetailsDataFromJson(
  Map<String, dynamic> json,
) => VisitDetailsData(
  id: (json['id'] as num?)?.toInt(),
  status: json['status'] as String?,
  statusLabel: json['status_label'] as String?,
  statusColor: json['status_color'] as String?,
  priority: json['priority'] as String?,
  priorityColor: json['priority_color'] as String?,
  arrivalMode: json['arrival_mode'] as String?,
  scheduledAt: json['scheduled_at'] as String?,
  startedAt: json['started_at'] as String?,
  completedAt: json['completed_at'] as String?,
  notes: json['notes'] as String?,
  cancellationReason: json['cancellation_reason'] as String?,
  address: addressFromJson(json['address']),
  latitude: json['latitude'] as String?,
  longitude: json['longitude'] as String?,
  service: json['service'] == null
      ? null
      : ServiceDetailsModel.fromJson(json['service'] as Map<String, dynamic>),
  patient: json['patient'] == null
      ? null
      : PatientDetailsModel.fromJson(json['patient'] as Map<String, dynamic>),
  payment: json['payment'],
  feedback: json['feedback'],
  createdAt: json['created_at'] as String?,
  appointmentMode: json['appointment_mode'] as String?,
  appointmentModeInfo: json['appointment_mode_info'] == null
      ? null
      : AppointmentModeInfo.fromJson(
          json['appointment_mode_info'] as Map<String, dynamic>,
        ),
  roomId: json['room_id'] as String?,
  joinWindowOpensAt: json['join_window_opens_at'] as String?,
);

Map<String, dynamic> _$VisitDetailsDataToJson(VisitDetailsData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'status_color': instance.statusColor,
      'priority': instance.priority,
      'priority_color': instance.priorityColor,
      'arrival_mode': instance.arrivalMode,
      'scheduled_at': instance.scheduledAt,
      'started_at': instance.startedAt,
      'completed_at': instance.completedAt,
      'notes': instance.notes,
      'cancellation_reason': instance.cancellationReason,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'service': instance.service,
      'patient': instance.patient,
      'payment': instance.payment,
      'feedback': instance.feedback,
      'created_at': instance.createdAt,
      'appointment_mode': instance.appointmentMode,
      'appointment_mode_info': instance.appointmentModeInfo,
      'room_id': instance.roomId,
      'join_window_opens_at': instance.joinWindowOpensAt,
    };

AppointmentModeInfo _$AppointmentModeInfoFromJson(Map<String, dynamic> json) =>
    AppointmentModeInfo(
      code: json['code'] as String?,
      value: json['value'] as String?,
      label: json['label'] as String?,
      labelAr: json['label_ar'] as String?,
      labelHe: json['label_he'] as String?,
      badgeColor: json['badge_color'] as String?,
      icon: json['icon'] as String?,
      isVirtual: json['is_virtual'] as bool?,
    );

Map<String, dynamic> _$AppointmentModeInfoToJson(
  AppointmentModeInfo instance,
) => <String, dynamic>{
  'code': instance.code,
  'value': instance.value,
  'label': instance.label,
  'label_ar': instance.labelAr,
  'label_he': instance.labelHe,
  'badge_color': instance.badgeColor,
  'icon': instance.icon,
  'is_virtual': instance.isVirtual,
};

AddressModel _$AddressModelFromJson(Map<String, dynamic> json) => AddressModel(
  city: json['city'] as String?,
  street: json['street'] as String?,
  houseNumber: json['house_number'] as String?,
  apartmentNumber: json['apartment_number'] as String?,
);

Map<String, dynamic> _$AddressModelToJson(AddressModel instance) =>
    <String, dynamic>{
      'city': instance.city,
      'street': instance.street,
      'house_number': instance.houseNumber,
      'apartment_number': instance.apartmentNumber,
    };

ServiceDetailsModel _$ServiceDetailsModelFromJson(Map<String, dynamic> json) =>
    ServiceDetailsModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      price: _servicePriceFromJson(json['price']),
      durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$ServiceDetailsModelToJson(
  ServiceDetailsModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
  'duration_minutes': instance.durationMinutes,
  'icon': instance.icon,
};

PatientDetailsModel _$PatientDetailsModelFromJson(Map<String, dynamic> json) =>
    PatientDetailsModel(
      id: (json['id'] as num?)?.toInt(),
      fullName: json['full_name'] as String?,
      phone: json['phone'] as String?,
      age: (json['age'] as num?)?.toInt(),
      gender: json['gender'] as String?,
      bloodType: json['blood_type'] as String?,
    );

Map<String, dynamic> _$PatientDetailsModelToJson(
  PatientDetailsModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'full_name': instance.fullName,
  'phone': instance.phone,
  'age': instance.age,
  'gender': instance.gender,
  'blood_type': instance.bloodType,
};
