import 'package:freezed_annotation/freezed_annotation.dart';

part 'allergy_model.g.dart';

@JsonSerializable()
class AllergyModel {

  AllergyModel({
    this.id,
    this.name,
    this.category,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.pivot,
  });

  factory AllergyModel.fromJson(Map<String, dynamic> json) =>
      _$AllergyModelFromJson(json);
  final int? id;
  final String? name;
  final String? category;
  final String? description;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final AllergyPivotModel? pivot;

  Map<String, dynamic> toJson() => _$AllergyModelToJson(this);
}

@JsonSerializable()
class AllergyPivotModel {

  AllergyPivotModel({
    this.patientId,
    this.allergyId,
    this.severity,
    this.reaction,
    this.createdAt,
    this.updatedAt,
  });

  factory AllergyPivotModel.fromJson(Map<String, dynamic> json) =>
      _$AllergyPivotModelFromJson(json);
  @JsonKey(name: 'patient_id')
  final int? patientId;
  @JsonKey(name: 'allergy_id')
  final int? allergyId;
  final String? severity;
  final String? reaction;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$AllergyPivotModelToJson(this);
}

@JsonSerializable()
class AllergyResponse {

  AllergyResponse({this.status, this.message, this.data});

  factory AllergyResponse.fromJson(Map<String, dynamic> json) =>
      _$AllergyResponseFromJson(json);
  final bool? status;
  final String? message;
  final List<AllergyModel>? data;

  Map<String, dynamic> toJson() => _$AllergyResponseToJson(this);
}

@JsonSerializable()
class GeneralAllergyResponse {

  GeneralAllergyResponse({this.status, this.message});

  factory GeneralAllergyResponse.fromJson(Map<String, dynamic> json) =>
      _$GeneralAllergyResponseFromJson(json);
  final bool? status;
  final String? message;

  Map<String, dynamic> toJson() => _$GeneralAllergyResponseToJson(this);
}
