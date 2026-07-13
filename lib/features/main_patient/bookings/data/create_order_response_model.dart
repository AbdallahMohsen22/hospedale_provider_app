import 'package:json_annotation/json_annotation.dart';

part 'create_order_response_model.g.dart';

@JsonSerializable()
class CreateOrderResponseModel {
  const CreateOrderResponseModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory CreateOrderResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderResponseModelFromJson(json);

  final String status;
  final String message;
  final dynamic data;

  Map<String, dynamic> toJson() => _$CreateOrderResponseModelToJson(this);
}
