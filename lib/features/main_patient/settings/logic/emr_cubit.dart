import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/emr_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class EmrCubit extends Cubit<EmrState> {
  EmrCubit(this._settingsRepo) : super(const EmrState.initial());
  final SettingsRepo _settingsRepo;

  Future<void> getEmr() async {
    emit(const EmrState.loading());
    try {
      final response = await _settingsRepo.getEmr();
      if (response.status ?? false) {
        emit(EmrState.success(response));
      } else {
        emit(EmrState.error(message: response.message ?? "Failed to fetch medical records"));
      }
    } catch (e) {
      emit(EmrState.error(message: e.toString()));
    }
  }
}
