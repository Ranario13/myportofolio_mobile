import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/main.dart';

void main() {
  testWidgets('membuka form experience tanpa meminta login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final experienceCard = find.text('Experience');
    await tester.ensureVisible(experienceCard);
    await tester.tap(experienceCard);
    await tester.pumpAndSettle();

    expect(find.text('Add Experience'), findsOneWidget);
    expect(find.text('Login untuk menambahkan project'), findsNothing);
  });
}
