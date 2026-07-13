import 'package:json_annotation/json_annotation.dart';

part 'get_products_of_category_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetProductsOfCategoryResponseModel {

  GetProductsOfCategoryResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetProductsOfCategoryResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$GetProductsOfCategoryResponseModelFromJson(json);
  final String? status;
  final String? message;
  final ProductsPaginationData? data;

  Map<String, dynamic> toJson() =>
      _$GetProductsOfCategoryResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ProductsPaginationData {

  ProductsPaginationData({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory ProductsPaginationData.fromJson(Map<String, dynamic> json) =>
      _$ProductsPaginationDataFromJson(json);
  @JsonKey(name: 'current_page')
  final int? currentPage;

  final List<ProductItem>? data;

  @JsonKey(name: 'first_page_url')
  final String? firstPageUrl;

  final int? from;

  @JsonKey(name: 'last_page')
  final int? lastPage;

  @JsonKey(name: 'last_page_url')
  final String? lastPageUrl;

  final List<PaginationLink>? links;

  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;

  final String? path;

  @JsonKey(name: 'per_page')
  final int? perPage;

  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;

  final int? to;
  final int? total;

  Map<String, dynamic> toJson() => _$ProductsPaginationDataToJson(this);
}

@JsonSerializable()
class PaginationLink {

  PaginationLink({
    this.url,
    this.label,
    this.active,
  });

  factory PaginationLink.fromJson(Map<String, dynamic> json) =>
      _$PaginationLinkFromJson(json);
  final String? url;
  final String? label;
  final bool? active;

  Map<String, dynamic> toJson() => _$PaginationLinkToJson(this);
}

@JsonSerializable()
class ProductItem {

  // /// Backend sends location as a stringified JSON
  // final String? location;
  //
  // final num? distance;

  ProductItem({
    this.id,
    this.productId,
    this.nameAr,
    this.nameEn,
    this.mainImage,
    this.sellPrice,
    this.quantity,
    this.discount,
    this.priceAfterDiscount,
    this.merchantId,
    // this.location,
    // this.distance,
  });

  factory ProductItem.fromJson(Map<String, dynamic> json) =>
      _$ProductItemFromJson(json);
  final int? id;

  @JsonKey(name: 'product_id')
  final int? productId;

  @JsonKey(name: 'name_ar')
  final String? nameAr;

  @JsonKey(name: 'name_en')
  final String? nameEn;

  @JsonKey(name: 'main_image')
  final String? mainImage;

  @JsonKey(name: 'sell_price')
  final String? sellPrice;

  final int? quantity;
  final int? discount;

  @JsonKey(name: 'price_after_discount')
  final String? priceAfterDiscount;

  @JsonKey(name: 'merchant_id')
  final int? merchantId;

  Map<String, dynamic> toJson() => _$ProductItemToJson(this);
}
