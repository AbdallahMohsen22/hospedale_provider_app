import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/data/models/service_request_model.dart';

class ServiceRequestState {
  const ServiceRequestState({this.isSubmitting = false, this.result});

  final bool isSubmitting;
  final ServiceRequestResult? result;

  ServiceRequestState copyWith({bool? isSubmitting, ServiceRequestResult? result}) {
    return ServiceRequestState(
      isSubmitting: isSubmitting ?? this.isSubmitting,
      result: result ?? this.result,
    );
  }
}
