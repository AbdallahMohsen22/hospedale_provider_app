// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckoutResponseModel _$CheckoutResponseModelFromJson(
        Map<String, dynamic> json) =>
    CheckoutResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : CheckoutData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CheckoutResponseModelToJson(
        CheckoutResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

CheckoutData _$CheckoutDataFromJson(Map<String, dynamic> json) => CheckoutData(
      payment: json['payment'] == null
          ? null
          : CheckoutPaymentModel.fromJson(
              json['payment'] as Map<String, dynamic>),
      paymentUrl: json['payment_url'] as String?,
    );

Map<String, dynamic> _$CheckoutDataToJson(CheckoutData instance) =>
    <String, dynamic>{
      'payment': instance.payment,
      'payment_url': instance.paymentUrl,
    };

CheckoutPaymentModel _$CheckoutPaymentModelFromJson(
        Map<String, dynamic> json) =>
    CheckoutPaymentModel(
      id: (json['id'] as num?)?.toInt(),
      visitId: (json['visit_id'] as num?)?.toInt(),
      patientId: (json['patient_id'] as num?)?.toInt(),
      amount: json['amount'] as String?,
      method: json['method'] as String?,
      status: json['status'] as String?,
      transactionRef: json['transaction_ref'] as String?,
      notes: json['notes'] as String?,
      paidAt: json['paid_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$CheckoutPaymentModelToJson(
        CheckoutPaymentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'visit_id': instance.visitId,
      'patient_id': instance.patientId,
      'amount': instance.amount,
      'method': instance.method,
      'status': instance.status,
      'transaction_ref': instance.transactionRef,
      'notes': instance.notes,
      'paid_at': instance.paidAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
