import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Nine size-aware animation painters. Each takes a looping phase `t` in
/// `[0,1)` and adapts to its canvas, so the same action renders well on both
/// square keys (118²) and the wide encoder strip (200×100).

const _bg = Color(0xFF0A0A0A);
const _c1 = Color(0xFFFF00BF);
const _c2 = Color(0xFFFF5722);
const _c3 = Color(0xFF00CCFF);
const _c4 = Color(0xFFFFCC00);

void _fill(Canvas canvas, Size size) => canvas.drawRect(Offset.zero & size, Paint()..color = _bg);

double _twoPi(double t) => t * 2 * math.pi;

/// Travelling sine wave filling the width.
class WavePainter extends CustomPainter {
  WavePainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    _fill(canvas, size);
    final path = Path();
    final amp = size.height * 0.28;
    final mid = size.height / 2;
    for (var x = 0.0; x <= size.width; x += 2) {
      final y = mid + math.sin(x / size.width * 4 * math.pi + _twoPi(t)) * amp;
      x == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..shader = const LinearGradient(colors: [_c1, _c3]).createShader(Offset.zero & size),
    );
  }

  @override
  bool shouldRepaint(WavePainter old) => old.t != t;
}

/// Concentric rings breathing outward and fading.
class PulsePainter extends CustomPainter {
  PulsePainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    _fill(canvas, size);
    final center = size.center(Offset.zero);
    final maxR = size.shortestSide * 0.55;
    for (var i = 0; i < 3; i++) {
      final phase = (t + i / 3) % 1.0;
      canvas.drawCircle(
        center,
        phase * maxR,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = _c2.withValues(alpha: 1 - phase),
      );
    }
  }

  @override
  bool shouldRepaint(PulsePainter old) => old.t != t;
}

/// Dots orbiting the center at staggered radii.
class OrbitPainter extends CustomPainter {
  OrbitPainter(this.t);
  final double t;
  static const _colors = [_c1, _c2, _c3, _c4];

  @override
  void paint(Canvas canvas, Size size) {
    _fill(canvas, size);
    final center = size.center(Offset.zero);
    final maxR = size.shortestSide * 0.42;
    for (var i = 0; i < 4; i++) {
      final r = maxR * (0.4 + 0.2 * i);
      final a = _twoPi(t) * (1 + i * 0.3) + i;
      final p = center + Offset(math.cos(a), math.sin(a)) * r;
      canvas.drawCircle(p, 5, Paint()..color = _colors[i]);
    }
  }

  @override
  bool shouldRepaint(OrbitPainter old) => old.t != t;
}

/// Equalizer bars with phase-shifted sine heights.
class BarsPainter extends CustomPainter {
  BarsPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    _fill(canvas, size);
    const count = 7;
    final gap = size.width / (count * 2 + 1);
    final w = gap;
    for (var i = 0; i < count; i++) {
      final h = (0.2 + 0.8 * (0.5 + 0.5 * math.sin(_twoPi(t) + i * 0.7))) * size.height * 0.9;
      final x = gap + i * 2 * gap;
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, size.height - h, w, h),
        const Radius.circular(2),
      );
      canvas.drawRRect(rect, Paint()..color = Color.lerp(_c3, _c1, i / count)!);
    }
  }

  @override
  bool shouldRepaint(BarsPainter old) => old.t != t;
}

/// Rotating Archimedean spiral of dots.
class SpiralPainter extends CustomPainter {
  SpiralPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    _fill(canvas, size);
    final center = size.center(Offset.zero);
    final maxR = size.shortestSide * 0.5;
    for (var i = 0; i < 40; i++) {
      final f = i / 40;
      final a = f * 6 * math.pi + _twoPi(t);
      final p = center + Offset(math.cos(a), math.sin(a)) * (f * maxR);
      canvas.drawCircle(p, 2.5, Paint()..color = Color.lerp(_c4, _c1, f)!);
    }
  }

  @override
  bool shouldRepaint(SpiralPainter old) => old.t != t;
}

/// Ball bouncing across the width with a squash at the floor.
class BouncePainter extends CustomPainter {
  BouncePainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    _fill(canvas, size);
    final x = size.width * (0.5 - 0.5 * math.cos(_twoPi(t)));
    final bounce = (math.sin(_twoPi(t) * 2)).abs();
    final r = size.shortestSide * 0.14;
    final y = size.height - r - bounce * (size.height - 2 * r);
    canvas.drawCircle(Offset(x, y), r, Paint()..color = _c3);
    canvas.drawLine(
      Offset(0, size.height - 1),
      Offset(size.width, size.height - 1),
      Paint()
        ..color = Colors.white24
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(BouncePainter old) => old.t != t;
}

/// Radiating lines from center, rotating with pulsing length.
class StarburstPainter extends CustomPainter {
  StarburstPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    _fill(canvas, size);
    final center = size.center(Offset.zero);
    final maxR = size.shortestSide * 0.5;
    const rays = 12;
    for (var i = 0; i < rays; i++) {
      final a = (i / rays) * 2 * math.pi + _twoPi(t);
      final len = maxR * (0.5 + 0.5 * math.sin(_twoPi(t) * 2 + i));
      final p = center + Offset(math.cos(a), math.sin(a)) * len;
      canvas.drawLine(
        center,
        p,
        Paint()
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round
          ..color = Color.lerp(_c1, _c4, i / rays)!,
      );
    }
  }

  @override
  bool shouldRepaint(StarburstPainter old) => old.t != t;
}

/// Comet orbiting with a fading trail.
class CometPainter extends CustomPainter {
  CometPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    _fill(canvas, size);
    final center = size.center(Offset.zero);
    final r = size.shortestSide * 0.4;
    const trail = 14;
    for (var i = trail; i >= 0; i--) {
      final a = _twoPi(t) - i * 0.12;
      final p = center + Offset(math.cos(a), math.sin(a)) * r;
      final f = 1 - i / trail;
      canvas.drawCircle(p, 2 + 4 * f, Paint()..color = _c2.withValues(alpha: f));
    }
  }

  @override
  bool shouldRepaint(CometPainter old) => old.t != t;
}

/// Sweeping ring with an orbiting dot and a percentage readout. Doubles as a
/// headless-animation diagnostic: the tile changes every frame, so it produces
/// constant sends.
class RingPainter extends CustomPainter {
  RingPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    _fill(canvas, size);

    final center = size.center(Offset.zero);
    final radius = size.shortestSide * 0.36;
    const sweep = math.pi * 1.4;
    final start = _twoPi(t);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      start,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round
        ..shader = const SweepGradient(colors: [_c1, _c2, _c3, _c1])
            .createShader(Rect.fromCircle(center: center, radius: radius)),
    );

    final tip = center + Offset(math.cos(start + sweep), math.sin(start + sweep)) * radius;
    canvas.drawCircle(tip, 7, Paint()..color = Colors.white);

    final pct = (t * 100).toStringAsFixed(0).padLeft(2, '0');
    final tp = TextPainter(
      text: TextSpan(
        text: pct,
        style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - tp.size.center(Offset.zero));
  }

  @override
  bool shouldRepaint(RingPainter old) => old.t != t;
}
