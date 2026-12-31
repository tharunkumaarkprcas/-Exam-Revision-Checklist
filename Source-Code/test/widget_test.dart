import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:revisa/app.dart';

void main() {
  testWidgets('REVISA shell renders navigation', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const RevisaApp());
    await tester.pumpAndSettle();

    expect(find.text('REVISA'), findsOneWidget);
    expect(find.text('Subjects'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
  });
}
