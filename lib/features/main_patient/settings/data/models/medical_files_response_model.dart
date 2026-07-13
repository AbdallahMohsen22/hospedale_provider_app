import 'package:json_annotation/json_annotation.dart';

part 'medical_files_response_model.g.dart';

@JsonSerializable()
class MedicalFilesResponseModel {
  MedicalFilesResponseModel({this.status, this.message, this.data});

  factory MedicalFilesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MedicalFilesResponseModelFromJson(json);

  final bool? status;
  final String? message;
  final List<MedicalFileData>? data;

  Map<String, dynamic> toJson() => _$MedicalFilesResponseModelToJson(this);
}

@JsonSerializable()
class SingleMedicalFileResponseModel {
  SingleMedicalFileResponseModel({this.status, this.message, this.data});

  factory SingleMedicalFileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SingleMedicalFileResponseModelFromJson(json);

  final bool? status;
  final String? message;
  final MedicalFileData? data;

  Map<String, dynamic> toJson() => _$SingleMedicalFileResponseModelToJson(this);
}

@JsonSerializable()
class MedicalFileData {
  MedicalFileData({
    this.id,
    this.title,
    this.category,
    this.description,
    this.fileUrl,
    this.fileSize,
    this.uploadedAt,
  });

  factory MedicalFileData.fromJson(Map<String, dynamic> json) =>
      _$MedicalFileDataFromJson(json);

  final int? id;
  final String? title;
  final String? category;
  final String? description;
  @JsonKey(name: 'file_url')
  final String? fileUrl;
  @JsonKey(name: 'file_size')
  final String? fileSize;
  @JsonKey(name: 'uploaded_at')
  final String? uploadedAt;

  Map<String, dynamic> toJson() => _$MedicalFileDataToJson(this);
}
