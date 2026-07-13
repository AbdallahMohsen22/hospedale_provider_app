// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_sliders_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSlidersResponseModel _$GetSlidersResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetSlidersResponseModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SliderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetSlidersResponseModelToJson(
        GetSlidersResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

SliderItem _$SliderItemFromJson(Map<String, dynamic> json) => SliderItem(
      id: (json['id'] as num?)?.toInt(),
      titleAr: json['title_ar'] as String?,
      titleEn: json['title_en'] as String?,
      slider: json['slider'] as String?,
      productId: (json['product_id'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      product: json['product'],
    );

Map<String, dynamic> _$SliderItemToJson(SliderItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title_ar': instance.titleAr,
      'title_en': instance.titleEn,
      'slider': instance.slider,
      'product_id': instance.productId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'product': instance.product,
    };
