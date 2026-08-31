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

NurseProfileData _$NurseProfileDataFromJson(Map<String, dynamic> json) =>
    NurseProfileData(
      id: (json['id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      avatar: json['avatar'] as String?,
      specialty: json['specialty'] as String?,
      emergencyContactName: json['emergency_contact_name'] as String?,
      emergencyContactPhone: json['emergency_contact_phone'] as String?,
      yearsOfExperience: (json['years_of_experience'] as num?)?.toInt(),
      totalVisits: (json['total_visits'] as num?)?.toInt(),
      reviewsAvg: json['reviews_avg'],
      availabilityStatus: json['availability_status'] as String?,
    );

Map<String, dynamic> _$NurseProfileDataToJson(NurseProfileData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'avatar': instance.avatar,
      'specialty': instance.specialty,
      'emergency_contact_name': instance.emergencyContactName,
      'emergency_contact_phone': instance.emergencyContactPhone,
      'years_of_experience': instance.yearsOfExperience,
      'total_visits': instance.totalVisits,
      'reviews_avg': instance.reviewsAvg,
      'availability_status': instance.availabilityStatus,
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
