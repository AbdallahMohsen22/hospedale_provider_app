import 'package:json_annotation/json_annotation.dart';

part 'checkout_response_model.g.dart';

@JsonSerializable()
class CheckoutResponseModel {
  CheckoutResponseModel({this.status, this.message, this.data});

  factory CheckoutResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CheckoutResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final CheckoutData? data;
}

@JsonSerializable()
class CheckoutData {
  CheckoutData({this.payment, this.paymentUrl});

  factory CheckoutData.fromJson(Map<String, dynamic> json) =>
      _$CheckoutDataFromJson(json);
  final CheckoutPaymentModel? payment;
  @JsonKey(name: 'payment_url')
  final String? paymentUrl;
}

@JsonSerializable()
class CheckoutPaymentModel {
  CheckoutPaymentModel({
    this.id,
    this.visitId,
    this.patientId,
    this.amount,
    this.method,
    this.status,
    this.transactionRef,
    this.notes,
    this.paidAt,
    this.createdAt,
    this.updatedAt,
  });

  factory CheckoutPaymentModel.fromJson(Map<String, dynamic> json) =>
      _$CheckoutPaymentModelFromJson(json);
  final int? id;
  @JsonKey(name: 'visit_id')
  final int? visitId;
  @JsonKey(name: 'patient_id')
  final int? patientId;
  final String? amount;
  final String? method;
  final String? status;
  @JsonKey(name: 'transaction_ref')
  final String? transactionRef;
  final String? notes;
  @JsonKey(name: 'paid_at')
  final String? paidAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
}
