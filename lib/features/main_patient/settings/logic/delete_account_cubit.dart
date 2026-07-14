import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/delete_account_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class DeleteAccountCubit extends Cubit<DeleteAccountState> {
  DeleteAccountCubit(this._settingsRepo)
      : super(const DeleteAccountState.initial());

  final SettingsRepo _settingsRepo;

  Future<void> deleteAccount() async {
    emit(const DeleteAccountState.loading());
    try {
      final response = await _settingsRepo.deleteAccount();
      if (response.status ?? false) {
        emit(const DeleteAccountState.success());
      } else {
        emit(
          DeleteAccountState.error(
            message: response.message ?? 'Failed to delete account',
          ),
        );
      }
    } catch (e) {
      emit(DeleteAccountState.error(message: e.toString()));
    }
  }
}
