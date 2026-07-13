import 'package:intl/intl.dart';
import 'package:json_annotation/json_annotation.dart';

part 'service_model.g.dart';

@JsonSerializable()
class ServiceResponse {

  ServiceResponse({this.status, this.message, this.data});

  factory ServiceResponse.fromJson(Map<String, dynamic> json) =>
      _$ServiceResponseFromJson(json);
  final bool? status;
  final String? message;
  final List<ServiceModel>? data;
}

@JsonSerializable()
class ServiceModel {

  ServiceModel({
    this.id,
    this.name,
    this.nameAr,
    this.nameHe,
    this.description,
    this.descriptionAr,
    this.descriptionHe,
    this.price,
    this.durationMinutes,
    this.durationHuman,
    this.categoryId,
    this.categoryName,
    this.categoryNameAr,
    this.categoryNameHe,
    this.classification,
    this.deliveryType,
    this.frequencyType,
    this.icon,
    this.isActive,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceModelFromJson(json);

  final int? id;
  final String? name;
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_he')
  final String? nameHe;
  final String? description;
  @JsonKey(name: 'description_ar')
  final String? descriptionAr;
  @JsonKey(name: 'description_he')
  final String? descriptionHe;
  final dynamic price;
  @JsonKey(name: 'duration_minutes')
  final int? durationMinutes;
  @JsonKey(name: 'duration_human')
  final String? durationHuman;
  @JsonKey(name: 'category_id')
  final int? categoryId;
  @JsonKey(name: 'category_name')
  final String? categoryName;
  @JsonKey(name: 'category_name_ar')
  final String? categoryNameAr;
  @JsonKey(name: 'category_name_he')
  final String? categoryNameHe;
  final String? classification;
  @JsonKey(name: 'delivery_type')
  final String? deliveryType;
  @JsonKey(name: 'frequency_type')
  final String? frequencyType;
  final String? icon;
  @JsonKey(name: 'is_active')
  final bool? isActive;

  /// Service name for the active app locale (en / ar / he).
  String? get localizedName {
    final locale = Intl.getCurrentLocale();
    if (locale == 'en') {
      return name ?? nameAr ?? nameHe;
    }
    if (locale == 'ar') {
      return nameAr ?? name ?? nameHe;
    }
    return nameHe ?? name ?? nameAr;
  }

  /// Service description for the active app locale (en / ar / he).
  String? get localizedDescription {
    final locale = Intl.getCurrentLocale();
    if (locale == 'en') {
      return description ?? descriptionAr ?? descriptionHe;
    }
    if (locale == 'ar') {
      return descriptionAr ?? description ?? descriptionHe;
    }
    return descriptionHe ?? description ?? descriptionAr;
  }

  /// Category name for the active app locale (en / ar / he).
  String? get localizedCategoryName {
    final locale = Intl.getCurrentLocale();
    if (locale == 'en') {
      return categoryName ?? categoryNameAr ?? categoryNameHe;
    }
    if (locale == 'ar') {
      return categoryNameAr ?? categoryName ?? categoryNameHe;
    }
    return categoryNameHe ?? categoryName ?? categoryNameAr;
  }
}

@JsonSerializable()
class OneServiceDetailsResponse {
  final bool? status;
  final String? message;
  final ServiceModel? data;

  OneServiceDetailsResponse({this.status, this.message, this.data});

  factory OneServiceDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$OneServiceDetailsResponseFromJson(json);
}

