import 'package:json_annotation/json_annotation.dart';

part 'emr_response_model.g.dart';

@JsonSerializable()
class EmrResponseModel {
  EmrResponseModel({this.status, this.message, this.data});

  factory EmrResponseModel.fromJson(Map<String, dynamic> json) =>
      _$EmrResponseModelFromJson(json);

  final bool? status;
  final String? message;
  final List<EmrRecord>? data;

  Map<String, dynamic> toJson() => _$EmrResponseModelToJson(this);
}

@JsonSerializable()
class EmrRecord {
  EmrRecord({
    this.id,
    this.visitId,
    this.resourceType,
    this.display,
    this.data,
    this.isSigned,
    this.signedAt,
    this.createdAt,
    this.doctor,
  });

  factory EmrRecord.fromJson(Map<String, dynamic> json) =>
      _$EmrRecordFromJson(json);

  final int? id;
  @JsonKey(name: 'visit_id')
  final int? visitId;
  @JsonKey(name: 'resource_type')
  final String? resourceType;
  final String? display;
  final Map<String, dynamic>? data;
  @JsonKey(name: 'is_signed')
  final bool? isSigned;
  @JsonKey(name: 'signed_at')
  final String? signedAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  final EmrDoctor? doctor;

  Map<String, dynamic> toJson() => _$EmrRecordToJson(this);
}

@JsonSerializable()
class EmrDoctor {
  EmrDoctor({this.id, this.name, this.avatar});

  factory EmrDoctor.fromJson(Map<String, dynamic> json) =>
      _$EmrDoctorFromJson(json);

  final int? id;
  final String? name;
  final String? avatar;

  Map<String, dynamic> toJson() => _$EmrDoctorToJson(this);
}
