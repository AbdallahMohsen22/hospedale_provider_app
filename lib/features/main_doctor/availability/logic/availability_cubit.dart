import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/availability/data/repo/availability_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/availability/logic/availability_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AvailabilityCubit extends Cubit<AvailabilityState> {
  AvailabilityCubit(this._repo) : super(const AvailabilityState());

  final AvailabilityRepo _repo;

  Future<void> getAvailability() async {
    emit(state.copyWith(isLoading: true));
    final data = await _repo.getAvailability();
    emit(state.copyWith(isLoading: false, data: data));
  }

  void toggleOnCall(bool value) {
    final data = state.data;
    if (data == null) return;
    data.onCall = value;
    emit(state.copyWith(data: data));
  }

  void toggleDay(int index, bool value) {
    final data = state.data;
    if (data == null) return;
    data.days[index].enabled = value;
    emit(state.copyWith(data: data));
  }

  void toggleCoverage(bool value) {
    final data = state.data;
    if (data == null) return;
    data.coverageEnabled = value;
    emit(state.copyWith(data: data));
  }

  Future<void> saveAvailability() async {
    final data = state.data;
    if (data == null) return;
    emit(state.copyWith(isSaving: true));
    try {
      await _repo.updateAvailability(data);
      AppHelper.showToast('Availability updated successfully.');
    } catch (e) {
      AppHelper.showToast(_errorMessage(e), isError: true);
    } finally {
      emit(state.copyWith(isSaving: false));
    }
  }

  String _errorMessage(Object error) {
    try {
      return ErrorHandler.handle(error).failure.message;
    } catch (_) {
      return error.toString();
    }
  }
}
