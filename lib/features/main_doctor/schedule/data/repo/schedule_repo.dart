import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/add_slots_request_body.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/schedule_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ScheduleRepo {
  ScheduleRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<ScheduleResponseModel> getDoctorSchedule() async {
    return _apiClient.getDoctorSchedule();
  }

  Future<AddSlotsResponseModel> addDoctorSlots(AddSlotsRequestBody body) async {
    return _apiClient.addDoctorSlots(body);
  }

  Future<BaseResponseModel> deleteDoctorSlot(int id) async {
    return _apiClient.deleteDoctorSlot(id);
  }

  Future<Map<String, dynamic>> getDaySummary() async {
    final result = await _apiClient.getDaySummary();
    return result as Map<String, dynamic>;
  }
}
