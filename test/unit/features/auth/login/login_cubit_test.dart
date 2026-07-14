import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/core/service/social_auth_service.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_state.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../test_helpers.dart';

class MockSocialAuthService extends Mock implements SocialAuthService {}

void main() {
  late LoginCubit loginCubit;
  late MockLoginRepo mockLoginRepo;
  late MockSocialAuthService mockSocialAuthService;

  setUp(() {
    initTalker(); // Initialize talker for tests
    mockLoginRepo = MockLoginRepo();
    mockSocialAuthService = MockSocialAuthService();
    loginCubit = LoginCubit(mockLoginRepo, mockSocialAuthService);
  });

  tearDown(() {
    loginCubit.close();
  });

  group('LoginCubit Unit Tests', () {
    test('initial state is LoginState.initial()', () {
      expect(loginCubit.state, const LoginState.initial());
    });
  });
}
