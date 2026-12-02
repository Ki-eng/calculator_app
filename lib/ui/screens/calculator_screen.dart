import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:simple_calculator_app/core/constants/app_constants.dart';
import 'package:simple_calculator_app/logic/calculator_logic.dart';
import 'package:simple_calculator_app/models/calculation_history.dart';
import 'package:simple_calculator_app/ui/widgets/button_type.dart';
import 'package:simple_calculator_app/ui/widgets/calculator_display.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorLogic _logic = CalculatorLogic();
  final List<CalculationHistory> _history = [];

  String? _result;
  String? _error;

  //handlers
  void _onDigit(String digit) => setState(() {
    _error = null;
    _result = null;
    _logic.appendDigit(digit);
  });

  void _onOperator(String operator) => setState(() {
    _error = null;
    _result = null;
    _logic.appendOperator(operator);
  });

  void _onDecimal() => setState(() {
    _error = null;
    _result = null;
    _logic.appendDecimal();
  });

  void _onPercent() => setState(() {
    _error = null;
    _result = null;
    _logic.applyPercent();
  });

  void _onToggleSign() => setState(() {
    _error = null;
    _result = null;
    _logic.toggleSign();
  });

  void _onBackspace() => setState(() {
    _error = null;
    _result = null;
    _logic.backspace();
  });

  void _onClear() => setState(() {
    _error = null;
    _result = null;
    _logic.clear();
  });

  void _onEquals() {
    setState(() {
      final expression = _logic.expression;
      try {
        final value = _logic.evaluate();
        _result = CalculatorLogic.format(value);
        _error = null;
        _history.insert(
          0,
          CalculationHistory(
            expression: expression,
            result: _result!,
            timestamp: DateTime.now(),
          ),
        );
      } on StateError catch (e) {
        _error = e.message;
        _result = null;
        _logic.clear();
      } on FormatException {
        _error = CalculatorLogic.invalidExpressionError;
        _result = null;
        _logic.clear();
      }
    });
  }

  Future<void> _onCopy() async {
    final text =
        _result ??
        _logic.livePreview ??
        (_logic.isEmpty ? null : _logic.expression);
    if (text == null) return;
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Result copied'),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  //grid
  List<CalculatorButton> _buttons() => [
    CalculatorButton(
      label: 'C',
      type: ButtonType.function,
      onPressed: _onClear,
    ),
    CalculatorButton(
      label: '⌫',
      type: ButtonType.function,
      onPressed: _onBackspace,
    ),
    CalculatorButton(
      label: '%',
      type: ButtonType.function,
      onPressed: _onPercent,
    ),
    CalculatorButton(
      label: CalculatorLogic.divide,
      type: ButtonType.operator,
      onPressed: () => _onOperator(CalculatorLogic.divide),
    ),
    for (final d in ['7', '8', '9'])
      CalculatorButton(
        label: d,
        type: ButtonType.digit,
        onPressed: () => _onDigit(d),
      ),
    CalculatorButton(
      label: CalculatorLogic.multiply,
      type: ButtonType.operator,
      onPressed: () => _onOperator(CalculatorLogic.multiply),
    ),
    for (final d in ['4', '5', '6'])
      CalculatorButton(
        label: d,
        type: ButtonType.digit,
        onPressed: () => _onDigit(d),
      ),
    CalculatorButton(
      label: CalculatorLogic.subtract,
      type: ButtonType.operator,
      onPressed: () => _onOperator(CalculatorLogic.subtract),
    ),
    for (final d in ['1', '2', '3'])
      CalculatorButton(
        label: d,
        type: ButtonType.digit,
        onPressed: () => _onDigit(d),
      ),
    CalculatorButton(
      label: CalculatorLogic.add,
      type: ButtonType.operator,
      onPressed: () => _onOperator(CalculatorLogic.add),
    ),
    CalculatorButton(
      label: '+/−',
      type: ButtonType.function,
      onPressed: _onToggleSign,
    ),
    CalculatorButton(
      label: '0',
      type: ButtonType.digit,
      onPressed: () => _onDigit('0'),
    ),
    CalculatorButton(label: '.', type: ButtonType.digit, onPressed: _onDecimal),
    CalculatorButton(label: '=', type: ButtonType.equals, onPressed: _onEquals),
  ];

  //build
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        actions: [
          IconButton(
            tooltip: 'History',
            icon: const Icon(Icons.history),
            onPressed: _history.isEmpty ? null : _showHistory,
          ),
          IconButton(
            tooltip: widget.isDarkMode ? 'Light mode' : 'Dark mode',
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final buttonAreaHeight = (constraints.maxHeight * 0.60).clamp(
              320.0,
              560.0,
            );
            return Column(
              children: [
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppConstants.maxContentWidth,
                      ),
                      child: CalculatorDisplay(
                        expression: _logic.expression,
                        result: _result,
                        preview: _logic.livePreview,
                        error: _error,
                        onCopy: _onCopy,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: buttonAreaHeight,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppConstants.maxContentWidth,
                      ),
                      child: _buildButtonGrid(),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildButtonGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = AppConstants.gridSpacing;
        final cellWidth =
            (constraints.maxWidth - spacing * (AppConstants.gridColumns - 1)) /
            AppConstants.gridColumns;
        final cellHeight =
            (constraints.maxHeight - spacing * (AppConstants.gridRows - 1)) /
            AppConstants.gridRows;
        return GridView.count(
          crossAxisCount: AppConstants.gridColumns,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: spacing,
          crossAxisSpacing: spacing,
          childAspectRatio: cellWidth / cellHeight,
          children: _buttons(),
        );
      },
    );
  }

  //history
  void _showHistory() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      'History',
                      style: Theme.of(sheetContext).textTheme.titleLarge,
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        setState(() => _history.clear());
                        Navigator.of(sheetContext).pop();
                      },
                      child: const Text('Clear all'),
                    ),
                  ],
                ),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: _history.length,
                    itemBuilder: (context, index) {
                      final item = _history[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          '${item.expression} =',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              item.result,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Remove',
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: () =>
                                  setState(() => _history.removeAt(index)),
                            ),
                          ],
                        ),
                        onTap: () {
                          setState(() {
                            _error = null;
                            _result = null;
                            _logic.setExpression(item.expression);
                          });
                          Navigator.of(sheetContext).pop();
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
