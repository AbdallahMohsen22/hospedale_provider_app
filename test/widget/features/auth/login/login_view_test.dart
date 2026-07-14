import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_state.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_state.dart';
import 'package:hospedale_provider_app/features/auth/login/ui/views/login_view.dart';
import 'package:hospedale_provider_app/generated/l10n.dart';
import 'package:mocktail/mocktail.dart';

class MockLoginCubit extends MockCubit<LoginState> implements LoginCubit {}
class MockUserCubit extends MockCubit<UserState> implements UserCubit {}

void main() {
  late MockLoginCubit mockLoginCubit;
  late MockUserCubit mockUserCubit;

  setUp(() {
    initTalker();
    mockLoginCubit = MockLoginCubit();
    mockUserCubit = MockUserCubit();
    
    when(() => mockUserCubit.state).thenReturn(const UserState.initial());
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return MaterialApp(
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          home: MultiBlocProvider(
            providers: [
              BlocProvider<LoginCubit>.value(value: mockLoginCubit),
              BlocProvider<UserCubit>.value(value: mockUserCubit),
            ],
            child: const LoginView(),
          ),
        );
      },
    );
  }

  testWidgets('LoginView renders correctly', (WidgetTester tester) async {
    when(() => mockLoginCubit.state).thenReturn(const LoginState.initial());

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    expect(find.byType(TextFormField), findsAtLeastNWidgets(1));
    expect(find.byType(ElevatedButton), findsWidgets);
  });
}
