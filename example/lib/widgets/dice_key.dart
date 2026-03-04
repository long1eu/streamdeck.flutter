import 'package:flutter/material.dart';

class DiceKey extends StatelessWidget {
  const DiceKey({super.key, required this.face, required this.color});

  final int face;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color, width: 2),
      ),
      child: Center(
        child: SizedBox(
          width: 70,
          height: 70,
          child: CustomPaint(painter: _DicePainter(face: face, color: color)),
        ),
      ),
    );
  }
}

class _DicePainter extends CustomPainter {
  _DicePainter({required this.face, required this.color});

  final int face;
  final Color color;

  static const _dotPositions = <int, List<(double, double)>>{
    1: [(0.5, 0.5)],
    2: [(0.25, 0.25), (0.75, 0.75)],
    3: [(0.25, 0.25), (0.5, 0.5), (0.75, 0.75)],
    4: [(0.25, 0.25), (0.75, 0.25), (0.25, 0.75), (0.75, 0.75)],
    5: [
      (0.25, 0.25),
      (0.75, 0.25),
      (0.5, 0.5),
      (0.25, 0.75),
      (0.75, 0.75),
    ],
    6: [
      (0.25, 0.25),
      (0.75, 0.25),
      (0.25, 0.5),
      (0.75, 0.5),
      (0.25, 0.75),
      (0.75, 0.75),
    ],
  };

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final dotRadius = size.width * 0.1;

    final positions = _dotPositions[face.clamp(1, 6)] ?? _dotPositions[1]!;
    for (final (fx, fy) in positions) {
      canvas.drawCircle(Offset(fx * size.width, fy * size.height), dotRadius, paint);
    }
  }

  @override
  bool shouldRepaint(_DicePainter oldDelegate) =>
      face != oldDelegate.face || color != oldDelegate.color;
}
