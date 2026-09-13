import 'package:json_annotation/json_annotation.dart';

part 'call_token_model.g.dart';

@JsonSerializable()
class CallTokenResponseModel {
  CallTokenResponseModel({this.status, this.message, this.data});

  factory CallTokenResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CallTokenResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final CallTokenModel? data;
}

/// GET /api/v1/bookings/{id}/call-token response payload. Field names mirror
/// the sibling patient app's already-working integration against this same
/// backend (admin.hospedale.com) - not yet independently confirmed against a
/// live response from this app, so every field stays nullable and display
/// code should handle any of them being absent.
@JsonSerializable()
class CallTokenModel {
  CallTokenModel({
    this.rtcToken,
    this.channelName,
    this.uid,
    this.mode,
    this.agoraAppId,
  });

  factory CallTokenModel.fromJson(Map<String, dynamic> json) =>
      _$CallTokenModelFromJson(json);
  @JsonKey(name: 'rtc_token')
  final String? rtcToken;
  @JsonKey(name: 'channel_name')
  final String? channelName;
  final int? uid;
  // 'video' or 'voice'.
  final String? mode;
  @JsonKey(name: 'agora_app_id')
  final String? agoraAppId;
}
