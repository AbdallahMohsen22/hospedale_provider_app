import 'package:json_annotation/json_annotation.dart';

part 'notifications_marked_as_read_response_model.g.dart';

@JsonSerializable()
class NotificationsMarkedAsReadResponseModel { // null in your case, but flexible

  NotificationsMarkedAsReadResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory NotificationsMarkedAsReadResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$NotificationsMarkedAsReadResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final dynamic data;

  Map<String, dynamic> toJson() =>
      _$NotificationsMarkedAsReadResponseModelToJson(this);
}
