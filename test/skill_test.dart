import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/main.dart';

void main() {
  testWidgets('membuka form skill tanpa meminta login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Skill'));
    await tester.pumpAndSettle();

    expect(find.text('Add Skill'), findsOneWidget);
    expect(find.text('Login untuk menambahkan project'), findsNothing);
  });
}
