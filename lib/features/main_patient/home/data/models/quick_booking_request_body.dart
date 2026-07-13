import 'package:json_annotation/json_annotation.dart';

part 'quick_booking_request_body.g.dart';

@JsonSerializable()
class QuickBookingRequestBody {

  QuickBookingRequestBody({
    required this.serviceId,
    required this.scheduledAt,
    required this.arrivalMode,
    required this.priority,
    required this.address,
    this.notes,
    this.latitude,
    this.longitude,
  });

  @JsonKey(name: 'service_id')
  final int serviceId;
  @JsonKey(name: 'scheduled_at')
  final String scheduledAt;
  @JsonKey(name: 'arrival_mode')
  final String arrivalMode;
  final String priority;
  final List<String> address;
  final String? notes;
  final double? latitude;
  final double? longitude;

  Map<String, dynamic> toJson() => _$QuickBookingRequestBodyToJson(this);
}
