import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/data/repo/soap_note_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/logic/soap_note_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class SoapNoteCubit extends Cubit<SoapNoteState> {
  SoapNoteCubit(this._repo) : super(const SoapNoteState());

  final SoapNoteRepo _repo;

  Future<void> getDraft(int visitId) async {
    emit(state.copyWith(isLoading: true));
    final draft = await _repo.getDraft(visitId);
    emit(state.copyWith(isLoading: false, draft: draft));
  }
}
