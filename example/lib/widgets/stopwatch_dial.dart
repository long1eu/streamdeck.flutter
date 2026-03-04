import 'package:flutter/material.dart';

class StopwatchDial extends StatelessWidget {
  const StopwatchDial({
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
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          const SizedBox(width: 8),
          Icon(
            running ? Icons.pause_circle : Icons.play_circle,
            size: 28,
            color: color,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Center(
              child: Text(
                '$minutes:$seconds.$centis',
                style: TextStyle(
                  color: color,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: running ? color : color.withValues(alpha: 0.3),
            ),
          ),
        ],
      ),
    );
  }
}
