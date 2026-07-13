import 'package:json_annotation/json_annotation.dart';

part 'get_orders_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetOrdersResponseModel {

  GetOrdersResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetOrdersResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetOrdersResponseModelFromJson(json);
  final String? status;
  final String? message;
  final List<OrderData>? data;

  Map<String, dynamic> toJson() => _$GetOrdersResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class OrderData {

  OrderData({
    this.id,
    this.orderNumber,
    this.status,
    this.totalAmount,
    this.shippingCost,
    this.discount,
    this.tax,
    this.createdAt,
    this.merchant,
    this.shippingAddress,
    this.review,
    this.products,
    this.services,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) =>
      _$OrderDataFromJson(json);
  final int? id;
  @JsonKey(name: "order_number")
  final String? orderNumber;
  final String? status;
  @JsonKey(name: "total_amount")
  final num? totalAmount;
  @JsonKey(name: "shipping_cost")
  final num? shippingCost;
  final num? discount;
  final num? tax;
  @JsonKey(name: "created_at")
  final String? createdAt;

  final Merchant? merchant;
  @JsonKey(name: "shipping_address")
  final ShippingAddress? shippingAddress;

  final dynamic review;
  final List<OrderProduct>? products;
  final List<dynamic>? services;

  Map<String, dynamic> toJson() => _$OrderDataToJson(this);
}

@JsonSerializable()
class Merchant {

  Merchant({
    this.id,
    this.name,
    this.phone,
    this.tradeName,
  });

  factory Merchant.fromJson(Map<String, dynamic> json) =>
      _$MerchantFromJson(json);
  final int? id;
  final String? name;
  final String? phone;
  @JsonKey(name: "trade_name")
  final String? tradeName;

  Map<String, dynamic> toJson() => _$MerchantToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ShippingAddress {

  ShippingAddress({
    this.id,
    this.address,
    this.phone,
    this.buildingNumber,
    this.flotNumber,
    this.city,
    this.postCode,
    this.location,
    this.createdAt,
    this.updatedAt,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) =>
      _$ShippingAddressFromJson(json);
  final int? id;
  final String? address;
  final String? phone;
  @JsonKey(name: "building_number")
  final String? buildingNumber;
  @JsonKey(name: "flot_number")
  final String? flotNumber;
  final String? city;
  @JsonKey(name: "post_code")
  final String? postCode;
  final Location? location;

  @JsonKey(name: "created_at")
  final String? createdAt;
  @JsonKey(name: "updated_at")
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$ShippingAddressToJson(this);
}

@JsonSerializable()
class Location {

  Location({
    this.lat,
    this.longValue,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);
  final String? lat;
  @JsonKey(name: "long")
  final String? longValue;

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}

@JsonSerializable(explicitToJson: true)
class OrderProduct {

  OrderProduct({
    this.price,
    this.quantity,
    this.product,
  });

  factory OrderProduct.fromJson(Map<String, dynamic> json) =>
      _$OrderProductFromJson(json);
  final String? price;
  final int? quantity;
  final ProductDetails? product;

  Map<String, dynamic> toJson() => _$OrderProductToJson(this);
}

@JsonSerializable()
class ProductDetails {

  ProductDetails({
    this.nameAr,
    this.nameEn,
    this.mainImage,
    this.images,
  });

  factory ProductDetails.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsFromJson(json);
  @JsonKey(name: "name_ar")
  final String? nameAr;
  @JsonKey(name: "name_en")
  final String? nameEn;
  @JsonKey(name: "main_image")
  final String? mainImage;
  final List<dynamic>? images;

  Map<String, dynamic> toJson() => _$ProductDetailsToJson(this);
}
