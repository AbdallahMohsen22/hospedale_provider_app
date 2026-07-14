import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/booking_model.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/checkout_response_model.dart';

part 'bookings_state.freezed.dart';

@freezed
class BookingsState with _$BookingsState {
  const factory BookingsState.initial() = _Initial;

  const factory BookingsState.getBookingsLoading() = _GetBookingsLoading;
  const factory BookingsState.getBookingsSuccess(List<BookingModel> bookings) =
      _GetBookingsSuccess;
  const factory BookingsState.getBookingsError(String message) =
      _GetBookingsError;

  const factory BookingsState.getBookingHistoryLoading() =
      _GetBookingHistoryLoading;
  const factory BookingsState.getBookingHistorySuccess(
    List<BookingModel> bookings,
  ) = _GetBookingHistorySuccess;
  const factory BookingsState.getBookingHistoryError(String message) =
      _GetBookingHistoryError;

  const factory BookingsState.getBookingDetailsLoading() =
      _GetBookingDetailsLoading;
  const factory BookingsState.getBookingDetailsSuccess(BookingModel booking) =
      _GetBookingDetailsSuccess;
  const factory BookingsState.getBookingDetailsError(String message) =
      _GetBookingDetailsError;

  const factory BookingsState.cancelBookingLoading() = _CancelBookingLoading;
  const factory BookingsState.cancelBookingSuccess(String message) =
      _CancelBookingSuccess;
  const factory BookingsState.cancelBookingError(String message) =
      _CancelBookingError;

  const factory BookingsState.checkoutPaymentLoading() =
      _CheckoutPaymentLoading;
  const factory BookingsState.checkoutPaymentSuccess(
    CheckoutResponseModel response,
  ) = _CheckoutPaymentSuccess;
  const factory BookingsState.checkoutPaymentError(String message) =
      _CheckoutPaymentError;

  const factory BookingsState.reviewBookingLoading() = _ReviewBookingLoading;
  const factory BookingsState.reviewBookingSuccess(String message) =
      _ReviewBookingSuccess;
  const factory BookingsState.reviewBookingError(String message) =
      _ReviewBookingError;
}
