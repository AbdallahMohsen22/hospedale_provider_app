import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/booking_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'vitals_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PatientVitalsResponseModel {
  PatientVitalsResponseModel({
    this.status,
    this.message,
    this.data,
    this.pagination,
  });

  factory PatientVitalsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PatientVitalsResponseModelFromJson(json);

  final bool? status;
  final String? message;
  final List<VitalSignModel>? data;
  final PaginationModel? pagination;

  Map<String, dynamic> toJson() => _$PatientVitalsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SingleVitalResponseModel {
  SingleVitalResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory SingleVitalResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SingleVitalResponseModelFromJson(json);

  final bool? status;
  final String? message;
  final VitalSignModel? data;

  Map<String, dynamic> toJson() => _$SingleVitalResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class VitalSignModel {
  VitalSignModel({
    this.id,
    this.temperature,
    this.bloodPressure,
    this.heartRate,
    this.respiratoryRate,
    this.spo2,
    this.weight,
    this.bloodGlucose,
    this.painScore,
    this.painLabel,
    this.notes,
    this.recordedAt,
    this.createdAt,
  });

  factory VitalSignModel.fromJson(Map<String, dynamic> json) =>
      _$VitalSignModelFromJson(json);

  final int? id;
  final double? temperature;
  @JsonKey(name: 'blood_pressure')
  final String? bloodPressure;
  @JsonKey(name: 'heart_rate')
  final dynamic heartRate;
  @JsonKey(name: 'respiratory_rate')
  final dynamic respiratoryRate;
  final dynamic spo2;
  final dynamic weight;
  @JsonKey(name: 'blood_glucose')
  final dynamic bloodGlucose;
  @JsonKey(name: 'pain_score')
  final dynamic painScore;
  @JsonKey(name: 'pain_label')
  final String? painLabel;
  final String? notes;
  @JsonKey(name: 'recorded_at')
  final String? recordedAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;

  Map<String, dynamic> toJson() => _$VitalSignModelToJson(this);
}
