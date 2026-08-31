import 'package:json_annotation/json_annotation.dart';

part 'nurse_profile_model.g.dart';

@JsonSerializable()
class NurseProfileResponseModel {
  NurseProfileResponseModel({this.status, this.message, this.data});

  factory NurseProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NurseProfileResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseProfileData? data;
}

/// Field names are best-effort against the Postman collection's PUT body
/// (phone/specialty/emergency_contact_name/emergency_contact_phone) - the
/// collection has no sample GET response, so the rating/experience/visit
/// fields are kept nullable and simply render as honest placeholders if the
/// backend doesn't return them.
@JsonSerializable()
class NurseProfileData {
  NurseProfileData({
    this.id,
    this.userId,
    this.name,
    this.email,
    this.phone,
    this.avatar,
    this.specialty,
    this.emergencyContactName,
    this.emergencyContactPhone,
    this.yearsOfExperience,
    this.totalVisits,
    this.reviewsAvg,
    this.availabilityStatus,
  });

  factory NurseProfileData.fromJson(Map<String, dynamic> json) =>
      _$NurseProfileDataFromJson(json);
  final int? id;
  @JsonKey(name: 'user_id')
  final int? userId;
  final String? name;
  final String? email;
  final String? phone;
  final String? avatar;
  final String? specialty;
  @JsonKey(name: 'emergency_contact_name')
  final String? emergencyContactName;
  @JsonKey(name: 'emergency_contact_phone')
  final String? emergencyContactPhone;
  @JsonKey(name: 'years_of_experience')
  final int? yearsOfExperience;
  @JsonKey(name: 'total_visits')
  final int? totalVisits;
  @JsonKey(name: 'reviews_avg')
  final dynamic reviewsAvg;
  @JsonKey(name: 'availability_status')
  final String? availabilityStatus;
}

@JsonSerializable()
class NurseShiftStatusResponseModel {
  NurseShiftStatusResponseModel({this.status, this.message, this.data});

  factory NurseShiftStatusResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NurseShiftStatusResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseShiftStatusData? data;
}

@JsonSerializable()
class NurseShiftStatusData {
  NurseShiftStatusData({
    this.isClockedIn,
    this.clockInAt,
    this.clockOutAt,
    this.shiftNotes,
  });

  factory NurseShiftStatusData.fromJson(Map<String, dynamic> json) =>
      _$NurseShiftStatusDataFromJson(json);
  @JsonKey(name: 'is_clocked_in')
  final bool? isClockedIn;
  @JsonKey(name: 'clock_in_at')
  final String? clockInAt;
  @JsonKey(name: 'clock_out_at')
  final String? clockOutAt;
  @JsonKey(name: 'shift_notes')
  final String? shiftNotes;
}

@JsonSerializable()
class NurseAvailabilityResponseModel {
  NurseAvailabilityResponseModel({this.status, this.message, this.data});

  factory NurseAvailabilityResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$NurseAvailabilityResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final NurseAvailabilityData? data;
}

@JsonSerializable()
class NurseAvailabilityData {
  NurseAvailabilityData({this.isAvailable, this.onCallStatus});

  factory NurseAvailabilityData.fromJson(Map<String, dynamic> json) =>
      _$NurseAvailabilityDataFromJson(json);
  @JsonKey(name: 'is_available')
  final bool? isAvailable;
  @JsonKey(name: 'on_call_status')
  final bool? onCallStatus;
}
