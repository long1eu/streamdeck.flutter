import 'package:flutter/material.dart';
import 'package:long1eu/src/desk/data/models/desk_settings.dart';
import 'package:long1eu/src/desk/desk_height.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class DeskMode extends StatelessWidget {
  const DeskMode.encoder({
    super.key,
    required this.mode,
    required this.settings,
  });

  const DeskMode.keypad({
    super.key,
    required this.mode,
    required this.settings,
  });

  final DeskDisplayMode mode;
  final DeskSettings settings;

  @override
  Widget build(BuildContext context) {
    final isSit = mode == DeskDisplayMode.sit;
    final color = isSit ? Colors.blue : Colors.orange;
    final double targetHeight = isSit
        ? settings.sitHeight
        : settings.standHeight;

    if (StreamDeck.actionOf(context)?.payload.controller == ActionType.keypad) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(isSit ? '↓' : '↑', style: TextStyle(color: color, fontSize: 32)),
          Text(
            isSit ? 'Sit' : 'Stand',
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '${targetHeight.toStringAsFixed(0)} cm',
            style: TextStyle(color: color.withValues(alpha: 0.5), fontSize: 16),
          ),
        ],
      );
    } else {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            isSit ? '↓ Sit' : '↑ Stand',
            style: TextStyle(color: color, fontSize: 28),
          ),
          const SizedBox(height: 2),
          Text(
            '${targetHeight.toStringAsFixed(0)} cm',
            style: TextStyle(color: color.withValues(alpha: 0.6), fontSize: 14),
          ),
        ],
      );
    }
  }
}
