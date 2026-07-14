import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/add_slots_request_body.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/schedule_response_model.dart';

part 'schedule_state.freezed.dart';

@freezed
class ScheduleState with _$ScheduleState {
  const factory ScheduleState.initial() = _Initial;
  
  // Get Schedule states
  const factory ScheduleState.getScheduleLoading() = _GetScheduleLoading;
  const factory ScheduleState.getScheduleSuccess(List<ScheduleData> schedule) = _GetScheduleSuccess;
  const factory ScheduleState.getScheduleError({required String message}) = _GetScheduleError;

  // Add Slots states
  const factory ScheduleState.addSlotsLoading() = _AddSlotsLoading;
  const factory ScheduleState.addSlotsSuccess(AddSlotsResponseModel response) = _AddSlotsSuccess;
  const factory ScheduleState.addSlotsError({required String message}) = _AddSlotsError;

  // Delete Slot states
  const factory ScheduleState.deleteSlotLoading() = _DeleteSlotLoading;
  const factory ScheduleState.deleteSlotSuccess(String message) = _DeleteSlotSuccess;
  const factory ScheduleState.deleteSlotError({required String message}) = _DeleteSlotError;
}
