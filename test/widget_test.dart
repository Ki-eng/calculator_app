import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_calculator_app/app.dart';
import 'package:simple_calculator_app/logic/calculator_logic.dart';

void main() {
  Future<void> pumpAtSize(WidgetTester tester, Size size) async {
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const CalculatorApp());
    await tester.pumpAndSettle();
  }

  testWidgets('calculates decimal expression and displays formatted result', (
    tester,
  ) async {
    await pumpAtSize(tester, const Size(390, 844));

    await tester.tap(find.text('1'));
    await tester.tap(find.text('.'));
    await tester.tap(find.text('5'));
    await tester.tap(find.text(CalculatorLogic.add));
    await tester.tap(find.text('2'));
    await tester.tap(find.text('.'));
    await tester.tap(find.text('5'));
    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('4'), findsOneWidget);
  });

  testWidgets('delete removes last digit and clear resets display', (
    tester,
  ) async {
    await pumpAtSize(tester, const Size(390, 844));

    await tester.tap(find.text('4'));
    await tester.tap(find.text('5'));
    await tester.tap(find.text('⌫'));
    await tester.pump();
    expect(find.text('4'), findsOneWidget);

    await tester.tap(find.text('C'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('displays error message on division by zero without crashing', (
    tester,
  ) async {
    await pumpAtSize(tester, const Size(390, 844));

    await tester.tap(find.text('8'));
    await tester.tap(find.text(CalculatorLogic.divide));
    await tester.tap(find.text('0'));
    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text(CalculatorLogic.divisionByZeroError), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders cleanly across phone and tablet screen sizes', (
    tester,
  ) async {
    for (final size in [
      const Size(360, 640), // Compact phone
      const Size(412, 915), // Large phone
      const Size(800, 1280), // Tablet
    ]) {
      await pumpAtSize(tester, size);

      expect(find.text('0'), findsOneWidget);
      expect(find.text('='), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
