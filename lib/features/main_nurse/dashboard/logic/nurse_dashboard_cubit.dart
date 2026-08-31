import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_nurse/dashboard/data/repo/nurse_dashboard_repo.dart';
import 'package:hospedale_provider_app/features/main_nurse/dashboard/logic/nurse_dashboard_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class NurseDashboardCubit extends Cubit<NurseDashboardState> {
  NurseDashboardCubit(this._repo) : super(const NurseDashboardState.initial());
  final NurseDashboardRepo _repo;

  Future<void> loadDashboard() async {
    emit(const NurseDashboardState.loading());
    try {
      final response = await _repo.getDashboardStats();
      if ((response.status ?? false) && response.data != null) {
        emit(NurseDashboardState.success(response.data!));
      } else {
        emit(
          NurseDashboardState.error(
            response.message ?? "Failed to load dashboard",
          ),
        );
      }
    } catch (e) {
      emit(NurseDashboardState.error(e.toString()));
    }
  }
}
