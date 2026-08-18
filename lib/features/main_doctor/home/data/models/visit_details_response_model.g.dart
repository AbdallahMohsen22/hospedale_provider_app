// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisitDetailsResponseModel _$VisitDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    VisitDetailsResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : VisitDetailsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VisitDetailsResponseModelToJson(
        VisitDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

VisitDetailsData _$VisitDetailsDataFromJson(Map<String, dynamic> json) =>
    VisitDetailsData(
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
          : ServiceDetailsModel.fromJson(
              json['service'] as Map<String, dynamic>),
      patient: json['patient'] == null
          ? null
          : PatientDetailsModel.fromJson(
              json['patient'] as Map<String, dynamic>),
      payment: json['payment'],
      feedback: json['feedback'],
      createdAt: json['created_at'] as String?,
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
        ServiceDetailsModel instance) =>
    <String, dynamic>{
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
        PatientDetailsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'phone': instance.phone,
      'age': instance.age,
      'gender': instance.gender,
      'blood_type': instance.bloodType,
    };
