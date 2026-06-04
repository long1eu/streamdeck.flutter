import 'package:flutter/material.dart';

class _Star {
  const _Star(this.nx, this.ny, this.radius, this.layer);
  final double nx; // normalized x in [0,1)
  final double ny; // normalized y in [0,1)
  final double radius; // world px
  final int layer; // 0 far … 2 near
}

/// Deterministic star field (seeded LCG) computed once, so every tile agrees
/// on the same positions and the slices line up across the whole device.
final List<_Star> _stars = _generate(180);

List<_Star> _generate(int n) {
  var seed = 0x9E3779B1;
  double rnd() {
    seed = (seed * 1103515245 + 12345) & 0x7fffffff;
    return seed / 0x7fffffff;
  }

  return List.generate(n, (i) {
    final layer = i % 3;
    return _Star(rnd(), rnd(), 0.6 + layer * 1.0, layer);
  });
}

/// A parallax star field scrolling across the whole device. Nearer layers are
/// bigger, brighter and scroll faster. Painted in world space so each tile's
/// slice is part of one continuous panning field. Use with `PanoramaAction`.
class StarfieldPainter extends CustomPainter {
  StarfieldPainter({required this.tileRect, required this.worldSize, required this.ms});

  final Rect tileRect;
  final Size worldSize;
  final double ms;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF05060A)); // deep space (tile-local)
    canvas.scale(size.width / tileRect.width, size.height / tileRect.height);
    canvas.translate(-tileRect.left, -tileRect.top); // tile's world window

    final w = worldSize.width;
    final h = worldSize.height;
    final t = ms / 1000.0;
    final paint = Paint();

    for (final s in _stars) {
      final speed = 0.02 + s.layer * 0.05; // cycles/sec — parallax
      final nx = ((s.nx - t * speed) % 1.0 + 1.0) % 1.0; // scroll left, wrap
      final brightness = 0.35 + s.layer * 0.3;
      paint.color = Colors.white.withValues(alpha: brightness);
      canvas.drawCircle(Offset(nx * w, s.ny * h), s.radius, paint);
    }
  }

  @override
  bool shouldRepaint(StarfieldPainter old) => old.ms != ms || old.tileRect != tileRect || old.worldSize != worldSize;
}
