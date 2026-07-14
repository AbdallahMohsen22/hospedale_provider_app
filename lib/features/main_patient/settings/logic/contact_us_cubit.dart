import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/contact_us_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ContactUsCubit extends Cubit<ContactUsState> {

  ContactUsCubit(this._settingsRepo) : super(const ContactUsState.initial());
  final SettingsRepo _settingsRepo;

  Future<void> getContactUs() async {
    emit(const ContactUsState.loading());
    try {
      final response = await _settingsRepo.getContactUs();
      if (response.status ?? false) {
        emit(ContactUsState.success(response));
      } else {
        emit(ContactUsState.error(message: response.message ?? "Failed to fetch contact info"));
      }
    } catch (e) {
      emit(ContactUsState.error(message: e.toString()));
    }
  }
}
