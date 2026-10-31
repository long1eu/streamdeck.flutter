import 'package:flutter/material.dart';
import 'package:long1eu/src/desk/data/models/desk_settings.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class DeskDisplayNow extends StatelessWidget {
  const DeskDisplayNow({super.key, required this.settings, required this.color});

  final DeskSettings settings;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final countStyle = theme.textTheme.displayLarge;

    if (StreamDeck.actionOf(context)?.payload.controller == Controller.keypad) {
      return FittedBox(
        fit: BoxFit.scaleDown,
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: settings.height!.toStringAsFixed(0),
                style: countStyle?.copyWith(
                  color: color,
                  fontSize: 36,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                  height: 1.0,
                ),
              ),
              TextSpan(
                text: ' cm',
                style: countStyle?.copyWith(
                  color: color,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                  height: 1.0,
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      return Center(
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: settings.height!.toStringAsFixed(0),
                style: countStyle?.copyWith(
                  color: color,
                  fontSize: 40,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                  height: 1.0,
                ),
              ),
              TextSpan(
                text: ' cm',
                style: countStyle?.copyWith(
                  color: color,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.0,
                  height: 1.0,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
