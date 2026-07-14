import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/quick_booking_request_body.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/repo/patient_home_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class PatientHomeCubit extends Cubit<PatientHomeState> {

  PatientHomeCubit(this._patientHomeRepo) : super(const PatientHomeState.initial());
  final PatientHomeRepo _patientHomeRepo;

  Future<void> getSpecializations() async {
    emit(const PatientHomeState.getSpecializationsLoading());
    try {
      final response = await _patientHomeRepo.getSpecializations();
      if (response.status ?? false) {
        emit(PatientHomeState.getSpecializationsSuccess(response.data ?? []));
      } else {
        emit(PatientHomeState.getSpecializationsError(
            response.message ?? 'Error fetching specializations'));
      }
    } catch (e) {
      emit(PatientHomeState.getSpecializationsError(e.toString()));
    }
  }

  Future<void> getServices({int? categoryId}) async {
    emit(const PatientHomeState.getServicesLoading());
    try {
      final response = await _patientHomeRepo.getServices(categoryId: categoryId);
      if (response.status ?? false) {
        emit(PatientHomeState.getServicesSuccess(response.data ?? []));
      } else {
        emit(PatientHomeState.getServicesError(
            response.message ?? 'Error fetching services'));
      }
    } catch (e) {
      emit(PatientHomeState.getServicesError(e.toString()));
    }
  }

  Future<void> getServiceDetails(int serviceId) async {
    emit(const PatientHomeState.getServiceDetailsLoading());
    try {
      final response = await _patientHomeRepo.getServiceDetails(serviceId);
      if (response.status ?? false) {
        if (response.data != null) {
          emit(PatientHomeState.getServiceDetailsSuccess(response.data!));
        } else {
          emit(const PatientHomeState.getServiceDetailsError('Service not found'));
        }
      } else {
        emit(PatientHomeState.getServiceDetailsError(
            response.message ?? 'Error fetching service details'));
      }
    } catch (e) {
      emit(PatientHomeState.getServiceDetailsError(e.toString()));
    }
  }

  Future<void> quickBooking(QuickBookingRequestBody body) async {
    emit(const PatientHomeState.quickBookingLoading());
    try {
      final response = await _patientHomeRepo.quickBooking(body);
      if (response.status ?? false) {
        emit(PatientHomeState.quickBookingSuccess(response));
      } else {
        emit(PatientHomeState.quickBookingError(
            response.message ?? 'Error creating quick booking'));
      }
    } catch (e) {
      emit(PatientHomeState.quickBookingError(e.toString()));
    }
  }

  Future<void> bookWithDoctor(QuickBookingRequestBody body) async {
    emit(const PatientHomeState.bookingLoading());
    try {
      final response = await _patientHomeRepo.bookWithDoctor(body);
      if (response.status ?? false) {
        emit(PatientHomeState.bookingSuccess(response));
      } else {
        emit(PatientHomeState.bookingError(
            response.message ?? 'Error creating booking'));
      }
    } catch (e) {
      emit(PatientHomeState.bookingError(e.toString()));
    }
  }

  Future<void> bookNurseVisit(QuickBookingRequestBody body) async {
    emit(const PatientHomeState.bookingLoading());
    try {
      final response = await _patientHomeRepo.bookNurseVisit(body);
      if (response.status ?? false) {
        emit(PatientHomeState.bookingSuccess(response));
      } else {
        emit(PatientHomeState.bookingError(
            response.message ?? 'Error creating booking'));
      }
    } catch (e) {
      emit(PatientHomeState.bookingError(e.toString()));
    }
  }

  Future<void> bookImagingVisit(QuickBookingRequestBody body) async {
    emit(const PatientHomeState.bookingLoading());
    try {
      final response = await _patientHomeRepo.bookImagingVisit(body);
      if (response.status ?? false) {
        emit(PatientHomeState.bookingSuccess(response));
      } else {
        emit(PatientHomeState.bookingError(
            response.message ?? 'Error creating booking'));
      }
    } catch (e) {
      emit(PatientHomeState.bookingError(e.toString()));
    }
  }

  Future<void> bookOrthopedistVisit(QuickBookingRequestBody body) async {
    emit(const PatientHomeState.bookingLoading());
    try {
      final response = await _patientHomeRepo.bookOrthopedistVisit(body);
      if (response.status ?? false) {
        emit(PatientHomeState.bookingSuccess(response));
      } else {
        emit(PatientHomeState.bookingError(
            response.message ?? 'Error creating booking'));
      }
    } catch (e) {
      emit(PatientHomeState.bookingError(e.toString()));
    }
  }

  Future<void> bookHomeCare(QuickBookingRequestBody body) async {
    emit(const PatientHomeState.bookingLoading());
    try {
      final response = await _patientHomeRepo.bookHomeCare(body);
      if (response.status ?? false) {
        emit(PatientHomeState.bookingSuccess(response));
      } else {
        emit(PatientHomeState.bookingError(
            response.message ?? 'Error creating booking'));
      }
    } catch (e) {
      emit(PatientHomeState.bookingError(e.toString()));
    }
  }
}
