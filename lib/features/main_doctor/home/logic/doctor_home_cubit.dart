import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/doctor_home_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/doctor_home_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/doctor_home_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class DoctorHomeCubit extends Cubit<DoctorHomeState> {

  DoctorHomeCubit(this._doctorHomeRepo) : super(const DoctorHomeState.initial());
  final DoctorHomeRepo _doctorHomeRepo;

  DoctorStatusData? _currentStatusData;
  DoctorStatisticsData? _currentStatisticsData;

  Future<void> getDoctorHomeData() async {
    emit(const DoctorHomeState.loading());
    try {
      final statusResponse = await _doctorHomeRepo.getDoctorStatus();
      _currentStatusData = statusResponse.data;

      final statsResponse = await _doctorHomeRepo.getDoctorStatistics();
      _currentStatisticsData = statsResponse.data;

      emit(DoctorHomeState.success(
        statusData: _currentStatusData,
        statisticsData: _currentStatisticsData,
      ));
    } catch (e) {
      emit(DoctorHomeState.error(message: e.toString()));
    }
  }

  Future<void> updateDoctorStatus(String status) async {
    final oldStatus = _currentStatusData?.availabilityStatus;

    // Optimistically update status
    _currentStatusData = DoctorStatusData(availabilityStatus: status);
    emit(DoctorHomeState.success(
      statusData: _currentStatusData,
      statisticsData: _currentStatisticsData,
    ));

    try {
      final response = await _doctorHomeRepo.updateDoctorStatus(status);
      if (response.status == true && response.data != null) {
        _currentStatusData = response.data;
        AppHelper.showToast(response.message ?? "Status updated successfully.");
      } else {
        // Fallback on unexpected server failure response
        _currentStatusData = DoctorStatusData(availabilityStatus: oldStatus);
        AppHelper.showToast(response.message ?? "Failed to update status", isError: true);
      }
      emit(DoctorHomeState.success(
        statusData: _currentStatusData,
        statisticsData: _currentStatisticsData,
      ));
    } catch (e) {
      // Revert status on failure
      _currentStatusData = DoctorStatusData(availabilityStatus: oldStatus);
      emit(DoctorHomeState.success(
        statusData: _currentStatusData,
        statisticsData: _currentStatisticsData,
      ));
      AppHelper.showToast(e.toString(), isError: true);
    }
  }
}
