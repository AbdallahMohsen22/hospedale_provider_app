import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/profile_state.dart';

import '../../../../test_helpers.dart';

void main() {
  late ProfileCubit profileCubit;
  late MockSettingsRepo mockSettingsRepo;

  setUp(() {
    initTalker();
    mockSettingsRepo = MockSettingsRepo();
    profileCubit = ProfileCubit(mockSettingsRepo);
  });

  tearDown(() {
    profileCubit.close();
  });

  group('ProfileCubit Tests', () {
    test('initial state is ProfileState.initial()', () {
      expect(profileCubit.state, const ProfileState.initial());
    });

    // Add more blocTests here for getProfile and updateProfile
  });
}
