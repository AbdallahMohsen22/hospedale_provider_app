import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/repo/doctor_patients_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class DoctorPatientsCubit extends Cubit<DoctorPatientsState> {
  DoctorPatientsCubit(this._doctorPatientsRepo)
    : super(const DoctorPatientsState.initial());
  final DoctorPatientsRepo _doctorPatientsRepo;

  /// The full unfiltered list from the last successful fetch, kept around so
  /// [searchPatients] can filter locally instead of calling the backend
  /// search endpoint, which 500s (it queries a `phone` column that doesn't
  /// exist on the `patients` table).
  List<DoctorPatientListItem> _allPatients = [];

  Future<void> getDoctorPatients() async {
    emit(const DoctorPatientsState.loading());
    try {
      final response = await _doctorPatientsRepo.getDoctorPatients();
      if ((response.status ?? false) && response.data != null) {
        _allPatients = response.data!;
        emit(DoctorPatientsState.success(_allPatients));
      } else {
        emit(
          DoctorPatientsState.error(
            message: response.message ?? "Failed to fetch patients",
          ),
        );
      }
    } catch (e) {
      emit(DoctorPatientsState.error(message: e.toString()));
    }
  }

  void searchPatients(String query) {
    final trimmed = query.trim().toLowerCase();
    if (trimmed.isEmpty) {
      emit(DoctorPatientsState.success(_allPatients));
      return;
    }
    final filtered = _allPatients.where((patient) {
      final name = patient.fullName?.toLowerCase() ?? '';
      final phone = patient.phone?.toLowerCase() ?? '';
      return name.contains(trimmed) || phone.contains(trimmed);
    }).toList();
    emit(DoctorPatientsState.success(filtered));
  }
}
