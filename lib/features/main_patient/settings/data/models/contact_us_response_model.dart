import 'package:json_annotation/json_annotation.dart';

part 'contact_us_response_model.g.dart';

@JsonSerializable()
class ContactUsResponseModel {

  ContactUsResponseModel({this.status, this.message, this.data});

  factory ContactUsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ContactUsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final ContactUsData? data;

  Map<String, dynamic> toJson() => _$ContactUsResponseModelToJson(this);
}

@JsonSerializable()
class ContactUsData {

  ContactUsData({this.email, this.phone, this.address, this.whatsapp});

  factory ContactUsData.fromJson(Map<String, dynamic> json) =>
      _$ContactUsDataFromJson(json);
  final String? email;
  final String? phone;
  final String? address;
  final String? whatsapp;

  Map<String, dynamic> toJson() => _$ContactUsDataToJson(this);
}
