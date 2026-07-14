import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/data/models/chat_model.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/logic/chat_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/logic/chat_state.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../test_helpers.dart';

void main() {
  late ChatCubit chatCubit;
  late MockChatRepo mockChatRepo;

  setUp(() {
    initTalker(); // Initialize talker for tests
    mockChatRepo = MockChatRepo();
    chatCubit = ChatCubit(mockChatRepo);
  });

  tearDown(() {
    chatCubit.close();
  });

  group('ChatCubit Tests', () {
    test('initial state is ChatState.initial()', () {
      expect(chatCubit.state, const ChatState.initial());
    });

    blocTest<ChatCubit, ChatState>(
      'emits [getChatsLoading, getChatsSuccess] when getChats succeeds',
      build: () {
        when(() => mockChatRepo.getChats()).thenAnswer(
          (_) async => ChatListResponse(status: true, data: []),
        );
        return chatCubit;
      },
      act: (cubit) => cubit.getChats(),
      expect: () => [
        const ChatState.getChatsLoading(),
        const ChatState.getChatsSuccess([]),
      ],
    );
  });
}
