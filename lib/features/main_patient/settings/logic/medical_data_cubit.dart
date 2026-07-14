import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/medical_data_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class MedicalDataCubit extends Cubit<MedicalDataState> {

  MedicalDataCubit(this._settingsRepo) : super(const MedicalDataState.initial());
  final SettingsRepo _settingsRepo;

  Future<void> getMedicalData() async {
    emit(const MedicalDataState.loading());
    try {
      final response = await _settingsRepo.getMedicalData();
      if (response.status ?? false) {
        emit(MedicalDataState.success(response));
      } else {
        emit(MedicalDataState.error(message: response.message ?? "Failed to fetch medical data"));
      }
    } catch (e) {
      emit(MedicalDataState.error(message: e.toString()));
    }
  }

  Future<String?> addMedicalData({
    required double tempC,
    required int bpSystolic,
    required int bpDiastolic,
    required int heartRate,
    required int spo2,
    required double weightKg,
    required int height,
    required int glucoseMgdl,
    required String clinicalNotes,
  }) async {
    try {
      final response = await _settingsRepo.addMedicalData(
        tempC: tempC,
        bpSystolic: bpSystolic,
        bpDiastolic: bpDiastolic,
        heartRate: heartRate,
        spo2: spo2,
        weightKg: weightKg,
        height: height,
        glucoseMgdl: glucoseMgdl,
        clinicalNotes: clinicalNotes,
      );
      if (response.status ?? false) {
        await getMedicalData();
        return null;
      }
      return response.message ?? "Failed to add medical data";
    } on DioException catch (e) {
      final message = extractErrorMessage(e.response?.data);
      return message;
    } catch (e) {
      return e.toString();
    }
  }
}
