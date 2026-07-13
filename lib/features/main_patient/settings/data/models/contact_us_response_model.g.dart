// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_us_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactUsResponseModel _$ContactUsResponseModelFromJson(
        Map<String, dynamic> json) =>
    ContactUsResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ContactUsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ContactUsResponseModelToJson(
        ContactUsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

ContactUsData _$ContactUsDataFromJson(Map<String, dynamic> json) =>
    ContactUsData(
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      address: json['address'] as String?,
      whatsapp: json['whatsapp'] as String?,
    );

Map<String, dynamic> _$ContactUsDataToJson(ContactUsData instance) =>
    <String, dynamic>{
      'email': instance.email,
      'phone': instance.phone,
      'address': instance.address,
      'whatsapp': instance.whatsapp,
    };
