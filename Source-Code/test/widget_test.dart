import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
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

  testWidgets('Profile opens demo login and validates fields', (tester) async {
    SharedPreferences.setMockInitialValues({
      'revisa.onboarding_completed': true,
    });
    await tester.pumpWidget(const RevisaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Local demo account'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.textContaining('not production-secure'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Log in'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your email'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'student@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'demo123',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Log in'));
    await tester.pumpAndSettle();

    expect(find.text('student@example.com'), findsOneWidget);
  });

  testWidgets('Sign-up navigates and accepts a demo profile', (tester) async {
    SharedPreferences.setMockInitialValues({
      'revisa.onboarding_completed': true,
    });
    await tester.pumpWidget(const RevisaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Local demo account'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('New to REVISA? Create an account'));
    await tester.pumpAndSettle();
    expect(find.text('Create account'), findsWidgets);

    await tester.enterText(find.widgetWithText(TextFormField, 'Name'), 'Alex');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'alex@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'demo123',
    );
    await tester.tap(find.text('Create account').last);
    await tester.pumpAndSettle();

    expect(find.text('Alex'), findsOneWidget);
  });

  testWidgets('Forgot password validates and shows demo confirmation', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'revisa.onboarding_completed': true,
    });
    await tester.pumpWidget(const RevisaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Local demo account'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    expect(find.text('Reset your password'), findsOneWidget);

    await tester.tap(find.text('Continue with demo'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your email'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'student@example.com',
    );
    await tester.tap(find.text('Continue with demo'));
    await tester.pumpAndSettle();

    expect(find.text('Demo request confirmed'), findsOneWidget);
    expect(
      find.text('No email was sent and no password was changed.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Back to login'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  });
}
