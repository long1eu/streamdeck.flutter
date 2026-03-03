import 'package:flutter/material.dart';

class CounterDisplayKey extends StatelessWidget {
  const CounterDisplayKey({
    super.key,
    required this.counter,
    required this.color,
  });

  final int counter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '$counter',
        style: TextStyle(
          color: color,
          fontSize: 48,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
