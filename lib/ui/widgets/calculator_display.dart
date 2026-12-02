import 'package:flutter/material.dart';

/// Displays the live expression, live evaluation preview, final result, or error,
/// with an explicit copy button for the result/expression.
class CalculatorDisplay extends StatelessWidget {
  const CalculatorDisplay({
    super.key,
    required this.expression,
    required this.result,
    required this.preview,
    required this.error,
    required this.onCopy,
  });

  final String expression;
  final String? result;
  final String? preview;
  final String? error;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final hasError = error != null && error!.isNotEmpty;
    final hasCopyableValue =
        !hasError &&
        (result != null || preview != null || expression.isNotEmpty);

    final primaryText = hasError
        ? error!
        : (result ?? (expression.isEmpty ? '0' : expression));
    final secondaryText = hasError
        ? (expression.isEmpty ? null : expression)
        : (result != null ? expression : preview);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              IconButton(
                tooltip: 'Copy result',
                icon: const Icon(Icons.copy_rounded, size: 20),
                onPressed: hasCopyableValue ? onCopy : null,
              ),
              if (secondaryText != null)
                Expanded(
                  child: Text(
                    secondaryText,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          GestureDetector(
            onTap: hasCopyableValue ? onCopy : null,
            behavior: HitTestBehavior.opaque,
            child: Align(
              alignment: Alignment.centerRight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(
                  primaryText,
                  maxLines: 1,
                  softWrap: false,
                  textAlign: TextAlign.right,
                  style: theme.textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: hasError ? colorScheme.error : colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
