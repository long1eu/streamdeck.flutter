import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

/// Reusable continuously-animating action: drives an [AnimationController] and
/// repaints [painter] with the current `[0,1)` phase every frame. Useful as a
/// headless-animation demo/diagnostic.
class AnimatedAction extends StatefulWidget {
  const AnimatedAction({super.key, required this.painter, this.duration = const Duration(seconds: 2)});

  final CustomPainter Function(double t) painter;
  final Duration duration;

  @override
  State<AnimatedAction> createState() => _AnimatedActionState();
}

class _AnimatedActionState extends State<AnimatedAction> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: widget.duration)..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      builder: (context) => AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => CustomPaint(painter: widget.painter(_controller.value)),
      ),
    );
  }
}
