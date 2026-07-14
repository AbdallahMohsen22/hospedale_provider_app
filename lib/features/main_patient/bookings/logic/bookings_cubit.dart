import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/repo/bookings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/logic/bookings_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class BookingsCubit extends Cubit<BookingsState> {

  BookingsCubit(this._bookingsRepo) : super(const BookingsState.initial());
  final BookingsRepo _bookingsRepo;

  Future<void> getBookings(String type) async {
    emit(const BookingsState.getBookingsLoading());
    try {
      final response = await _bookingsRepo.getBookings(type);
      if (response.status ?? false) {
        emit(BookingsState.getBookingsSuccess(response.data ?? []));
      } else {
        emit(BookingsState.getBookingsError(response.message ?? "Error fetching bookings"));
      }
    } catch (e) {
      emit(BookingsState.getBookingsError(e.toString()));
    }
  }

  Future<void> getBookingHistory() async {
    emit(const BookingsState.getBookingHistoryLoading());
    try {
      final response = await _bookingsRepo.getBookingHistory();
      if (response.status ?? false) {
        emit(BookingsState.getBookingHistorySuccess(response.data ?? []));
      } else {
        emit(BookingsState.getBookingHistoryError(
            response.message ?? "Error fetching booking history"));
      }
    } catch (e) {
      emit(BookingsState.getBookingHistoryError(e.toString()));
    }
  }

  Future<void> getBookingDetails(int id) async {
    emit(const BookingsState.getBookingDetailsLoading());
    try {
      final response = await _bookingsRepo.getBookingDetails(id);
      if ((response.status ?? false) && response.data != null) {
        emit(BookingsState.getBookingDetailsSuccess(response.data!));
      } else {
        emit(BookingsState.getBookingDetailsError(response.message ?? "Error fetching booking details"));
      }
    } catch (e) {
      emit(BookingsState.getBookingDetailsError(e.toString()));
    }
  }

  Future<void> cancelBooking(int id) async {
    emit(const BookingsState.cancelBookingLoading());
    try {
      final response = await _bookingsRepo.cancelBooking(id);
      if (response.status ?? false) {
        emit(BookingsState.cancelBookingSuccess(
            response.message ?? "Booking cancelled successfully"));
      } else {
        emit(BookingsState.cancelBookingError(
            response.message ?? "Error cancelling booking"));
      }
    } catch (e) {
      emit(BookingsState.cancelBookingError(e.toString()));
    }
  }

  Future<void> checkoutPayment({
    required int visitId,
    required String method,
    required String amount,
  }) async {
    emit(const BookingsState.checkoutPaymentLoading());
    try {
      final response = await _bookingsRepo.checkoutPayment(
        visitId: visitId,
        method: method,
        amount: amount,
      );
      if (response.status ?? false) {
        emit(BookingsState.checkoutPaymentSuccess(response));
        final paymentUrl = response.data?.paymentUrl;
        final isCardPayment =
            response.data?.payment?.method?.toLowerCase() == 'card';
        // Card checkout opens an in-app browser; refresh after it closes.
        if (!(isCardPayment && (paymentUrl?.isNotEmpty ?? false))) {
          getBookingDetails(visitId);
        }
      } else {
        emit(BookingsState.checkoutPaymentError(
            response.message ?? "Error processing payment"));
      }
    } catch (e) {
      emit(BookingsState.checkoutPaymentError(e.toString()));
    }
  }

  Future<void> reviewBooking({
    required int id,
    required int rating,
    required String comment,
    required int wouldRecommend,
  }) async {
    emit(const BookingsState.reviewBookingLoading());
    try {
      final response = await _bookingsRepo.reviewBooking(id, {
        "rating": rating,
        "comment": comment,
        "would_recommend": wouldRecommend,
      });
      if (response.status ?? false) {
        emit(BookingsState.reviewBookingSuccess(
            response.message ?? "Review submitted successfully"));
        // Refresh booking details after review submission
        getBookingDetails(id);
      } else {
        emit(BookingsState.reviewBookingError(
            response.message ?? "Failed to submit review"));
      }
    } catch (e) {
      emit(BookingsState.reviewBookingError(e.toString()));
    }
  }
}
