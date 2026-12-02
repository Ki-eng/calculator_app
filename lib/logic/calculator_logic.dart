class CalculatorLogic {
  static const String divisionByZeroError = "Can't divide by 0";
  static const String invalidExpressionError = 'Invalid expression';

  static const String add = '+';
  static const String subtract = '−'; // U+2212
  static const String multiply = '×';
  static const String divide = '÷';

  static const Set<String> operators = {add, subtract, multiply, divide};

  String _expression = '';
  bool _justEvaluated = false;

  String get expression => _expression;
  bool get isEmpty => _expression.isEmpty;

  // inputs
  void appendDigit(String digit) {
    assert(digit.length == 1 && '0123456789'.contains(digit));
    _resetIfJustEvaluated();
    _expression += digit;
  }

  void appendDecimal() {
    _resetIfJustEvaluated();
    final operand = RegExp(r'(\d*)$').firstMatch(_expression)?.group(0) ?? '';
    if (operand.contains('.')) return; // only one dot per operand
    _expression += operand.isEmpty ? '0.' : '.';
  }

  void appendOperator(String operator) {
    _justEvaluated = false;
    if (_expression.isEmpty) {
      // Allow starting with a negative number.
      if (operator == subtract) _expression = '-';
      return;
    }
    if (_expression == '-') {
      if (operator != subtract) _expression = '';
      return;
    }
    final last = _expression[_expression.length - 1];
    if (operators.contains(last)) {
      // Replace a trailing operator instead of stacking two in a row.
      _expression = _expression.substring(0, _expression.length - 1) + operator;
    } else if (last == '.') {
      _expression = '${_expression}0$operator';
    } else {
      _expression += operator;
    }
  }

  void applyPercent() {
    final match = RegExp(r'(-?\d+\.?\d*)$').firstMatch(_expression);
    if (match == null) return;
    final value = double.parse(match.group(0)!) / 100;
    _expression = _expression.substring(0, match.start) + format(value);
  }

  void toggleSign() {
    final match = RegExp(r'(-?)(\d+\.?\d*)$').firstMatch(_expression);
    if (match == null) return;
    final number = match.group(2)!;
    final toggled = match.group(1) == '-' ? number : '-$number';
    _expression = _expression.substring(0, match.start) + toggled;
  }

  void backspace() {
    if (_expression.isEmpty) return;
    _justEvaluated = false;
    _expression = _expression.substring(0, _expression.length - 1);
    if (_expression == '-') _expression = '';
  }

  void clear() {
    _expression = '';
    _justEvaluated = false;
  }

  void setExpression(String expression) {
    _expression = expression;
    _justEvaluated = false;
  }

  //  evaluate
  // Evaluates the current expression.

  double evaluate() {
    var expr = _expression;
    while (expr.isNotEmpty && operators.contains(expr[expr.length - 1])) {
      expr = expr.substring(0, expr.length - 1);
    }
    if (expr.isEmpty) throw const FormatException(invalidExpressionError);

    final result = _evaluateTokens(_tokenize(expr));
    _expression = format(result);
    _justEvaluated = true;
    return result;
  }

  /// Live result preview while typing (null when not computable yet).
  String? get livePreview {
    if (_expression.isEmpty || _justEvaluated) return null;
    try {
      final scratch = CalculatorLogic()..setExpression(_expression);
      return format(scratch.evaluate());
    } catch (_) {
      return null;
    }
  }

  //core
  List<String> _tokenize(String expr) {
    const pattern = r'(-?\d+\.?\d*)|([+−×÷])';
    final tokens = <String>[];
    var index = 0;
    for (final match in RegExp(pattern).allMatches(expr)) {
      if (match.start != index) {
        throw const FormatException(invalidExpressionError);
      }
      tokens.add(match.group(0)!);
      index = match.end;
    }
    if (index != expr.length || tokens.isEmpty) {
      throw const FormatException(invalidExpressionError);
    }
    return tokens;
  }

  double _evaluateTokens(List<String> tokens) {
    final values = <double>[];
    final pendingOps = <String>[];
    for (final token in tokens) {
      final parsed = double.tryParse(token);
      if (parsed != null) {
        values.add(parsed);
      } else {
        // × and ÷ bind tighter than + and − (shunting-yard).
        while (pendingOps.isNotEmpty &&
            _precedence(pendingOps.last) >= _precedence(token)) {
          _applyOperation(values, pendingOps.removeLast());
        }
        pendingOps.add(token);
      }
    }
    while (pendingOps.isNotEmpty) {
      _applyOperation(values, pendingOps.removeLast());
    }
    if (values.length != 1) {
      throw const FormatException(invalidExpressionError);
    }
    return values.single;
  }

  int _precedence(String op) => (op == multiply || op == divide) ? 2 : 1;

  void _applyOperation(List<double> values, String op) {
    if (values.length < 2) {
      throw const FormatException(invalidExpressionError);
    }
    final b = values.removeLast();
    final a = values.removeLast();
    values.add(switch (op) {
      add => a + b,
      subtract => a - b,
      multiply => a * b,
      divide => b == 0 ? throw StateError(divisionByZeroError) : a / b,
      _ => throw const FormatException(invalidExpressionError),
    });
  }

  /// Formats a result: drops trailing zeros and `.0` for integers.
  static String format(double value) {
    if (value.isInfinite || value.isNaN) {
      throw StateError(invalidExpressionError);
    }
    if (value == value.roundToDouble() && value.abs() < 1e15) {
      return value.round().toString();
    }
    var text = value.toStringAsFixed(10);
    if (text.contains('.')) {
      text = text.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    }
    return text;
  }

  void _resetIfJustEvaluated() {
    if (_justEvaluated) {
      _expression = '';
      _justEvaluated = false;
    }
  }
}
