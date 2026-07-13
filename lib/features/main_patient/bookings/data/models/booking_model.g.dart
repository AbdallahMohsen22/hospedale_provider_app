// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingResponse _$BookingResponseFromJson(Map<String, dynamic> json) =>
    BookingResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => BookingModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : PaginationModel.fromJson(
              json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BookingResponseToJson(BookingResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'pagination': instance.pagination,
    };

BookingDetailsResponse _$BookingDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    BookingDetailsResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : BookingModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BookingDetailsResponseToJson(
        BookingDetailsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

CancelBookingResponseModel _$CancelBookingResponseModelFromJson(
        Map<String, dynamic> json) =>
    CancelBookingResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : BookingModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CancelBookingResponseModelToJson(
        CancelBookingResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

BookingModel _$BookingModelFromJson(Map<String, dynamic> json) => BookingModel(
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
      address: json['address'],
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      service: json['service'] == null
          ? null
          : ServiceModel.fromJson(json['service'] as Map<String, dynamic>),
      assignedStaff: json['assigned_staff'] == null
          ? null
          : StaffModel.fromJson(json['assigned_staff'] as Map<String, dynamic>),
      payment: json['payment'] == null
          ? null
          : PaymentModel.fromJson(json['payment'] as Map<String, dynamic>),
      feedback: json['feedback'],
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$BookingModelToJson(BookingModel instance) =>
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
      'assigned_staff': instance.assignedStaff,
      'payment': instance.payment,
      'feedback': instance.feedback,
      'created_at': instance.createdAt,
    };

StaffModel _$StaffModelFromJson(Map<String, dynamic> json) => StaffModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      specialization: json['specialization'] as String?,
      avatar: json['avatar'] as String?,
      rating: json['rating'] as String?,
    );

Map<String, dynamic> _$StaffModelToJson(StaffModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'specialization': instance.specialization,
      'avatar': instance.avatar,
      'rating': instance.rating,
    };

PaymentModel _$PaymentModelFromJson(Map<String, dynamic> json) => PaymentModel(
      amount: json['amount'] as String?,
      method: json['method'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$PaymentModelToJson(PaymentModel instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'method': instance.method,
      'status': instance.status,
    };

PaginationModel _$PaginationModelFromJson(Map<String, dynamic> json) =>
    PaginationModel(
      currentPage: (json['current_page'] as num?)?.toInt(),
      lastPage: (json['last_page'] as num?)?.toInt(),
      perPage: (json['per_page'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PaginationModelToJson(PaginationModel instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'per_page': instance.perPage,
      'total': instance.total,
    };
