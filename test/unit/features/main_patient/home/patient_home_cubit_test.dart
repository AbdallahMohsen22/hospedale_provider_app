import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_state.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../test_helpers.dart';

void main() {
  late PatientHomeCubit patientHomeCubit;
  late MockPatientHomeRepo mockPatientHomeRepo;

  setUp(() {
    initTalker(); // Initialize talker for tests
    mockPatientHomeRepo = MockPatientHomeRepo();
    patientHomeCubit = PatientHomeCubit(mockPatientHomeRepo);
  });

  tearDown(() {
    patientHomeCubit.close();
  });

  group('PatientHomeCubit Tests', () {
    test('initial state is PatientHomeState.initial()', () {
      expect(patientHomeCubit.state, const PatientHomeState.initial());
    });

    blocTest<PatientHomeCubit, PatientHomeState>(
      'emits [getServicesLoading, getServicesSuccess] when getServices succeeds',
      build: () {
        when(() => mockPatientHomeRepo.getServices()).thenAnswer(
          (_) async => ServiceResponse(status: true, data: []),
        );
        return patientHomeCubit;
      },
      act: (cubit) => cubit.getServices(),
      expect: () => [
        const PatientHomeState.getServicesLoading(),
        const PatientHomeState.getServicesSuccess([]),
      ],
    );
  });
}

class MockServicesResponse {
  MockServicesResponse({this.status, this.data});

  final bool? status;
  final List<dynamic>? data;
}
