import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_state.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../test_helpers.dart';

void main() {
  late DoctorPatientsCubit doctorPatientsCubit;
  late MockDoctorPatientsRepo mockDoctorPatientsRepo;

  setUp(() {
    initTalker(); // Initialize talker for tests
    mockDoctorPatientsRepo = MockDoctorPatientsRepo();
    doctorPatientsCubit = DoctorPatientsCubit(mockDoctorPatientsRepo);
  });

  tearDown(() {
    doctorPatientsCubit.close();
  });

  group('DoctorPatientsCubit Tests', () {
    test('initial state is DoctorPatientsState.initial()', () {
      expect(doctorPatientsCubit.state, const DoctorPatientsState.initial());
    });

    blocTest<DoctorPatientsCubit, DoctorPatientsState>(
      'emits [loading, success] when getDoctorPatients succeeds',
      build: () {
        when(() => mockDoctorPatientsRepo.getDoctorPatients()).thenAnswer(
          (_) async => DoctorPatientsResponseModel(status: true, data: []),
        );
        return doctorPatientsCubit;
      },
      act: (cubit) => cubit.getDoctorPatients(),
      expect: () => [
        const DoctorPatientsState.loading(),
        const DoctorPatientsState.success([]),
      ],
    );
  });
}

class MockDoctorPatientsResponse {
  MockDoctorPatientsResponse({this.status, this.message, this.data});

  final bool? status;
  final String? message;
  final List<dynamic>? data;
}
