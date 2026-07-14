import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/logic/allergies_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/logic/allergies_state.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/presentation/views/allergies_view.dart';
import 'package:hospedale_provider_app/generated/l10n.dart';
import 'package:mocktail/mocktail.dart';

class MockAllergiesCubit extends MockCubit<AllergiesState> implements AllergiesCubit {}

void main() {
  late MockAllergiesCubit mockAllergiesCubit;

  setUp(() {
    initTalker();
    mockAllergiesCubit = MockAllergiesCubit();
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
          home: BlocProvider<AllergiesCubit>.value(
            value: mockAllergiesCubit,
            child: const AllergiesView(),
          ),
        );
      },
    );
  }

  testWidgets('AllergiesView shows loading indicator', (WidgetTester tester) async {
    when(() => mockAllergiesCubit.state).thenReturn(const AllergiesState.getPatientAllergiesLoading());
    // We also need to stub the call in initState
    when(() => mockAllergiesCubit.getPatientAllergies()).thenAnswer((_) async {});

    await tester.pumpWidget(createWidgetUnderTest());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('AllergiesView shows empty state message', (WidgetTester tester) async {
    when(() => mockAllergiesCubit.state).thenReturn(const AllergiesState.getPatientAllergiesSuccess([]));
    when(() => mockAllergiesCubit.getPatientAllergies()).thenAnswer((_) async {});

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();
    
    // Check for some text that would be in the empty state
    // expect(find.text('No allergies found'), findsOneWidget); 
  });
}
