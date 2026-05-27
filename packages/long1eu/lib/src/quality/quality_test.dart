import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

/// A diagnostic action that renders artifact-prone content so the image
/// encoder (PNG vs JPEG and quality) can be judged on the physical panel:
///
/// - a smooth multi-stop gradient (JPEG banding),
/// - bold white text with a hard black outline (JPEG ringing on edges),
/// - fine alternating black/white bars (mosquito noise / high-frequency).
class QualityTestAction extends StatelessWidget {
  const QualityTestAction({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(builder: (context) => const _QualityCard());
  }
}

class _QualityCard extends StatelessWidget {
  const _QualityCard();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF000000), Color(0xFF1565C0), Color(0xFFFF5722), Color(0xFFFFFFFF)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(painter: _BarsPainter()),
          const Center(
            child: Text(
              'Aa 0123',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                shadows: [Shadow(color: Colors.black, offset: Offset(1, 1))],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Fine alternating black/white vertical bars across the bottom strip.
class _BarsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final top = size.height - 12;
    for (var x = 0.0; x < size.width; x += 2) {
      paint.color = (x ~/ 2).isEven ? Colors.black : Colors.white;
      canvas.drawRect(Rect.fromLTWH(x, top, 2, 12), paint);
    }
  }

  @override
  bool shouldRepaint(_BarsPainter oldDelegate) => false;
}
