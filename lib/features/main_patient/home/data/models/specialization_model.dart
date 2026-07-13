import 'package:intl/intl.dart';
import 'package:json_annotation/json_annotation.dart';

part 'specialization_model.g.dart';

@JsonSerializable()
class SpecializationResponse {
  final bool? status;
  final String? message;
  final List<SpecializationModel>? data;

  SpecializationResponse({this.status, this.message, this.data});

  factory SpecializationResponse.fromJson(Map<String, dynamic> json) =>
      _$SpecializationResponseFromJson(json);
}

@JsonSerializable()
class SpecializationModel {
  final int? id;
  final String? name;
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_he')
  final String? nameHe;
  final String? icon;

  SpecializationModel({
    this.id,
    this.name,
    this.nameAr,
    this.nameHe,
    this.icon,
  });

  factory SpecializationModel.fromJson(Map<String, dynamic> json) =>
      _$SpecializationModelFromJson(json);

  String? get localizedName {
    final locale = Intl.getCurrentLocale();
    if (locale == 'en') {
      return name ?? nameAr ?? nameHe;
    }
    if (locale == 'ar') {
      return nameAr ?? name ?? nameHe;
    }
    return nameHe ?? name ?? nameAr;
  }
}
