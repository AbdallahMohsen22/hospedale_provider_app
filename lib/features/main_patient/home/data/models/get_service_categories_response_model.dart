import 'package:json_annotation/json_annotation.dart';

part 'get_service_categories_response_model.g.dart';

@JsonSerializable()
class GetServiceCategoriesResponseModel {

  GetServiceCategoriesResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetServiceCategoriesResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$GetServiceCategoriesResponseModelFromJson(json);
  final String? status;
  final String? message;
  final List<ServiceCategory>? data;

  Map<String, dynamic> toJson() =>
      _$GetServiceCategoriesResponseModelToJson(this);
}

@JsonSerializable()
class ServiceCategory {

  ServiceCategory({
    this.id,
    this.nameAr,
    this.nameEn,
  });

  factory ServiceCategory.fromJson(Map<String, dynamic> json) =>
      _$ServiceCategoryFromJson(json);
  final int? id;
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;

  Map<String, dynamic> toJson() => _$ServiceCategoryToJson(this);
}
