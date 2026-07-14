import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/core/utils/result.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/data/models/allergy_model.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/logic/allergies_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/logic/allergies_state.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../test_helpers.dart';

void main() {
  late AllergiesCubit allergiesCubit;
  late MockAllergiesRepo mockAllergiesRepo;

  setUp(() {
    initTalker(); // Initialize talker for tests
    mockAllergiesRepo = MockAllergiesRepo();
    allergiesCubit = AllergiesCubit(mockAllergiesRepo);
  });

  tearDown(() {
    allergiesCubit.close();
  });

  group('AllergiesCubit Tests', () {
    test('initial state is AllergiesState.initial()', () {
      expect(allergiesCubit.state, const AllergiesState.initial());
    });

    blocTest<AllergiesCubit, AllergiesState>(
      'emits [getAllAllergiesLoading, getAllAllergiesSuccess] when getAllAllergies succeeds',
      build: () {
        when(() => mockAllergiesRepo.getAllAllergies()).thenAnswer(
          (_) async => Result.ok(AllergyResponse(status: true, data: [])),
        );
        return allergiesCubit;
      },
      act: (cubit) => cubit.getAllAllergies(),
      expect: () => [
        const AllergiesState.getAllAllergiesLoading(),
        const AllergiesState.getAllAllergiesSuccess([]),
      ],
    );

    blocTest<AllergiesCubit, AllergiesState>(
      'emits [getPatientAllergiesLoading, getPatientAllergiesSuccess] when getPatientAllergies succeeds',
      build: () {
        when(() => mockAllergiesRepo.getPatientAllergies()).thenAnswer(
          (_) async => Result.ok(AllergyResponse(status: true, data: [])),
        );
        return allergiesCubit;
      },
      act: (cubit) => cubit.getPatientAllergies(),
      expect: () => [
        const AllergiesState.getPatientAllergiesLoading(),
        const AllergiesState.getPatientAllergiesSuccess([]),
      ],
    );
  });
}
