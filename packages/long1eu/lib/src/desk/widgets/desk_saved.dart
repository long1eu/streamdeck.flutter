import 'package:flutter/material.dart';

class DeskSavedDisplay extends StatelessWidget {
  const DeskSavedDisplay({
    super.key,
    required this.target,
    required this.color,
  });

  final double target;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '${target.toStringAsFixed(0)} cm',
          style: TextStyle(color: color, fontSize: 28),
        ),
        const SizedBox(height: 2),
        Text('moving', style: TextStyle(color: Colors.white54, fontSize: 14)),
      ],
    );
  }
}
