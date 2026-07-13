// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_orders_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOrdersResponseModel _$GetOrdersResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetOrdersResponseModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => OrderData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetOrdersResponseModelToJson(
        GetOrdersResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

OrderData _$OrderDataFromJson(Map<String, dynamic> json) => OrderData(
      id: (json['id'] as num?)?.toInt(),
      orderNumber: json['order_number'] as String?,
      status: json['status'] as String?,
      totalAmount: json['total_amount'] as num?,
      shippingCost: json['shipping_cost'] as num?,
      discount: json['discount'] as num?,
      tax: json['tax'] as num?,
      createdAt: json['created_at'] as String?,
      merchant: json['merchant'] == null
          ? null
          : Merchant.fromJson(json['merchant'] as Map<String, dynamic>),
      shippingAddress: json['shipping_address'] == null
          ? null
          : ShippingAddress.fromJson(
              json['shipping_address'] as Map<String, dynamic>),
      review: json['review'],
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => OrderProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
      services: json['services'] as List<dynamic>?,
    );

Map<String, dynamic> _$OrderDataToJson(OrderData instance) => <String, dynamic>{
      'id': instance.id,
      'order_number': instance.orderNumber,
      'status': instance.status,
      'total_amount': instance.totalAmount,
      'shipping_cost': instance.shippingCost,
      'discount': instance.discount,
      'tax': instance.tax,
      'created_at': instance.createdAt,
      'merchant': instance.merchant?.toJson(),
      'shipping_address': instance.shippingAddress?.toJson(),
      'review': instance.review,
      'products': instance.products?.map((e) => e.toJson()).toList(),
      'services': instance.services,
    };

Merchant _$MerchantFromJson(Map<String, dynamic> json) => Merchant(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      tradeName: json['trade_name'] as String?,
    );

Map<String, dynamic> _$MerchantToJson(Merchant instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'trade_name': instance.tradeName,
    };

ShippingAddress _$ShippingAddressFromJson(Map<String, dynamic> json) =>
    ShippingAddress(
      id: (json['id'] as num?)?.toInt(),
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      buildingNumber: json['building_number'] as String?,
      flotNumber: json['flot_number'] as String?,
      city: json['city'] as String?,
      postCode: json['post_code'] as String?,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$ShippingAddressToJson(ShippingAddress instance) =>
    <String, dynamic>{
      'id': instance.id,
      'address': instance.address,
      'phone': instance.phone,
      'building_number': instance.buildingNumber,
      'flot_number': instance.flotNumber,
      'city': instance.city,
      'post_code': instance.postCode,
      'location': instance.location?.toJson(),
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      lat: json['lat'] as String?,
      longValue: json['long'] as String?,
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'lat': instance.lat,
      'long': instance.longValue,
    };

OrderProduct _$OrderProductFromJson(Map<String, dynamic> json) => OrderProduct(
      price: json['price'] as String?,
      quantity: (json['quantity'] as num?)?.toInt(),
      product: json['product'] == null
          ? null
          : ProductDetails.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderProductToJson(OrderProduct instance) =>
    <String, dynamic>{
      'price': instance.price,
      'quantity': instance.quantity,
      'product': instance.product?.toJson(),
    };

ProductDetails _$ProductDetailsFromJson(Map<String, dynamic> json) =>
    ProductDetails(
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      mainImage: json['main_image'] as String?,
      images: json['images'] as List<dynamic>?,
    );

Map<String, dynamic> _$ProductDetailsToJson(ProductDetails instance) =>
    <String, dynamic>{
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'main_image': instance.mainImage,
      'images': instance.images,
    };
