import 'package:json_annotation/json_annotation.dart';

part 'product_details_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ProductDetailsResponseModel {

  ProductDetailsResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory ProductDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsResponseModelFromJson(json);
  final String? status;
  final String? message;
  final ProductDetailsData? data;

  Map<String, dynamic> toJson() =>
      _$ProductDetailsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ProductDetailsData {

  ProductDetailsData({
    this.nameAr,
    this.nameEn,
    this.mainImage,
    this.descriptionAr,
    this.descriptionEn,
    this.categoryId,
    this.brandId,
    this.id,
    this.productImages,
    this.productDetails,
    this.category,
    this.brand,
  });

  factory ProductDetailsData.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsDataFromJson(json);
  @JsonKey(name: 'name_ar')
  final String? nameAr;

  @JsonKey(name: 'name_en')
  final String? nameEn;

  @JsonKey(name: 'main_image')
  final String? mainImage;

  @JsonKey(name: 'description_ar')
  final String? descriptionAr;

  @JsonKey(name: 'description_en')
  final String? descriptionEn;

  @JsonKey(name: 'category_id')
  final int? categoryId;

  @JsonKey(name: 'brand_id')
  final int? brandId;

  final int? id;

  @JsonKey(name: 'product_images')
  final List<ProductImage>? productImages;

  @JsonKey(name: 'product_details')
  final List<ProductDetail>? productDetails;

  final ProductCategory? category;
  final BrandModel? brand;

  Map<String, dynamic> toJson() => _$ProductDetailsDataToJson(this);
}

@JsonSerializable()
class ProductImage {

  ProductImage({
    this.id,
    this.image,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) =>
      _$ProductImageFromJson(json);
  final int? id;
  final String? image;

  Map<String, dynamic> toJson() => _$ProductImageToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ProductDetail {

  ProductDetail({
    this.productId,
    this.sellPrice,
    this.quantity,
    this.discount,
    this.priceAfterDiscount,
    this.merchantId,
    this.id,
    this.merchant,
  });

  factory ProductDetail.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailFromJson(json);
  @JsonKey(name: 'product_id')
  final int? productId;

  @JsonKey(name: 'sell_price')
  final String? sellPrice;

  final int? quantity;
  final int? discount;

  @JsonKey(name: 'price_after_discount')
  final String? priceAfterDiscount;

  @JsonKey(name: 'merchant_id')
  final int? merchantId;

  final int? id;
  final MerchantModel? merchant;

  Map<String, dynamic> toJson() => _$ProductDetailToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MerchantModel {

  MerchantModel({
    this.name,
    this.avatar,
    this.phone,
    this.id,
    this.merchant,
  });

  factory MerchantModel.fromJson(Map<String, dynamic> json) =>
      _$MerchantModelFromJson(json);
  final String? name;
  final String? avatar;
  final String? phone;
  final int? id;
  final MerchantDetails? merchant;

  Map<String, dynamic> toJson() => _$MerchantModelToJson(this);
}

@JsonSerializable()
class MerchantDetails {

  MerchantDetails({
    this.tradeName,
    this.userId,
  });

  factory MerchantDetails.fromJson(Map<String, dynamic> json) =>
      _$MerchantDetailsFromJson(json);
  @JsonKey(name: 'trade_name')
  final String? tradeName;

  @JsonKey(name: 'user_id')
  final int? userId;

  Map<String, dynamic> toJson() => _$MerchantDetailsToJson(this);
}

@JsonSerializable()
class ProductCategory {

  ProductCategory({
    this.nameAr,
    this.nameEn,
    this.id,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryFromJson(json);
  @JsonKey(name: 'name_ar')
  final String? nameAr;

  @JsonKey(name: 'name_en')
  final String? nameEn;

  final int? id;

  Map<String, dynamic> toJson() => _$ProductCategoryToJson(this);
}

@JsonSerializable()
class BrandModel {

  BrandModel({
    this.nameAr,
    this.nameEn,
    this.id,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) =>
      _$BrandModelFromJson(json);
  @JsonKey(name: 'name_ar')
  final String? nameAr;

  @JsonKey(name: 'name_en')
  final String? nameEn;

  final int? id;

  Map<String, dynamic> toJson() => _$BrandModelToJson(this);
}
