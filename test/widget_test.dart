// Basic smoke test for the CryptoEdu app.
import 'package:flutter_test/flutter_test.dart';

import 'package:cyptography_project/main.dart';

void main() {
  testWidgets('App renders the home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const CryptoEduApp());
    await tester.pumpAndSettle();
    expect(find.text('CRYPTOEDU'), findsWidgets);
  });
}

