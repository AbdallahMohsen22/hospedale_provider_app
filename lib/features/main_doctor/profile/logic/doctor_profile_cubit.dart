import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/data/repo/doctor_profile_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class DoctorProfileCubit extends Cubit<DoctorProfileState> {

  DoctorProfileCubit(this._doctorProfileRepo) : super(const DoctorProfileState.initial());
  final DoctorProfileRepo _doctorProfileRepo;

  Future<void> getDoctorProfile() async {
    emit(const DoctorProfileState.loading());
    try {
      final response = await _doctorProfileRepo.getDoctorProfile();
      if ((response.status ?? false) && response.data != null) {
        emit(DoctorProfileState.success(response.data!));
      } else {
        emit(DoctorProfileState.error(message: response.message ?? "Failed to fetch profile"));
      }
    } catch (e) {
      emit(DoctorProfileState.error(message: e.toString()));
    }
  }
}
