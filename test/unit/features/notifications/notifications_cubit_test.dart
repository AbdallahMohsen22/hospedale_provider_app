import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_state.dart';
import 'package:mocktail/mocktail.dart';

import '../../../test_helpers.dart';

void main() {
  late NotificationsCubit notificationsCubit;
  late MockNotificationsRepo mockNotificationsRepo;

  setUp(() {
    initTalker(); // Initialize talker for tests
    mockNotificationsRepo = MockNotificationsRepo();
    notificationsCubit = NotificationsCubit(mockNotificationsRepo);
  });

  tearDown(() {
    notificationsCubit.close();
  });

  group('NotificationsCubit Tests', () {
    test('initial state is NotificationsState.initial()', () {
      expect(notificationsCubit.state, const NotificationsState.initial());
    });

    blocTest<NotificationsCubit, NotificationsState>(
      'emits [getNotificationsLoading, getNotificationsSuccess] when getNotifications succeeds',
      build: () {
        when(() => mockNotificationsRepo.getNotifications(any())).thenAnswer(
          (_) async => GetNotificationsResponseModel(status: true, data: []),
        );
        return notificationsCubit;
      },
      act: (cubit) => cubit.getNotifications(),
      expect: () => [
        const NotificationsState.getNotificationsLoading(),
        const NotificationsState.getNotificationsSuccess([]),
      ],
    );
  });
}
