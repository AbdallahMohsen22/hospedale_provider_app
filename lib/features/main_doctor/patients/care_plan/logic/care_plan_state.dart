import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/data/models/care_plan_model.dart';

class CarePlanState {
  const CarePlanState({this.isLoading = false, this.data});

  final bool isLoading;
  final CarePlanData? data;

  CarePlanState copyWith({bool? isLoading, CarePlanData? data}) {
    return CarePlanState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
    );
  }
}
