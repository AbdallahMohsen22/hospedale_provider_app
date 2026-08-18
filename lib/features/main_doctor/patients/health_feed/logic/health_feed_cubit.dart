import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/data/repo/health_feed_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/logic/health_feed_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class HealthFeedCubit extends Cubit<HealthFeedState> {
  HealthFeedCubit(this._repo) : super(const HealthFeedState());

  final HealthFeedRepo _repo;

  Future<void> getHealthFeed(int patientId) async {
    emit(state.copyWith(isLoading: true));
    final events = await _repo.getHealthFeed(patientId);
    emit(state.copyWith(isLoading: false, events: events));
  }
}
