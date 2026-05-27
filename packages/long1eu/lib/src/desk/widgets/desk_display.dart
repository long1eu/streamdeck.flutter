import 'package:flutter/material.dart';
import 'package:long1eu/src/desk/data/models/desk_settings.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class DeskDisplayNow extends StatelessWidget {
  const DeskDisplayNow({
    super.key,
    required this.settings,
    required this.color,
  });

  final DeskSettings settings;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (StreamDeck.actionOf(context)?.payload.controller == ActionType.keypad) {
      return FittedBox(
        fit: BoxFit.scaleDown,
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: settings.height!.toStringAsFixed(0),
                style: TextStyle(color: color, fontSize: 40),
              ),
              TextSpan(
                text: ' cm',
                style: TextStyle(color: color, fontSize: 20),
              ),
            ],
          ),
        ),
      );
    } else {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${settings.height!.toStringAsFixed(0)} cm',
            style: TextStyle(color: color, fontSize: 28),
          ),
          const SizedBox(height: 2),
          const Text(
            'rotate to adjust',
            style: TextStyle(color: Colors.white54, fontSize: 14),
          ),
        ],
      );
    }
  }
}
