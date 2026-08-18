import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/data/repo/care_plan_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/logic/care_plan_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class CarePlanCubit extends Cubit<CarePlanState> {
  CarePlanCubit(this._repo) : super(const CarePlanState());

  final CarePlanRepo _repo;

  Future<void> getCarePlan(int patientId) async {
    emit(state.copyWith(isLoading: true));
    final data = await _repo.getCarePlan(patientId);
    emit(state.copyWith(isLoading: false, data: data));
  }

  void toggleTask(int goalIndex, int taskIndex) {
    final data = state.data;
    if (data == null) return;
    final task = data.goals[goalIndex].tasks[taskIndex];
    task.completed = !task.completed;
    task.status = task.completed ? 'completed' : 'in_progress';
    emit(state.copyWith(data: data));
  }
}
