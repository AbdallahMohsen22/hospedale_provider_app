import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/booking_model.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/checkout_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/family_member_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class BookingsRepo {

  BookingsRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<BookingResponse> getBookings(String type) async {
    return _apiClient.getBookings(type);
  }

  Future<BookingResponse> getBookingHistory() async {
    return _apiClient.getBookingHistory();
  }

  Future<BookingDetailsResponse> getBookingDetails(int id) async {
    return _apiClient.getBookingDetails(id);
  }

  Future<CancelBookingResponseModel> cancelBooking(int id) async {
    return _apiClient.cancelBooking(id);
  }

  Future<BaseResponseModel> reviewBooking(int id, Map<String, dynamic> body) async {
    return _apiClient.reviewBooking(id, body);
  }

  Future<CheckoutResponseModel> checkoutPayment({
    required int visitId,
    required String method,
    required String amount,
  }) async {
    return _apiClient.checkoutPayment(visitId, method, amount);
  }
}
