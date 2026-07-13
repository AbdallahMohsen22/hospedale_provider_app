import 'package:json_annotation/json_annotation.dart';

part 'get_sliders_response_model.g.dart';

@JsonSerializable()
class GetSlidersResponseModel {

  GetSlidersResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetSlidersResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetSlidersResponseModelFromJson(json);
  final String? status;
  final String? message;
  final List<SliderItem>? data;

  Map<String, dynamic> toJson() => _$GetSlidersResponseModelToJson(this);
}

@JsonSerializable()
class SliderItem {

  SliderItem({
    this.id,
    this.titleAr,
    this.titleEn,
    this.slider,
    this.productId,
    this.createdAt,
    this.updatedAt,
    this.product,
  });

  factory SliderItem.fromJson(Map<String, dynamic> json) =>
      _$SliderItemFromJson(json);
  final int? id;
  @JsonKey(name: 'title_ar')
  final String? titleAr;
  @JsonKey(name: 'title_en')
  final String? titleEn;
  final String? slider;
  @JsonKey(name: 'product_id')
  final int? productId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final dynamic product;

  Map<String, dynamic> toJson() => _$SliderItemToJson(this);
}
