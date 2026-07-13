// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductDetailsResponseModel _$ProductDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    ProductDetailsResponseModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ProductDetailsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductDetailsResponseModelToJson(
        ProductDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

ProductDetailsData _$ProductDetailsDataFromJson(Map<String, dynamic> json) =>
    ProductDetailsData(
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      mainImage: json['main_image'] as String?,
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
      categoryId: (json['category_id'] as num?)?.toInt(),
      brandId: (json['brand_id'] as num?)?.toInt(),
      id: (json['id'] as num?)?.toInt(),
      productImages: (json['product_images'] as List<dynamic>?)
          ?.map((e) => ProductImage.fromJson(e as Map<String, dynamic>))
          .toList(),
      productDetails: (json['product_details'] as List<dynamic>?)
          ?.map((e) => ProductDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      category: json['category'] == null
          ? null
          : ProductCategory.fromJson(json['category'] as Map<String, dynamic>),
      brand: json['brand'] == null
          ? null
          : BrandModel.fromJson(json['brand'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductDetailsDataToJson(ProductDetailsData instance) =>
    <String, dynamic>{
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'main_image': instance.mainImage,
      'description_ar': instance.descriptionAr,
      'description_en': instance.descriptionEn,
      'category_id': instance.categoryId,
      'brand_id': instance.brandId,
      'id': instance.id,
      'product_images': instance.productImages?.map((e) => e.toJson()).toList(),
      'product_details':
          instance.productDetails?.map((e) => e.toJson()).toList(),
      'category': instance.category?.toJson(),
      'brand': instance.brand?.toJson(),
    };

ProductImage _$ProductImageFromJson(Map<String, dynamic> json) => ProductImage(
      id: (json['id'] as num?)?.toInt(),
      image: json['image'] as String?,
    );

Map<String, dynamic> _$ProductImageToJson(ProductImage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
    };

ProductDetail _$ProductDetailFromJson(Map<String, dynamic> json) =>
    ProductDetail(
      productId: (json['product_id'] as num?)?.toInt(),
      sellPrice: json['sell_price'] as String?,
      quantity: (json['quantity'] as num?)?.toInt(),
      discount: (json['discount'] as num?)?.toInt(),
      priceAfterDiscount: json['price_after_discount'] as String?,
      merchantId: (json['merchant_id'] as num?)?.toInt(),
      id: (json['id'] as num?)?.toInt(),
      merchant: json['merchant'] == null
          ? null
          : MerchantModel.fromJson(json['merchant'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductDetailToJson(ProductDetail instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'sell_price': instance.sellPrice,
      'quantity': instance.quantity,
      'discount': instance.discount,
      'price_after_discount': instance.priceAfterDiscount,
      'merchant_id': instance.merchantId,
      'id': instance.id,
      'merchant': instance.merchant?.toJson(),
    };

MerchantModel _$MerchantModelFromJson(Map<String, dynamic> json) =>
    MerchantModel(
      name: json['name'] as String?,
      avatar: json['avatar'] as String?,
      phone: json['phone'] as String?,
      id: (json['id'] as num?)?.toInt(),
      merchant: json['merchant'] == null
          ? null
          : MerchantDetails.fromJson(json['merchant'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MerchantModelToJson(MerchantModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'avatar': instance.avatar,
      'phone': instance.phone,
      'id': instance.id,
      'merchant': instance.merchant?.toJson(),
    };

MerchantDetails _$MerchantDetailsFromJson(Map<String, dynamic> json) =>
    MerchantDetails(
      tradeName: json['trade_name'] as String?,
      userId: (json['user_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MerchantDetailsToJson(MerchantDetails instance) =>
    <String, dynamic>{
      'trade_name': instance.tradeName,
      'user_id': instance.userId,
    };

ProductCategory _$ProductCategoryFromJson(Map<String, dynamic> json) =>
    ProductCategory(
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ProductCategoryToJson(ProductCategory instance) =>
    <String, dynamic>{
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'id': instance.id,
    };

BrandModel _$BrandModelFromJson(Map<String, dynamic> json) => BrandModel(
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BrandModelToJson(BrandModel instance) =>
    <String, dynamic>{
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'id': instance.id,
    };
