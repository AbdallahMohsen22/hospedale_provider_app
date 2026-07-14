import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/quick_booking_request_body.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/quick_booking_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/specialization_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class PatientHomeRepo {

  PatientHomeRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<SpecializationResponse> getSpecializations() async {
    return _apiClient.getSpecializations();
  }

  Future<ServiceResponse> getServices({int? categoryId}) async {
    return _apiClient.getServices(categoryId: categoryId);
  }

  Future<OneServiceDetailsResponse> getServiceDetails(int serviceId) async {
    return _apiClient.getServiceDetails(serviceId);
  }

  Future<QuickBookingResponseModel> quickBooking(QuickBookingRequestBody body) async {
    return _apiClient.quickBooking(body);
  }

  Future<QuickBookingResponseModel> bookWithDoctor(QuickBookingRequestBody body) async {
    return _apiClient.bookWithDoctor(body);
  }

  Future<QuickBookingResponseModel> bookNurseVisit(QuickBookingRequestBody body) async {
    return _apiClient.bookNurseVisit(body);
  }

  Future<QuickBookingResponseModel> bookImagingVisit(QuickBookingRequestBody body) async {
    return _apiClient.bookImagingVisit(body);
  }

  Future<QuickBookingResponseModel> bookOrthopedistVisit(QuickBookingRequestBody body) async {
    return _apiClient.bookOrthopedistVisit(body);
  }

  Future<QuickBookingResponseModel> bookHomeCare(QuickBookingRequestBody body) async {
    return _apiClient.bookHomeCare(body);
  }
}
