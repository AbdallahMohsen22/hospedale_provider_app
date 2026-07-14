import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/quick_booking_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/specialization_model.dart';

part 'patient_home_state.freezed.dart';

@freezed
class PatientHomeState with _$PatientHomeState {
  const factory PatientHomeState.initial() = _Initial;

  const factory PatientHomeState.getSpecializationsLoading() = _GetSpecializationsLoading;
  const factory PatientHomeState.getSpecializationsSuccess(List<SpecializationModel> specializations) = _GetSpecializationsSuccess;
  const factory PatientHomeState.getSpecializationsError(String message) = _GetSpecializationsError;

  const factory PatientHomeState.getServicesLoading() = _GetServicesLoading;
  const factory PatientHomeState.getServicesSuccess(List<ServiceModel> services) = _GetServicesSuccess;
  const factory PatientHomeState.getServicesError(String message) = _GetServicesError;

  const factory PatientHomeState.getServiceDetailsLoading() = _GetServiceDetailsLoading;
  const factory PatientHomeState.getServiceDetailsSuccess(ServiceModel service) = _GetServiceDetailsSuccess;
  const factory PatientHomeState.getServiceDetailsError(String message) = _GetServiceDetailsError;

  const factory PatientHomeState.quickBookingLoading() = _QuickBookingLoading;
  const factory PatientHomeState.quickBookingSuccess(QuickBookingResponseModel response) = _QuickBookingSuccess;
  const factory PatientHomeState.quickBookingError(String message) = _QuickBookingError;

  const factory PatientHomeState.bookingLoading() = _BookingLoading;
  const factory PatientHomeState.bookingSuccess(QuickBookingResponseModel response) = _BookingSuccess;
  const factory PatientHomeState.bookingError(String message) = _BookingError;
}
