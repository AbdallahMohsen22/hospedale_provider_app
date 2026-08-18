import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/data/repo/medication_admin_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/logic/medication_admin_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class MedicationAdminCubit extends Cubit<MedicationAdminState> {
  MedicationAdminCubit(this._repo) : super(const MedicationAdminState());

  final MedicationAdminRepo _repo;

  Future<void> getContext(int visitId) async {
    emit(state.copyWith(isLoading: true));
    final ctx = await _repo.getContext(visitId);
    emit(state.copyWith(isLoading: false, context: ctx));
  }

  Future<void> confirmAdministration({
    required int visitId,
    required String medication,
    required String dose,
    required String route,
    required List<String> reactions,
    required String notes,
  }) async {
    emit(state.copyWith(isSubmitting: true));
    await _repo.confirmAdministration(
      visitId: visitId,
      medication: medication,
      dose: dose,
      route: route,
      reactions: reactions,
      notes: notes,
    );
    emit(state.copyWith(isSubmitting: false, submitted: true));
  }
}
