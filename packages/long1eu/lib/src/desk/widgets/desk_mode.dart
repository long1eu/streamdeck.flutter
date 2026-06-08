import 'package:flutter/material.dart';
import 'package:long1eu/src/desk/data/models/desk_settings.dart';
import 'package:long1eu/src/desk/desk_height.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class DeskMode extends StatelessWidget {
  const DeskMode.encoder({super.key, required this.mode, required this.settings});

  const DeskMode.keypad({super.key, required this.mode, required this.settings});

  final DeskDisplayMode mode;
  final DeskSettings settings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final countStyle = theme.textTheme.displayLarge;
    final hintStyle = theme.textTheme.bodyMedium;

    final isSit = mode == DeskDisplayMode.sit;
    final color = isSit ? const Color(0xFF4FC3F7) : const Color(0xFFFF7043);
    final double targetHeight = isSit ? settings.sitHeight : settings.standHeight;

    if (StreamDeck.actionOf(context)?.payload.controller == ActionType.keypad) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            isSit ? '↓' : '↑',
            style: TextStyle(
              color: color,
              fontSize: 22,
              fontWeight: FontWeight.w500,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            isSit ? 'SIT' : 'STAND',
            style: hintStyle?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              fontSize: 11,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            '${targetHeight.toStringAsFixed(0)} cm',
            style: hintStyle?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
              fontSize: 10,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.6,
              height: 1.0,
            ),
          ),
        ],
      );
    } else {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            isSit ? '↓ SIT' : '↑ STAND',
            style: countStyle?.copyWith(
              color: color,
              fontSize: 26,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.8,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${targetHeight.toStringAsFixed(0)} cm',
            style: hintStyle?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.8,
              height: 1.1,
            ),
          ),
        ],
      );
    }
  }
}
