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

/// Field names match the live GET /nurse/profile response exactly.
@JsonSerializable()
class NurseProfileData {
  NurseProfileData({
    this.id,
    this.staffId,
    this.nurseId,
    this.name,
    this.title,
    this.role,
    this.status,
    this.statusLabel,
    this.avatar,
    this.district,
    this.location,
    this.email,
    this.phone,
    this.ratings,
    this.completedVisitsTotal,
    this.completedVisitsFormatted,
    this.professionalInfo,
    this.credentials,
    this.availability,
    this.earnings,
    this.activeShift,
    this.emergencyContact,
  });

  factory NurseProfileData.fromJson(Map<String, dynamic> json) =>
      _$NurseProfileDataFromJson(json);
  final int? id;
  @JsonKey(name: 'staff_id')
  final int? staffId;
  @JsonKey(name: 'nurse_id')
  final String? nurseId;
  final String? name;
  final String? title;
  final String? role;
  final String? status;
  @JsonKey(name: 'status_label')
  final String? statusLabel;
  final String? avatar;
  final String? district;
  final String? location;
  final String? email;
  final String? phone;
  final NurseProfileRatings? ratings;
  @JsonKey(name: 'completed_visits_total')
  final int? completedVisitsTotal;
  @JsonKey(name: 'completed_visits_formatted')
  final String? completedVisitsFormatted;
  @JsonKey(name: 'professional_info')
  final NurseProfessionalInfo? professionalInfo;
  final List<NurseCredential>? credentials;
  final NurseProfileAvailabilityInfo? availability;
  final NurseProfileEarnings? earnings;
  @JsonKey(name: 'active_shift')
  final NurseProfileActiveShift? activeShift;
  @JsonKey(name: 'emergency_contact')
  final NurseEmergencyContact? emergencyContact;

  // Kept for the "specialty" chip below the name - falls back gracefully
  // when professional_info hasn't loaded yet.
  String? get specialty => professionalInfo?.specialty;
  int? get yearsOfExperience => professionalInfo?.yearsOfExperience;
}

@JsonSerializable()
class NurseProfileRatings {
  NurseProfileRatings({
    this.patientRating,
    this.ratingFormatted,
    this.ratingMax,
    this.onTimeRate,
    this.onTimeFormatted,
  });

  factory NurseProfileRatings.fromJson(Map<String, dynamic> json) =>
      _$NurseProfileRatingsFromJson(json);
  @JsonKey(name: 'patient_rating')
  final double? patientRating;
  @JsonKey(name: 'rating_formatted')
  final String? ratingFormatted;
  @JsonKey(name: 'rating_max')
  final int? ratingMax;
  @JsonKey(name: 'on_time_rate')
  final int? onTimeRate;
  @JsonKey(name: 'on_time_formatted')
  final String? onTimeFormatted;
}

@JsonSerializable()
class NurseProfessionalInfo {
  NurseProfessionalInfo({
    this.specialties,
    this.specialty,
    this.experience,
    this.yearsOfExperience,
    this.keySkills,
  });

  factory NurseProfessionalInfo.fromJson(Map<String, dynamic> json) =>
      _$NurseProfessionalInfoFromJson(json);
  final List<String>? specialties;
  final String? specialty;
  final String? experience;
  @JsonKey(name: 'years_of_experience')
  final int? yearsOfExperience;
  @JsonKey(name: 'key_skills')
  final List<String>? keySkills;
}

/// GET/POST /nurse/credentials - the nurse's own managed license/
/// certification records (distinct from the read-only `credentials` array
/// nested in the profile response, though they share the same shape).
@JsonSerializable()
class NurseCredentialsResponseModel {
  NurseCredentialsResponseModel({this.status, this.message, this.data});

  factory NurseCredentialsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NurseCredentialsResponseModelFromJson(json);
  final bool? status;
  final String? message;
  final List<NurseCredential>? data;
}

@JsonSerializable()
class NurseCredential {
  NurseCredential({
    this.id,
    this.type,
    this.title,
    this.licenseNumber,
    this.issuer,
    this.status,
    this.statusBadge,
    this.expiresAt,
  });

  factory NurseCredential.fromJson(Map<String, dynamic> json) =>
      _$NurseCredentialFromJson(json);
  final int? id;
  final String? type;
  final String? title;
  @JsonKey(name: 'license_number')
  final String? licenseNumber;
  final String? issuer;
  final String? status;
  @JsonKey(name: 'status_badge')
  final String? statusBadge;
  @JsonKey(name: 'expires_at')
  final String? expiresAt;
}

/// Read-only working-hours snapshot from the profile response - distinct
/// from [NurseAvailabilityData] (the GET/POST /nurse/availability toggle
/// endpoint), which only carries is_available/on_call_status.
@JsonSerializable()
class NurseProfileAvailabilityInfo {
  NurseProfileAvailabilityInfo({
    this.standardHours,
    this.scheduledBreak,
    this.workingDays,
    this.emergencyStandby,
    this.isAvailable,
  });

  factory NurseProfileAvailabilityInfo.fromJson(Map<String, dynamic> json) =>
      _$NurseProfileAvailabilityInfoFromJson(json);
  @JsonKey(name: 'standard_hours')
  final String? standardHours;
  @JsonKey(name: 'scheduled_break')
  final String? scheduledBreak;
  @JsonKey(name: 'working_days')
  final List<String>? workingDays;
  @JsonKey(name: 'emergency_standby')
  final bool? emergencyStandby;
  @JsonKey(name: 'is_available')
  final bool? isAvailable;
}

@JsonSerializable()
class NurseProfileEarnings {
  NurseProfileEarnings({
    this.currentBalance,
    this.balanceRaw,
    this.currency,
    this.pendingPayout,
    this.totalEarnings,
  });

  factory NurseProfileEarnings.fromJson(Map<String, dynamic> json) =>
      _$NurseProfileEarningsFromJson(json);
  @JsonKey(name: 'current_balance')
  final String? currentBalance;
  @JsonKey(name: 'balance_raw')
  final dynamic balanceRaw;
  final String? currency;
  @JsonKey(name: 'pending_payout')
  final String? pendingPayout;
  @JsonKey(name: 'total_earnings')
  final String? totalEarnings;
}

@JsonSerializable()
class NurseProfileActiveShift {
  NurseProfileActiveShift({
    this.isClockedIn,
    this.clockedInAt,
    this.shiftDurationMinutes,
  });

  factory NurseProfileActiveShift.fromJson(Map<String, dynamic> json) =>
      _$NurseProfileActiveShiftFromJson(json);
  @JsonKey(name: 'is_clocked_in')
  final bool? isClockedIn;
  @JsonKey(name: 'clocked_in_at')
  final String? clockedInAt;
  @JsonKey(name: 'shift_duration_minutes')
  final int? shiftDurationMinutes;
}

@JsonSerializable()
class NurseEmergencyContact {
  NurseEmergencyContact({this.name, this.phone, this.relationship});

  factory NurseEmergencyContact.fromJson(Map<String, dynamic> json) =>
      _$NurseEmergencyContactFromJson(json);
  final String? name;
  final String? phone;
  final String? relationship;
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
