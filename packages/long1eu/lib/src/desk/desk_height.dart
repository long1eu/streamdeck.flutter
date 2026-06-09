import 'dart:async';

import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart' as lg;
import 'package:long1eu/src/desk/data/models/desk_settings.dart';
import 'package:long1eu/src/desk/widgets/desk_display.dart';
import 'package:long1eu/src/desk/widgets/desk_mode.dart';
import 'package:long1eu/src/ha/connection.dart';
import 'package:long1eu/src/widgets/liquid_glass.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const heightEntity = 'sensor.desk_controller_height';
const targetEntity = 'number.desk_controller_target_height';
const sitButton = 'button.desk_controller_sit';
const standButton = 'button.desk_controller_stand';
const sittingHeight = 'number.desk_controller_sitting_height';
const standingHeight = 'number.desk_controller_standing_height';

enum DeskDisplayMode { display, sit, stand }

class DeskHeightAction extends StatefulWidget {
  const DeskHeightAction({super.key});

  @override
  State<DeskHeightAction> createState() => _DeskHeightActionState();
}

class _DeskHeightActionState extends State<DeskHeightAction> with StreamDeckMixin {
  final CompositeSubscription _sub = CompositeSubscription();

  DeskSettings _settings = const DeskSettings();
  bool _haReady = false;
  DeskDisplayMode _mode = DeskDisplayMode.display;
  bool _isEditing = false;
  bool _showSaved = false;
  Timer? _resetTimer;
  Timer? _savedTimer;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _init();
    }
  }

  Future<void> _init() async {
    client.getSettings();

    client //
        .eventsFor()
        .takeWhile((_) => mounted)
        .listen(_onSdEvent)
        .addTo(_sub);

    await ha.connect();

    if (mounted) {
      _haReady = true;
      _updateFromHa();
    }

    final ids = [heightEntity, targetEntity, sittingHeight, standingHeight];
    ha
        .subscribeEvents('state_changed', ids: ids) //
        .takeWhile((_) => mounted)
        .listen((_) => _updateFromHa())
        .addTo(_sub);
  }

  void _updateFromHa() {
    final h = ha.state(heightEntity)?.numericState;
    final t = ha.state(targetEntity)?.numericState;
    final sit = ha.state(sittingHeight)?.numericState;
    final stand = ha.state(standingHeight)?.numericState;
    setState(() {
      _settings = _settings.copyWith(
        height: h ?? _settings.height,
        target: t ?? _settings.target,
        sitHeight: sit ?? _settings.sitHeight,
        standHeight: stand ?? _settings.standHeight,
      );
    });
    client.setSettings(settings: _settings);
  }

  void _onSdEvent(CommonReceivedEvent event) {
    switch (event) {
      case DidReceiveSettingsEvent(:final payload):
        if (!_haReady && payload.settings.isNotEmpty) {
          setState(() {
            _settings = DeskSettings.fromJson(payload.settings);
          });
        }
      case DialRotateEvent(:final payload):
        if (!_isEditing) {
          setState(() {
            if (_settings.height != null) {
              _settings = _settings.copyWith(target: _settings.height!);
            }
            _isEditing = true;
          });
        } else {
          setState(() {
            _settings = _settings.copyWith(target: (_settings.target + payload.ticks).clamp(67, 130));
          });
        }
        _scheduleReset();
      case DialDownEvent():
      case TouchTapEvent():
        if (_isEditing) {
          _moveDesk(savePreset: true);
        } else {
          _cycleMode();
        }
      case KeyDownEvent():
        _cycleMode();
      default:
        break;
    }
  }

  void _cycleMode() {
    _resetTimer?.cancel();
    final next = switch (_mode) {
      DeskDisplayMode.display => DeskDisplayMode.sit,
      DeskDisplayMode.sit => DeskDisplayMode.stand,
      DeskDisplayMode.stand => DeskDisplayMode.display,
    };
    _savedTimer?.cancel();
    setState(() {
      _showSaved = false;
      _mode = next;
    });
    if (next != DeskDisplayMode.display) {
      _resetTimer = Timer(const Duration(seconds: 3), () {
        if (!mounted) return;
        final targetH = next == DeskDisplayMode.sit ? _settings.sitHeight : _settings.standHeight;
        ha.pressButton(next == DeskDisplayMode.stand ? standButton : sitButton);
        setState(() {
          _showSaved = _settings.target != targetH;
          _settings = _settings.copyWith(target: targetH);
          _mode = DeskDisplayMode.display;
        });
        _savedTimer = Timer(const Duration(seconds: 1), () {
          if (mounted) setState(() => _showSaved = false);
        });
      });
    }
  }

  void _moveDesk({bool savePreset = false}) {
    _resetTimer?.cancel();

    final target = _settings.target;
    if (savePreset) {
      final distToSit = (target - _settings.sitHeight).abs();
      final distToStand = (target - _settings.standHeight).abs();
      if (distToSit <= distToStand) {
        ha.setValue(sittingHeight, value: target);
        ha.pressButton(sitButton);
        client.setSettings(settings: _settings.copyWith(sitHeight: target));
      } else {
        ha.setValue(standingHeight, value: target);
        ha.pressButton(standButton);
        client.setSettings(settings: _settings.copyWith(standHeight: target));
      }
    } else {
      ha.setValue(targetEntity, value: target);
    }

    final moved = _settings.height == null || target != _settings.height;
    setState(() {
      _isEditing = false;
      _showSaved = moved;
    });
    if (moved) {
      _savedTimer = Timer(const Duration(seconds: 1), () {
        if (mounted) setState(() => _showSaved = false);
      });
    }
  }

  void _scheduleReset() {
    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _isEditing) _moveDesk();
    });
  }

  Widget _encoderUI(Color color, GlassStyle style) {
    final height = _settings.height;
    final theme = Theme.of(context);

    if (height == null) {
      return LiquidGlass(
        style: style,
        accent: color,
        glow: Color.lerp(color, Colors.black, 0.5)!,
        child: Center(
          child: Text(
            '--',
            style: TextStyle(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.38),
              fontSize: 28,
            ),
          ),
        ),
      );
    }

    final glow = Color.lerp(color, Colors.black, 0.5)!;
    final Widget left;
    final Widget right;

    if (_mode != DeskDisplayMode.display) {
      final isSit = _mode == DeskDisplayMode.sit;
      final modeColor = isSit ? const Color(0xFF4FC3F7) : const Color(0xFFFF7043);
      final double targetHeight = isSit ? _settings.sitHeight : _settings.standHeight;

      left = FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '${targetHeight.toStringAsFixed(0)} cm',
          style: TextStyle(
            color: modeColor,
            fontSize: 30,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
      );

      right = _PresetBadge(
        label: isSit ? 'SIT' : 'STAND',
        color: modeColor,
        isSit: isSit,
      );
    } else if (_isEditing) {
      left = FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '${_settings.target.toStringAsFixed(0)} cm',
          style: TextStyle(
            color: color,
            fontSize: 30,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
      );

      right = const _PresetBadge(
        label: 'SET',
        color: Color(0xFF30D158),
        isSit: null,
      );
    } else if (_showSaved) {
      left = FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '${_settings.target.toStringAsFixed(0)} cm',
          style: TextStyle(
            color: color,
            fontSize: 30,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
      );

      right = const _PresetBadge(
        label: 'MOVING',
        color: Color(0xFF30D158),
        isSit: null,
      );
    } else {
      left = FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '${height.toStringAsFixed(0)} cm',
          style: TextStyle(
            color: color,
            fontSize: 30,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
      );

      final isSitCloser = (height - _settings.sitHeight).abs() < (height - _settings.standHeight).abs();
      final isExact = (height - (isSitCloser ? _settings.sitHeight : _settings.standHeight)).abs() < 0.5;
      final badgeColor = isSitCloser ? const Color(0xFF4FC3F7) : const Color(0xFFFF7043);
      final badgeLabel = isSitCloser ? 'SIT' : 'STAND';

      right = _PresetBadge(
        label: badgeLabel,
        color: badgeColor,
        isSit: isSitCloser,
        dimmed: !isExact,
      );
    }

    return DecoratedBox(
      decoration: const BoxDecoration(color: Color(0xFF05070B)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(-0.6, -0.4),
                radius: 1.2,
                colors: [glow.withValues(alpha: style.bgGlow * 0.5), Colors.transparent],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(style.margin),
            child: lg.LiquidGlassLayer(
              settings: style.settings,
              child: Row(
                children: [
                  _cell(left, style),
                  const SizedBox(width: 8),
                  _cell(right, style),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cell(Widget child, GlassStyle style) => Expanded(
    child: lg.LiquidGlass(
      shape: lg.LiquidRoundedSuperellipse(borderRadius: style.radius),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Center(child: child),
      ),
    ),
  );

  Widget _keypadUI(Color color) {
    final height = _settings.height;
    final theme = Theme.of(context);
    if (height == null) {
      return Text('--', style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.38), fontSize: 36));
    }
    if (_mode == DeskDisplayMode.sit || _mode == DeskDisplayMode.stand) {
      return DeskMode.keypad(mode: _mode, settings: _settings);
    }
    return DeskDisplayNow(settings: _settings, color: color);
  }

  @override
  void dispose() {
    _sub.cancel();
    _resetTimer?.cancel();
    _savedTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const color = Color(0xFF30D158); // green
    final style = defaultGlassStyle;
    return StreamDeckAction(
      builder: (context) {
        final isEncoder = StreamDeck.actionOf(context)?.payload.controller == ActionType.encoder;
        if (isEncoder) {
          return _encoderUI(color, style);
        } else {
          return LiquidGlass(
            style: style,
            accent: color,
            glow: Color.lerp(color, Colors.black, 0.5)!,
            child: Center(child: _keypadUI(color)),
          );
        }
      },
    );
  }
}

class _PresetBadge extends StatelessWidget {
  const _PresetBadge({
    required this.label,
    required this.color,
    required this.isSit,
    this.dimmed = false,
  });

  final String label;
  final Color color;
  final bool? isSit;
  final bool dimmed;

  @override
  Widget build(BuildContext context) {
    final badgeColor = dimmed ? color.withValues(alpha: 0.5) : color;
    final prefix = isSit == null
        ? ''
        : isSit!
            ? '↓ '
            : '↑ ';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: badgeColor.withValues(alpha: 0.5), width: 1.2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '$prefix$label',
          style: TextStyle(
            color: badgeColor,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }
}

