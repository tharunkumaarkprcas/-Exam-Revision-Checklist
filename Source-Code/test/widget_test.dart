import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:revisa/app.dart';

void main() {
  testWidgets('REVISA shell renders navigation', (tester) async {
    SharedPreferences.setMockInitialValues({
      'revisa.onboarding_completed': true,
    });
    await tester.pumpWidget(const RevisaApp());
    await tester.pumpAndSettle();

    expect(find.text('REVISA'), findsOneWidget);
    expect(find.text('Subjects'), findsOneWidget);
    expect(find.text('Planner'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Planner'));
    await tester.pumpAndSettle();
    expect(find.text('Revision week'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Student'), findsOneWidget);
  });

  testWidgets('Onboarding supports back, skip, and get started', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const RevisaApp());
    await tester.pumpAndSettle();

    expect(find.text('Organise your subjects'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Revise chapter by chapter'), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Organise your subjects'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Track your progress'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('REVISA'), findsOneWidget);
  });

  testWidgets('Completed onboarding is not shown again', (tester) async {
    SharedPreferences.setMockInitialValues({
      'revisa.onboarding_completed': true,
    });
    await tester.pumpWidget(const RevisaApp());
    await tester.pumpAndSettle();

    expect(find.text('REVISA'), findsOneWidget);
    expect(find.text('Organise your subjects'), findsNothing);
  });
}
