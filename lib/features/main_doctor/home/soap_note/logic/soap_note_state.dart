import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/data/models/soap_note_model.dart';

class SoapNoteState {
  const SoapNoteState({this.isLoading = false, this.draft});

  final bool isLoading;
  final SoapNoteDraft? draft;

  SoapNoteState copyWith({bool? isLoading, SoapNoteDraft? draft}) {
    return SoapNoteState(
      isLoading: isLoading ?? this.isLoading,
      draft: draft ?? this.draft,
    );
  }
}
