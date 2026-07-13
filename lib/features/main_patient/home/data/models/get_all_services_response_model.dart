import 'package:json_annotation/json_annotation.dart';

part 'get_all_services_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllServicesResponseModel {

  GetAllServicesResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetAllServicesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllServicesResponseModelFromJson(json);
  final String? status;
  final String? message;
  final ServicesPaginationData? data;

  Map<String, dynamic> toJson() =>
      _$GetAllServicesResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ServicesPaginationData {

  ServicesPaginationData({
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

  factory ServicesPaginationData.fromJson(Map<String, dynamic> json) =>
      _$ServicesPaginationDataFromJson(json);
  @JsonKey(name: "current_page")
  final int? currentPage;

  final List<AllServiceData>? data;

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
      _$ServicesPaginationDataToJson(this);
}

@JsonSerializable()
class AllServiceData {

  AllServiceData({
    this.id,
    this.nameAr,
    this.nameEn,
    this.image,
    this.price,
    this.merchantId,
  });

  factory AllServiceData.fromJson(Map<String, dynamic> json) =>
      _$AllServiceDataFromJson(json);
  final int? id;

  @JsonKey(name: "name_ar")
  final String? nameAr;

  @JsonKey(name: "name_en")
  final String? nameEn;

  final String? image;
  final String? price;

  @JsonKey(name: "merchant_id")
  final int? merchantId;

  Map<String, dynamic> toJson() => _$AllServiceDataToJson(this);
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
