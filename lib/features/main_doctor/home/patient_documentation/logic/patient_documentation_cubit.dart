import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/data/repo/patient_documentation_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/logic/patient_documentation_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class PatientDocumentationCubit extends Cubit<PatientDocumentationState> {
  PatientDocumentationCubit(this._repo) : super(const PatientDocumentationState());

  final PatientDocumentationRepo _repo;

  Future<void> getContext(int visitId) async {
    emit(state.copyWith(isLoading: true));
    final ctx = await _repo.getContext(visitId);
    emit(state.copyWith(isLoading: false, context: ctx));
  }

  Future<void> submit({
    required int visitId,
    required Map<String, String> vitals,
    required String clinicalAssessment,
    required bool isDraft,
  }) async {
    emit(state.copyWith(isSubmitting: true));
    await _repo.submitDocumentation(
      visitId: visitId,
      vitals: vitals,
      clinicalAssessment: clinicalAssessment,
      isDraft: isDraft,
    );
    emit(state.copyWith(isSubmitting: false, submitted: true));
  }
}
