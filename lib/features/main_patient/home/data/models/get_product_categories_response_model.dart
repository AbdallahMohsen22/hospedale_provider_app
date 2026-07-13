import 'package:json_annotation/json_annotation.dart';

part 'get_product_categories_response_model.g.dart';

@JsonSerializable()
class GetProductCategoriesResponseModel {

  GetProductCategoriesResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetProductCategoriesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetProductCategoriesResponseModelFromJson(json);
  final String? status;
  final String? message;
  final List<ProductCategory>? data;

  Map<String, dynamic> toJson() =>
      _$GetProductCategoriesResponseModelToJson(this);
}

@JsonSerializable()
class ProductCategory {

  ProductCategory({
    this.id,
    this.nameAr,
    this.nameEn,
    this.image,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryFromJson(json);
  final int? id;

  @JsonKey(name: 'name_ar')
  final String? nameAr;

  @JsonKey(name: 'name_en')
  final String? nameEn;

  final String? image;

  Map<String, dynamic> toJson() =>
      _$ProductCategoryToJson(this);
}
