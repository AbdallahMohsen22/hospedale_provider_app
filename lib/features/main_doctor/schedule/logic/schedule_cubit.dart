import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/add_slots_request_body.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/repo/schedule_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/logic/schedule_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ScheduleCubit extends Cubit<ScheduleState> {

  ScheduleCubit(this._scheduleRepo) : super(const ScheduleState.initial());
  final ScheduleRepo _scheduleRepo;

  Future<void> getDoctorSchedule() async {
    emit(const ScheduleState.getScheduleLoading());
    try {
      final response = await _scheduleRepo.getDoctorSchedule();
      if (response.status ?? false) {
        emit(ScheduleState.getScheduleSuccess(response.data ?? []));
      } else {
        emit(ScheduleState.getScheduleError(
            message: response.message ?? "Failed to fetch schedule"));
      }
    } catch (e) {
      emit(ScheduleState.getScheduleError(message: e.toString()));
    }
  }

  Future<void> addDoctorSlots(AddSlotsRequestBody body) async {
    emit(const ScheduleState.addSlotsLoading());
    try {
      final response = await _scheduleRepo.addDoctorSlots(body);
      if (response.status ?? false) {
        emit(ScheduleState.addSlotsSuccess(response));
        getDoctorSchedule(); // Refresh schedule after adding
      } else {
        emit(ScheduleState.addSlotsError(
            message: response.message ?? "Failed to add slots"));
      }
    } catch (e) {
      emit(ScheduleState.addSlotsError(message: e.toString()));
    }
  }

  Future<void> deleteDoctorSlot(int id) async {
    emit(const ScheduleState.deleteSlotLoading());
    try {
      final response = await _scheduleRepo.deleteDoctorSlot(id);
      if (response.status ?? false) {
        emit(ScheduleState.deleteSlotSuccess(
            response.message ?? "Slot deleted successfully"));
        getDoctorSchedule(); // Refresh schedule after deleting
      } else {
        emit(ScheduleState.deleteSlotError(
            message: response.message ?? "Failed to delete slot"));
      }
    } catch (e) {
      emit(ScheduleState.deleteSlotError(message: e.toString()));
    }
  }
}
