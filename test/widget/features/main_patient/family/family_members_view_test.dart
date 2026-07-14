import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_state.dart';
import 'package:hospedale_provider_app/features/main_patient/family/ui/views/family_members_view.dart';
import 'package:hospedale_provider_app/generated/l10n.dart';
import 'package:mocktail/mocktail.dart';

class MockFamilyCubit extends MockCubit<FamilyState> implements FamilyCubit {}

void main() {
  late MockFamilyCubit mockFamilyCubit;

  setUp(() {
    initTalker();
    mockFamilyCubit = MockFamilyCubit();
    // Register mock in GetIt
    GetIt.instance.allowReassignment = true;
    GetIt.instance.registerFactory<FamilyCubit>(() => mockFamilyCubit);
  });

  tearDown(() {
    GetIt.instance.reset();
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
          home: const FamilyMembersView(),
        );
      },
    );
  }

  testWidgets('FamilyMembersView shows loading indicator', (WidgetTester tester) async {
    when(() => mockFamilyCubit.state).thenReturn(const FamilyState.getMembersLoading());
    when(() => mockFamilyCubit.getFamilyMembers()).thenAnswer((_) async {});

    await tester.pumpWidget(createWidgetUnderTest());
    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });
}
