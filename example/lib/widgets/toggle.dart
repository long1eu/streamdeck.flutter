import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

Widget buildToggleOff(BuildContext context, ActionInfo action) {
  return StreamDeckAction(
    onDialUp: () {
      StreamDesk.clientOf(context)!.setState(action.context, 1);
    },
    keypadChild: Container(
      color: const Color(0xFF1A1A2E),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.power_settings_new, color: Colors.white38, size: 40),
            SizedBox(height: 4),
            Text('OFF', style: TextStyle(color: Colors.white38, fontSize: 12)),
          ],
        ),
      ),
    ),
    encoderChild: Container(
      color: const Color(0xFF1A1A2E),
      child: const Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.power_settings_new, color: Colors.white38, size: 24),
            SizedBox(width: 8),
            Text('OFF', style: TextStyle(color: Colors.white38, fontSize: 16)),
          ],
        ),
      ),
    ),
  );
}

Widget buildToggleOn(BuildContext context, ActionInfo action) {
  return StreamDeckAction(
    onDialUp: () {
      StreamDesk.clientOf(context)!.setState(action.context, 2);
    },
    keypadChild: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF00C853), Color(0xFF00BFA5)],
        ),
      ),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.power_settings_new, color: Colors.white, size: 40),
            SizedBox(height: 4),
            Text(
              'ON',
              style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    ),
    encoderChild: Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF00C853), Color(0xFF00BFA5)])),
      child: const Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.power_settings_new, color: Colors.white, size: 24),
            SizedBox(width: 8),
            Text(
              'ON',
              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    ),
  );
}
