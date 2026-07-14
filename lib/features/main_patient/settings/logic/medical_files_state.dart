import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/medical_files_response_model.dart';

part 'medical_files_state.freezed.dart';

@freezed
class MedicalFilesState with _$MedicalFilesState {
  const factory MedicalFilesState.initial() = _Initial;
  const factory MedicalFilesState.loading() = Loading;
  const factory MedicalFilesState.success(List<MedicalFileData> files) = Success;
  const factory MedicalFilesState.uploadSuccess(MedicalFileData file) = UploadSuccess;
  const factory MedicalFilesState.error({required String message}) = Error;
}
