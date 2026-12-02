import 'package:flutter_test/flutter_test.dart';
import 'package:simple_calculator_app/logic/calculator_logic.dart';

void main() {
  test('adds two numbers', () {
    final logic = CalculatorLogic()..setExpression('12+30');
    expect(logic.evaluate(), 42);
  });

  test('respects operator precedence (× before +)', () {
    final logic = CalculatorLogic()..setExpression('2+3×4');
    expect(logic.evaluate(), 14);
  });

  test('divides correctly', () {
    final logic = CalculatorLogic()..setExpression('10÷4');
    expect(logic.evaluate(), closeTo(2.5, 1e-9));
  });

  test('division by zero throws StateError', () {
    final logic = CalculatorLogic()..setExpression('10÷0');
    expect(() => logic.evaluate(), throwsStateError);
  });

  test('handles decimal numbers', () {
    final logic = CalculatorLogic()..setExpression('0.1+0.2');
    expect(logic.evaluate(), closeTo(0.3, 1e-9));
  });

  test('toggle sign produces negative numbers', () {
    final logic = CalculatorLogic()
      ..appendDigit('5')
      ..toggleSign();
    expect(logic.expression, '-5');
    logic
      ..appendOperator(CalculatorLogic.multiply)
      ..appendDigit('4');
    expect(logic.evaluate(), -20);
  });

  test('percent converts the current operand', () {
    final logic = CalculatorLogic()
      ..appendDigit('5')
      ..appendDigit('0')
      ..applyPercent();
    expect(logic.evaluate(), closeTo(0.5, 1e-9));
  });

  test('only one decimal point per operand', () {
    final logic = CalculatorLogic()
      ..appendDigit('1')
      ..appendDecimal()
      ..appendDigit('2')
      ..appendDecimal()
      ..appendDigit('3');
    expect(logic.expression, '1.23');
  });

  test('backspace removes the last character', () {
    final logic = CalculatorLogic()
      ..appendDigit('1')
      ..appendDigit('2')
      ..backspace();
    expect(logic.expression, '1');
  });

  test('subtracts two numbers using U+2212 operator', () {
    final logic = CalculatorLogic()
      ..setExpression('50${CalculatorLogic.subtract}18');
    expect(logic.evaluate(), 32);
    expect(CalculatorLogic.format(logic.evaluate()), '32');
  });

  test('clear resets expression and evaluation state', () {
    final logic = CalculatorLogic()
      ..appendDigit('9')
      ..appendOperator(CalculatorLogic.add)
      ..appendDigit('1');
    logic.evaluate();
    logic.clear();

    expect(logic.expression, '');
    expect(logic.isEmpty, isTrue);
    expect(logic.livePreview, isNull);
  });

  test('format removes unnecessary decimals and trailing zeros', () {
    expect(CalculatorLogic.format(12.0), '12');
    expect(CalculatorLogic.format(2.5000000000), '2.5');
  });
}
