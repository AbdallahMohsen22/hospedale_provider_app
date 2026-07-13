import 'package:json_annotation/json_annotation.dart';

part 'get_all_products_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllProductsResponseModel {

  GetAllProductsResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetAllProductsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllProductsResponseModelFromJson(json);
  final String? status;
  final String? message;
  final ProductsPaginationData? data;

  Map<String, dynamic> toJson() =>
      _$GetAllProductsResponseModelToJson(this);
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
  @JsonKey(name: "current_page")
  final int? currentPage;

  final List<ProductData>? data;

  @JsonKey(name: "first_page_url")
  final String? firstPageUrl;

  final int? from;

  @JsonKey(name: "last_page")
  final int? lastPage;

  @JsonKey(name: "last_page_url")
  final String? lastPageUrl;

  final List<PageLink>? links;

  @JsonKey(name: "next_page_url")
  final String? nextPageUrl;

  final String? path;

  @JsonKey(name: "per_page")
  final int? perPage;

  @JsonKey(name: "prev_page_url")
  final String? prevPageUrl;

  final int? to;
  final int? total;

  Map<String, dynamic> toJson() =>
      _$ProductsPaginationDataToJson(this);
}

@JsonSerializable()
class ProductData {

  ProductData({
    this.id,
    this.nameAr,
    this.nameEn,
    this.mainImage,
    this.sellPrice,
    this.quantity,
    this.discount,
    this.priceAfterDiscount,
    this.merchantId,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) =>
      _$ProductDataFromJson(json);
  final int? id;

  @JsonKey(name: "name_ar")
  final String? nameAr;

  @JsonKey(name: "name_en")
  final String? nameEn;

  @JsonKey(name: "main_image")
  final String? mainImage;

  @JsonKey(name: "sell_price")
  final String? sellPrice;

  final int? quantity;

  final int? discount;

  @JsonKey(name: "price_after_discount")
  final String? priceAfterDiscount;

  @JsonKey(name: "merchant_id")
  final int? merchantId;

  Map<String, dynamic> toJson() => _$ProductDataToJson(this);
}

@JsonSerializable()
class PageLink {

  PageLink({
    this.url,
    this.label,
    this.active,
  });

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      _$PageLinkFromJson(json);
  final String? url;
  final String? label;
  final bool? active;

  Map<String, dynamic> toJson() => _$PageLinkToJson(this);
}
