import 'dart:async';

import 'package:flutter/material.dart';
import 'package:long1eu/src/animation/painters.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

/// One selectable animation: a stable [id] (the value stored in settings), a
/// human [name] (shown in the property inspector), and the [painter] factory.
typedef AnimationOption = ({String id, String name, CustomPainter Function(double t) painter});

/// The full catalog the property inspector picks from. The first entry is the
/// default when no `animation` setting is present.
const List<AnimationOption> kAnimations = [
  (id: 'wave', name: 'Wave', painter: WavePainter.new),
  (id: 'pulse', name: 'Pulse', painter: PulsePainter.new),
  (id: 'orbit', name: 'Orbit', painter: OrbitPainter.new),
  (id: 'bars', name: 'Bars', painter: BarsPainter.new),
  (id: 'spiral', name: 'Spiral', painter: SpiralPainter.new),
  (id: 'bounce', name: 'Bounce', painter: BouncePainter.new),
  (id: 'starburst', name: 'Starburst', painter: StarburstPainter.new),
  (id: 'comet', name: 'Comet', painter: CometPainter.new),
  (id: 'ring', name: 'Ring', painter: RingPainter.new),
];

/// `speed = 1.0` loops in this many milliseconds; higher speed loops faster.
const int _baseDurationMs = 2000;

/// A single animated action whose style and speed are chosen in the Stream Deck
/// property inspector (`res/ui/animation.html`). Reads the `animation` (id) and
/// `speed` (multiplier) settings and repaints the matching painter every frame,
/// retargeting the loop duration live when speed changes.
class AnimationAction extends StatefulWidget {
  const AnimationAction({super.key});

  @override
  State<AnimationAction> createState() => _AnimationActionState();
}

class _AnimationActionState extends State<AnimationAction> with SingleTickerProviderStateMixin, StreamDeckMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: _baseDurationMs),
  )..repeat();

  AnimationOption _option = kAnimations.first;
  double _speed = 1.0;
  StreamSubscription<CommonReceivedEvent>? _sub;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_sub == null) {
      _sub = client.eventsFor().listen(_onEvent);
      client.getSettings();
    }
  }

  void _onEvent(CommonReceivedEvent event) {
    switch (event) {
      case DidReceiveSettingsEvent(:final payload):
        _applySettings(payload.settings);
      case DialRotateEvent(:final payload):
        _adjustSpeed(payload.ticks);
      case DialDownEvent():
        _cycleAnimation();
      case TouchTapEvent():
        _cycleAnimation();
      case KeyDownEvent():
        _cycleAnimation();
      default:
        break;
    }
  }

  void _adjustSpeed(int ticks) {
    final newSpeed = (_speed + ticks * 0.1).clamp(0.25, 4.0);
    if (newSpeed == _speed) return;
    setState(() {
      _speed = newSpeed;
    });
    _retarget();
    _persistSettings();
  }

  void _cycleAnimation() {
    final nextIndex = (kAnimations.indexOf(_option) + 1) % kAnimations.length;
    final next = kAnimations[nextIndex];
    setState(() {
      _option = next;
    });
    _persistSettings();
  }

  void _persistSettings() {
    client.setSettings(settings: {
      'animation': _option.id,
      'speed': _speed,
    });
  }

  void _applySettings(Map<String, dynamic> settings) {
    final id = settings['animation'];
    final option = kAnimations.firstWhere((a) => a.id == id, orElse: () => kAnimations.first);

    final rawSpeed = settings['speed'];
    final speed = (rawSpeed is num ? rawSpeed.toDouble() : double.tryParse('$rawSpeed') ?? 1.0).clamp(0.25, 4.0);

    if (option == _option && speed == _speed) return;
    setState(() {
      _option = option;
      _speed = speed;
    });
    _retarget();
  }

  void _retarget() {
    _controller
      ..stop()
      ..duration = Duration(milliseconds: (_baseDurationMs / _speed).round())
      ..repeat();
  }

  @override
  void dispose() {
    _sub?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      builder: (context) => AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => CustomPaint(
          size: Size.infinite,
          painter: _option.painter(_controller.value),
        ),
      ),
    );
  }
}
