import 'package:flutter/material.dart';

class StopwatchKey extends StatelessWidget {
  const StopwatchKey({
    super.key,
    required this.elapsed,
    required this.running,
  });

  final Duration elapsed;
  final bool running;

  @override
  Widget build(BuildContext context) {
    final minutes = elapsed.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = elapsed.inSeconds.remainder(60).toString().padLeft(2, '0');
    final centis =
        (elapsed.inMilliseconds.remainder(1000) ~/ 10).toString().padLeft(
          2,
          '0',
        );

    final color = running ? const Color(0xFF43A047) : const Color(0xFFE53935);

    return Container(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color, width: 2),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$minutes:$seconds',
              style: TextStyle(
                color: color,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '.$centis',
              style: TextStyle(
                color: color.withValues(alpha: 0.6),
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
