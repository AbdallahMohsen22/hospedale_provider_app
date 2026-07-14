import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/family_member_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_state.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../test_helpers.dart';

void main() {
  late FamilyCubit familyCubit;
  late MockFamilyRepo mockFamilyRepo;

  setUp(() {
    initTalker(); // Initialize talker for tests
    mockFamilyRepo = MockFamilyRepo();
    familyCubit = FamilyCubit(mockFamilyRepo);
  });

  tearDown(() {
    familyCubit.close();
  });

  group('FamilyCubit Tests', () {
    test('initial state is FamilyState.initial()', () {
      expect(familyCubit.state, const FamilyState.initial());
    });

    blocTest<FamilyCubit, FamilyState>(
      'emits [getMembersLoading, getMembersSuccess] when getFamilyMembers succeeds',
      build: () {
        when(() => mockFamilyRepo.getFamilyMembers()).thenAnswer(
          (_) async => FamilyMemberResponseModel(status: true, data: []),
        );
        return familyCubit;
      },
      act: (cubit) => cubit.getFamilyMembers(),
      expect: () => [
        const FamilyState.getMembersLoading(),
        const FamilyState.getMembersSuccess([]),
      ],
    );
  });
}
