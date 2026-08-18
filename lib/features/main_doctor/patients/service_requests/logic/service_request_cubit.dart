import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/data/repo/service_requests_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/logic/service_request_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ServiceRequestCubit extends Cubit<ServiceRequestState> {
  ServiceRequestCubit(this._repo) : super(const ServiceRequestState());

  final ServiceRequestsRepo _repo;

  Future<void> submitLabRequest({
    required int visitId,
    required List<String> tests,
    required String priority,
    required String notes,
  }) async {
    emit(state.copyWith(isSubmitting: true));
    final result = await _repo.submitLabRequest(
      visitId: visitId,
      tests: tests,
      priority: priority,
      notes: notes,
    );
    emit(state.copyWith(isSubmitting: false, result: result));
  }

  Future<void> submitRadiologyRequest({
    required int visitId,
    required String scanType,
    required String region,
    required String priority,
    required String notes,
  }) async {
    emit(state.copyWith(isSubmitting: true));
    final result = await _repo.submitRadiologyRequest(
      visitId: visitId,
      scanType: scanType,
      region: region,
      priority: priority,
      notes: notes,
    );
    emit(state.copyWith(isSubmitting: false, result: result));
  }
}
