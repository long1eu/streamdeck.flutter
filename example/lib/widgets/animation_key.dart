import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/widgets/animations/bounce_animation.dart';
import 'package:streamdeck_flutter_example/widgets/animations/meteor_animation.dart';
import 'package:streamdeck_flutter_example/widgets/animations/pendulum_animation.dart';
import 'package:streamdeck_flutter_example/widgets/animations/pulse_animation.dart';
import 'package:streamdeck_flutter_example/widgets/animations/ripple_animation.dart';
import 'package:streamdeck_flutter_example/widgets/animations/spiral_animation.dart';
import 'package:streamdeck_flutter_example/widgets/animations/wave_animation.dart';
import 'package:streamdeck_flutter_example/widgets/demo_animation_key.dart';

/// All available animation types.
/// The first 4 (pulse, wave, bounce, spiral) are editable (color + speed).
/// The last 3 (ripple, meteor, pendulum) plus the original orb are fixed.
enum AnimationType { pulse, wave, bounce, spiral, ripple, meteor, pendulum, orb }

Color parseHex(String hex, Color fallback) {
  final h = hex.replaceFirst('#', '');
  final v = int.tryParse(h, radix: 16);
  if (v == null) return fallback;
  return h.length == 6 ? Color(0xFF000000 | v) : Color(v);
}

class AnimationKey extends StatefulWidget {
  const AnimationKey({super.key, required this.defaultColor});

  final Color defaultColor;

  @override
  State<AnimationKey> createState() => _AnimationKeyState();
}

class _AnimationKeyState extends State<AnimationKey> {
  late AnimationType _type;
  late Color _color;
  late double _speed;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _applySettings(StreamDeck.actionOf(context)!);
    }
  }

  void _applySettings(ActionInfo action) {
    final typeName = action.setting<String>('animation', 'orb')!;
    _type = AnimationType.values.firstWhere((t) => t.name == typeName, orElse: () => AnimationType.orb);
    final hex = action.setting<String>('color');
    _color = hex != null ? parseHex(hex, widget.defaultColor) : widget.defaultColor;
    _speed = action.setting<num>('speed', 1.0)!.toDouble();
  }

  void _onSettings(Map<String, dynamic> settings) {
    final action = StreamDeck.actionOf(context)!;
    setState(() => _applySettings(action.copyWith(settings: settings)));
  }

  void _cycleAnimation() {
    final nextIndex = (_type.index + 1) % AnimationType.values.length;
    final next = AnimationType.values[nextIndex];
    setState(() => _type = next);
    _persistSettings();
  }

  void _onDialRotate(int ticks) {
    final newSpeed = (_speed + ticks * 0.1).clamp(0.2, 5.0);
    setState(() => _speed = newSpeed);
    _persistSettings();
  }

  void _persistSettings() {
    final client = StreamDeck.clientOf(context);
    final ctx = StreamDeck.actionOf(context)!.context;
    client.setSettings(
      context: ctx,
      settings: {
        'animation': _type.name,
        'color': '#${_color.toARGB32().toRadixString(16).substring(2)}',
        'speed': _speed,
      },
    );
  }

  Widget _buildAnimation() {
    switch (_type) {
      case AnimationType.pulse:
        return PulseAnimation(color: _color, speed: _speed);
      case AnimationType.wave:
        return WaveAnimation(color: _color, speed: _speed);
      case AnimationType.bounce:
        return BounceAnimation(color: _color, speed: _speed);
      case AnimationType.spiral:
        return SpiralAnimation(color: _color, speed: _speed);
      case AnimationType.ripple:
        return RippleAnimation(color: _color);
      case AnimationType.meteor:
        return MeteorAnimation(color: _color);
      case AnimationType.pendulum:
        return PendulumAnimation(color: _color);
      case AnimationType.orb:
        return DemoAnimationKey(color: _color);
    }
  }

  @override
  Widget build(BuildContext context) {
    final anim = Container(color: Colors.black, child: _buildAnimation());
    return StreamDeckAction(
      onSettings: _onSettings,
      onKeyDown: _cycleAnimation,
      onDialDown: _cycleAnimation,
      onTouchTap: (_) => _cycleAnimation(),
      onDialRotate: _onDialRotate,
      keypadChild: anim,
      encoderChild: anim,
    );
  }
}
