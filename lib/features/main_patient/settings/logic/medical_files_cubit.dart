import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/medical_files_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class MedicalFilesCubit extends Cubit<MedicalFilesState> {
  MedicalFilesCubit(this._settingsRepo) : super(const MedicalFilesState.initial());
  final SettingsRepo _settingsRepo;

  Future<void> getMedicalFiles() async {
    emit(const MedicalFilesState.loading());
    try {
      final response = await _settingsRepo.getMedicalFiles();
      if (response.status ?? false) {
        emit(MedicalFilesState.success(response.data ?? []));
      } else {
        emit(MedicalFilesState.error(message: response.message ?? "Failed to fetch medical files"));
      }
    } catch (e) {
      emit(MedicalFilesState.error(message: e.toString()));
    }
  }

  Future<void> uploadMedicalFile({
    required File file,
    required String title,
    required String category,
    required String description,
  }) async {
    emit(const MedicalFilesState.loading());
    try {
      final response = await _settingsRepo.addMedicalFile(
        file: file,
        title: title,
        category: category,
        description: description,
      );
      if (response.status ?? false) {
        emit(MedicalFilesState.uploadSuccess(response.data!));
      } else {
        emit(MedicalFilesState.error(message: response.message ?? "Failed to upload medical file"));
      }
    } catch (e) {
      emit(MedicalFilesState.error(message: e.toString()));
    }
  }
}
