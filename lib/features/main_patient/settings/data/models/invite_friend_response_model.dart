import 'package:json_annotation/json_annotation.dart';

part 'invite_friend_response_model.g.dart';

@JsonSerializable()
class InviteFriendResponseModel {

  InviteFriendResponseModel({this.status, this.message, this.data});

  factory InviteFriendResponseModel.fromJson(Map<String, dynamic> json) =>
      _$InviteFriendResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final InviteFriendData? data;
}

@JsonSerializable()
class InviteFriendData {

  InviteFriendData({
    this.userId,
    this.invitedPhone,
    this.invitedEmail,
    this.invitationCode,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  factory InviteFriendData.fromJson(Map<String, dynamic> json) =>
      _$InviteFriendDataFromJson(json);
  @JsonKey(name: 'user_id')
  final int? userId;
  @JsonKey(name: 'invited_phone')
  final String? invitedPhone;
  @JsonKey(name: 'invited_email')
  final String? invitedEmail;
  @JsonKey(name: 'invitation_code')
  final String? invitationCode;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  final int? id;
}
