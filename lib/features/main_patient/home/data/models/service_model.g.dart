// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServiceResponse _$ServiceResponseFromJson(Map<String, dynamic> json) =>
    ServiceResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ServiceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ServiceResponseToJson(ServiceResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

ServiceModel _$ServiceModelFromJson(Map<String, dynamic> json) => ServiceModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      nameAr: json['name_ar'] as String?,
      nameHe: json['name_he'] as String?,
      description: json['description'] as String?,
      descriptionAr: json['description_ar'] as String?,
      descriptionHe: json['description_he'] as String?,
      price: json['price'],
      durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
      durationHuman: json['duration_human'] as String?,
      categoryId: (json['category_id'] as num?)?.toInt(),
      categoryName: json['category_name'] as String?,
      categoryNameAr: json['category_name_ar'] as String?,
      categoryNameHe: json['category_name_he'] as String?,
      classification: json['classification'] as String?,
      deliveryType: json['delivery_type'] as String?,
      frequencyType: json['frequency_type'] as String?,
      icon: json['icon'] as String?,
      isActive: json['is_active'] as bool?,
    );

Map<String, dynamic> _$ServiceModelToJson(ServiceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'name_ar': instance.nameAr,
      'name_he': instance.nameHe,
      'description': instance.description,
      'description_ar': instance.descriptionAr,
      'description_he': instance.descriptionHe,
      'price': instance.price,
      'duration_minutes': instance.durationMinutes,
      'duration_human': instance.durationHuman,
      'category_id': instance.categoryId,
      'category_name': instance.categoryName,
      'category_name_ar': instance.categoryNameAr,
      'category_name_he': instance.categoryNameHe,
      'classification': instance.classification,
      'delivery_type': instance.deliveryType,
      'frequency_type': instance.frequencyType,
      'icon': instance.icon,
      'is_active': instance.isActive,
    };

OneServiceDetailsResponse _$OneServiceDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    OneServiceDetailsResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ServiceModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OneServiceDetailsResponseToJson(
        OneServiceDetailsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
