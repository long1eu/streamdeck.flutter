import 'package:flutter/material.dart';

class SystemDial extends StatelessWidget {
  const SystemDial({
    super.key,
    required this.cpuPercent,
    required this.memPercent,
    required this.color,
  });

  final double cpuPercent;
  final double memPercent;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _bar('CPU', cpuPercent, const Color(0xFF1E88E5)),
            const SizedBox(height: 6),
            _bar('MEM', memPercent, const Color(0xFFFB8C00)),
          ],
        ),
      ),
    );
  }

  Widget _bar(String label, double value, Color barColor) {
    return Row(
      children: [
        SizedBox(
          width: 28,
          child: Text(
            label,
            style: TextStyle(
              color: barColor,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: SizedBox(
              height: 6,
              child: LinearProgressIndicator(
                value: value.clamp(0.0, 1.0),
                backgroundColor: barColor.withValues(alpha: 0.15),
                valueColor: AlwaysStoppedAnimation(barColor),
              ),
            ),
          ),
        ),
        const SizedBox(width: 4),
        SizedBox(
          width: 30,
          child: Text(
            '${(value * 100).toInt()}%',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: barColor.withValues(alpha: 0.8),
              fontSize: 10,
            ),
          ),
        ),
      ],
    );
  }
}
