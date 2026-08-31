// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nurse_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NurseProfileResponseModel _$NurseProfileResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseProfileResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseProfileData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseProfileResponseModelToJson(
  NurseProfileResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseProfileData _$NurseProfileDataFromJson(
  Map<String, dynamic> json,
) => NurseProfileData(
  id: (json['id'] as num?)?.toInt(),
  staffId: (json['staff_id'] as num?)?.toInt(),
  nurseId: json['nurse_id'] as String?,
  name: json['name'] as String?,
  title: json['title'] as String?,
  role: json['role'] as String?,
  status: json['status'] as String?,
  statusLabel: json['status_label'] as String?,
  avatar: json['avatar'] as String?,
  district: json['district'] as String?,
  location: json['location'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  ratings: json['ratings'] == null
      ? null
      : NurseProfileRatings.fromJson(json['ratings'] as Map<String, dynamic>),
  completedVisitsTotal: (json['completed_visits_total'] as num?)?.toInt(),
  completedVisitsFormatted: json['completed_visits_formatted'] as String?,
  professionalInfo: json['professional_info'] == null
      ? null
      : NurseProfessionalInfo.fromJson(
          json['professional_info'] as Map<String, dynamic>,
        ),
  credentials: (json['credentials'] as List<dynamic>?)
      ?.map((e) => NurseCredential.fromJson(e as Map<String, dynamic>))
      .toList(),
  availability: json['availability'] == null
      ? null
      : NurseProfileAvailabilityInfo.fromJson(
          json['availability'] as Map<String, dynamic>,
        ),
  earnings: json['earnings'] == null
      ? null
      : NurseProfileEarnings.fromJson(json['earnings'] as Map<String, dynamic>),
  activeShift: json['active_shift'] == null
      ? null
      : NurseProfileActiveShift.fromJson(
          json['active_shift'] as Map<String, dynamic>,
        ),
  emergencyContact: json['emergency_contact'] == null
      ? null
      : NurseEmergencyContact.fromJson(
          json['emergency_contact'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$NurseProfileDataToJson(NurseProfileData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'staff_id': instance.staffId,
      'nurse_id': instance.nurseId,
      'name': instance.name,
      'title': instance.title,
      'role': instance.role,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'avatar': instance.avatar,
      'district': instance.district,
      'location': instance.location,
      'email': instance.email,
      'phone': instance.phone,
      'ratings': instance.ratings,
      'completed_visits_total': instance.completedVisitsTotal,
      'completed_visits_formatted': instance.completedVisitsFormatted,
      'professional_info': instance.professionalInfo,
      'credentials': instance.credentials,
      'availability': instance.availability,
      'earnings': instance.earnings,
      'active_shift': instance.activeShift,
      'emergency_contact': instance.emergencyContact,
    };

NurseProfileRatings _$NurseProfileRatingsFromJson(Map<String, dynamic> json) =>
    NurseProfileRatings(
      patientRating: (json['patient_rating'] as num?)?.toDouble(),
      ratingFormatted: json['rating_formatted'] as String?,
      ratingMax: (json['rating_max'] as num?)?.toInt(),
      onTimeRate: (json['on_time_rate'] as num?)?.toInt(),
      onTimeFormatted: json['on_time_formatted'] as String?,
    );

Map<String, dynamic> _$NurseProfileRatingsToJson(
  NurseProfileRatings instance,
) => <String, dynamic>{
  'patient_rating': instance.patientRating,
  'rating_formatted': instance.ratingFormatted,
  'rating_max': instance.ratingMax,
  'on_time_rate': instance.onTimeRate,
  'on_time_formatted': instance.onTimeFormatted,
};

NurseProfessionalInfo _$NurseProfessionalInfoFromJson(
  Map<String, dynamic> json,
) => NurseProfessionalInfo(
  specialties: (json['specialties'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  specialty: json['specialty'] as String?,
  experience: json['experience'] as String?,
  yearsOfExperience: (json['years_of_experience'] as num?)?.toInt(),
  keySkills: (json['key_skills'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$NurseProfessionalInfoToJson(
  NurseProfessionalInfo instance,
) => <String, dynamic>{
  'specialties': instance.specialties,
  'specialty': instance.specialty,
  'experience': instance.experience,
  'years_of_experience': instance.yearsOfExperience,
  'key_skills': instance.keySkills,
};

NurseCredentialsResponseModel _$NurseCredentialsResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseCredentialsResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => NurseCredential.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NurseCredentialsResponseModelToJson(
  NurseCredentialsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseCredential _$NurseCredentialFromJson(Map<String, dynamic> json) =>
    NurseCredential(
      id: (json['id'] as num?)?.toInt(),
      type: json['type'] as String?,
      title: json['title'] as String?,
      licenseNumber: json['license_number'] as String?,
      issuer: json['issuer'] as String?,
      status: json['status'] as String?,
      statusBadge: json['status_badge'] as String?,
      expiresAt: json['expires_at'] as String?,
    );

Map<String, dynamic> _$NurseCredentialToJson(NurseCredential instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'license_number': instance.licenseNumber,
      'issuer': instance.issuer,
      'status': instance.status,
      'status_badge': instance.statusBadge,
      'expires_at': instance.expiresAt,
    };

NurseProfileAvailabilityInfo _$NurseProfileAvailabilityInfoFromJson(
  Map<String, dynamic> json,
) => NurseProfileAvailabilityInfo(
  standardHours: json['standard_hours'] as String?,
  scheduledBreak: json['scheduled_break'] as String?,
  workingDays: (json['working_days'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  emergencyStandby: json['emergency_standby'] as bool?,
  isAvailable: json['is_available'] as bool?,
);

Map<String, dynamic> _$NurseProfileAvailabilityInfoToJson(
  NurseProfileAvailabilityInfo instance,
) => <String, dynamic>{
  'standard_hours': instance.standardHours,
  'scheduled_break': instance.scheduledBreak,
  'working_days': instance.workingDays,
  'emergency_standby': instance.emergencyStandby,
  'is_available': instance.isAvailable,
};

NurseProfileEarnings _$NurseProfileEarningsFromJson(
  Map<String, dynamic> json,
) => NurseProfileEarnings(
  currentBalance: json['current_balance'] as String?,
  balanceRaw: json['balance_raw'],
  currency: json['currency'] as String?,
  pendingPayout: json['pending_payout'] as String?,
  totalEarnings: json['total_earnings'] as String?,
);

Map<String, dynamic> _$NurseProfileEarningsToJson(
  NurseProfileEarnings instance,
) => <String, dynamic>{
  'current_balance': instance.currentBalance,
  'balance_raw': instance.balanceRaw,
  'currency': instance.currency,
  'pending_payout': instance.pendingPayout,
  'total_earnings': instance.totalEarnings,
};

NurseProfileActiveShift _$NurseProfileActiveShiftFromJson(
  Map<String, dynamic> json,
) => NurseProfileActiveShift(
  isClockedIn: json['is_clocked_in'] as bool?,
  clockedInAt: json['clocked_in_at'] as String?,
  shiftDurationMinutes: (json['shift_duration_minutes'] as num?)?.toInt(),
);

Map<String, dynamic> _$NurseProfileActiveShiftToJson(
  NurseProfileActiveShift instance,
) => <String, dynamic>{
  'is_clocked_in': instance.isClockedIn,
  'clocked_in_at': instance.clockedInAt,
  'shift_duration_minutes': instance.shiftDurationMinutes,
};

NurseEmergencyContact _$NurseEmergencyContactFromJson(
  Map<String, dynamic> json,
) => NurseEmergencyContact(
  name: json['name'] as String?,
  phone: json['phone'] as String?,
  relationship: json['relationship'] as String?,
);

Map<String, dynamic> _$NurseEmergencyContactToJson(
  NurseEmergencyContact instance,
) => <String, dynamic>{
  'name': instance.name,
  'phone': instance.phone,
  'relationship': instance.relationship,
};

NurseShiftStatusResponseModel _$NurseShiftStatusResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseShiftStatusResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseShiftStatusData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseShiftStatusResponseModelToJson(
  NurseShiftStatusResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseShiftStatusData _$NurseShiftStatusDataFromJson(
  Map<String, dynamic> json,
) => NurseShiftStatusData(
  isClockedIn: json['is_clocked_in'] as bool?,
  clockInAt: json['clock_in_at'] as String?,
  clockOutAt: json['clock_out_at'] as String?,
  shiftNotes: json['shift_notes'] as String?,
);

Map<String, dynamic> _$NurseShiftStatusDataToJson(
  NurseShiftStatusData instance,
) => <String, dynamic>{
  'is_clocked_in': instance.isClockedIn,
  'clock_in_at': instance.clockInAt,
  'clock_out_at': instance.clockOutAt,
  'shift_notes': instance.shiftNotes,
};

NurseAvailabilityResponseModel _$NurseAvailabilityResponseModelFromJson(
  Map<String, dynamic> json,
) => NurseAvailabilityResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : NurseAvailabilityData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NurseAvailabilityResponseModelToJson(
  NurseAvailabilityResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

NurseAvailabilityData _$NurseAvailabilityDataFromJson(
  Map<String, dynamic> json,
) => NurseAvailabilityData(
  isAvailable: json['is_available'] as bool?,
  onCallStatus: json['on_call_status'] as bool?,
);

Map<String, dynamic> _$NurseAvailabilityDataToJson(
  NurseAvailabilityData instance,
) => <String, dynamic>{
  'is_available': instance.isAvailable,
  'on_call_status': instance.onCallStatus,
};
