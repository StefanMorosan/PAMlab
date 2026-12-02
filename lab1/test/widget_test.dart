import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab1/main.dart';

void main() {
  testWidgets('Calculează consumul mediu', (tester) async {
    await tester.pumpWidget(const CalculatorConsumApp());

    await tester.enterText(find.byType(TextField).at(0), '200');
    await tester.enterText(find.byType(TextField).at(1), '14');
    await tester.tap(find.text('Calculează'));
    await tester.pump();

    expect(find.text('Consum mediu: 7.00 l/100 km'), findsOneWidget);
  });
}
