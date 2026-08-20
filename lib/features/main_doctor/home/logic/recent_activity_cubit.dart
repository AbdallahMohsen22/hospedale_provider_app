import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/doctor_home_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/recent_activity_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class RecentActivityCubit extends Cubit<RecentActivityState> {
  RecentActivityCubit(this._repo) : super(const RecentActivityState());

  final DoctorHomeRepo _repo;

  Future<void> getRecentActivity() async {
    emit(state.copyWith(isLoading: true));
    try {
      final items = await _repo.getRecentActivity();
      emit(state.copyWith(isLoading: false, items: items));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }
}
