import 'package:flutter/material.dart';
import 'package:simple_calculator_app/core/constants/app_constants.dart';

enum ButtonType { digit, operator, function, equals }

class CalculatorButton extends StatelessWidget {
  const CalculatorButton({
    super.key,
    required this.label,
    required this.type,
    required this.onPressed,
  });

  final String label;
  final ButtonType type;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final (backgroundColor, foregroundColor) = switch (type) {
      ButtonType.digit => (
        colorScheme.surfaceContainerHigh,
        colorScheme.onSurface,
      ),
      ButtonType.operator => (
        colorScheme.secondaryContainer,
        colorScheme.onSecondaryContainer,
      ),
      ButtonType.function => (
        colorScheme.surfaceContainerHighest,
        colorScheme.onSurfaceVariant,
      ),
      ButtonType.equals => (colorScheme.primary, colorScheme.onPrimary),
    };

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: AppConstants.buttonFontSize,
              fontWeight:
                  type == ButtonType.equals || type == ButtonType.operator
                  ? FontWeight.w600
                  : FontWeight.w500,
              color: foregroundColor,
            ),
          ),
        ),
      ),
    );
  }
}
