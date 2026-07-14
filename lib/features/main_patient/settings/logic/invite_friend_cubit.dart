import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/invite_friend_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class InviteFriendCubit extends Cubit<InviteFriendState> {

  InviteFriendCubit(this._settingsRepo) : super(const InviteFriendState.initial());
  final SettingsRepo _settingsRepo;

  Future<void> inviteFriend(String phone) async {
    emit(const InviteFriendState.loading());
    try {
      final response = await _settingsRepo.inviteFriend({'phone': phone});
      if (response.status ?? false) {
        emit(InviteFriendState.success(response));
      } else {
        emit(InviteFriendState.error(message: response.message ?? "Failed to send invitation"));
      }
    } catch (e) {
      emit(InviteFriendState.error(message: e.toString()));
    }
  }
}
