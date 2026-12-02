/// A single past calculation shown in the history panel.
class CalculationHistory {
  final String expression;
  final String result;
  final DateTime timestamp;

  const CalculationHistory({
    required this.expression,
    required this.result,
    required this.timestamp,
  });
}
