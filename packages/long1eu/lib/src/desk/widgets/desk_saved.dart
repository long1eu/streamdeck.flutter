import 'package:flutter/material.dart';

class DeskSavedDisplay extends StatelessWidget {
  const DeskSavedDisplay({super.key, required this.target, required this.color});

  final double target;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final countStyle = theme.textTheme.displayLarge;
    final hintStyle = theme.textTheme.bodyMedium;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: target.toStringAsFixed(0),
                style: countStyle?.copyWith(color: color, fontSize: 36, fontWeight: FontWeight.w500, letterSpacing: 0.5),
              ),
              TextSpan(
                text: ' cm',
                style: countStyle?.copyWith(
                  color: color,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'moving',
          style: hintStyle?.copyWith(
            fontSize: 14,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}
