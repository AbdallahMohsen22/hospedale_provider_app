import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/doctor_home_response_model.dart';

part 'doctor_home_state.freezed.dart';

@freezed
class DoctorHomeState with _$DoctorHomeState {
  const factory DoctorHomeState.initial() = _Initial;
  const factory DoctorHomeState.loading() = _Loading;
  const factory DoctorHomeState.success({
    DoctorStatusData? statusData,
    DoctorStatisticsData? statisticsData,
  }) = _Success;
  const factory DoctorHomeState.error({required String message}) = _Error;
}
