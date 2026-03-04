import 'dart:async';

import 'package:flutter/material.dart';

/// Displays the current time, updating every second.
///
/// Continuous capture is handled by the framework via
/// [StreamDeckRouter.continuousKeys] — this widget is a pure
/// timer that calls [setState] each second.
class ClockKey extends StatefulWidget {
  const ClockKey({super.key, required this.color});

  final Color color;

  @override
  State<ClockKey> createState() => _ClockKeyState();
}

class _ClockKeyState extends State<ClockKey> {
  late Timer _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() => _now = DateTime.now()),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = _now.hour.toString().padLeft(2, '0');
    final m = _now.minute.toString().padLeft(2, '0');
    final s = _now.second.toString().padLeft(2, '0');
    return Container(
      decoration: BoxDecoration(
        color: widget.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: widget.color, width: 2),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$h:$m',
              style: TextStyle(
                color: widget.color,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              s,
              style: TextStyle(
                color: widget.color.withValues(alpha: 0.6),
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
