import 'package:json_annotation/json_annotation.dart';

part 'loyality_points_response_model.g.dart';

@JsonSerializable()
class LoyalityPointsResponseModel {

  LoyalityPointsResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory LoyalityPointsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoyalityPointsResponseModelFromJson(json);
  final String? status;
  final String? message;
  final LoyalityPointsData? data;

  Map<String, dynamic> toJson() => _$LoyalityPointsResponseModelToJson(this);
}

@JsonSerializable()
class LoyalityPointsData {

  LoyalityPointsData({
    this.loyalityPointsNumber,
  });

  factory LoyalityPointsData.fromJson(Map<String, dynamic> json) =>
      _$LoyalityPointsDataFromJson(json);
  @JsonKey(name: 'loyality_points_number')
  final int? loyalityPointsNumber;

  Map<String, dynamic> toJson() => _$LoyalityPointsDataToJson(this);
}
