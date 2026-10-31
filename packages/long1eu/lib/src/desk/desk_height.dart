import 'dart:async';

import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart' as lg;
import 'package:long1eu/src/desk/data/models/desk_settings.dart';
import 'package:long1eu/src/desk/widgets/desk_display.dart';
import 'package:long1eu/src/ha/connection.dart';
import 'package:long1eu/src/ha/client.dart';
import 'package:long1eu/src/widgets/liquid_glass.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const heightEntity = 'sensor.desk_controller_height';
const targetEntity = 'number.desk_controller_target_height';
const sitButton = 'button.desk_controller_sit';
const standButton = 'button.desk_controller_stand';
const sittingHeight = 'number.desk_controller_sitting_height';
const standingHeight = 'number.desk_controller_standing_height';

class DeskHeightAction extends StatefulWidget {
  const DeskHeightAction({super.key});

  @override
  State<DeskHeightAction> createState() => _DeskHeightActionState();
}

class _DeskHeightActionState extends State<DeskHeightAction> with StreamDeckMixin {
  final CompositeSubscription _sub = CompositeSubscription();

  DeskSettings _settings = const DeskSettings();
  bool _haReady = false;
  bool _isEditing = false;
  bool _showSaved = false;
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

    // Listen to global settings changes.
    client.plugin.events
        .whereType<DidReceiveGlobalSettingsEvent>()
        .takeWhile((_) => mounted)
        .listen((event) {
          final settings = event.settings;
          final url = settings['haUrl'] as String?;
          final token = settings['haToken'] as String?;
          if (url != null && token != null) {
            ha.updateCredentials(url, token);
          }
        })
        .addTo(_sub);

    // Request global settings and wait for them to load.
    try {
      final globalSettingsEvent = await client.plugin.getGlobalSettings().timeout(const Duration(seconds: 1));
      final settings = globalSettingsEvent.settings;
      final url = settings['haUrl'] as String?;
      final token = settings['haToken'] as String?;
      if (url != null && token != null) {
        ha.updateCredentials(url, token);
      }
    } on Exception catch (_) {
      // Timeout or error: proceed with hardcoded fallback.
    }

    client.events.takeWhile((_) => mounted).listen(_onSdEvent).addTo(_sub);

    // Listen to connection changes.
    ha.connection
        .takeWhile((_) => mounted)
        .listen((state) {
          if (state == HaosConnectionState.ready) {
            _updateFromHa();
          }
        })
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
        target: _isEditing ? _settings.target : (t ?? _settings.target),
        sitHeight: sit ?? _settings.sitHeight,
        standHeight: stand ?? _settings.standHeight,
      );
    });
    client.setSettings(settings: _settings.toJson());
  }

  void _onSdEvent(ActionEvent event) {
    switch (event) {
      case DidReceiveSettingsEvent(:final payload):
        if (!_haReady && payload.settings.isNotEmpty) {
          setState(() {
            _settings = DeskSettings.fromJson(payload.settings);
          });
        }
      case DialRotateEvent(:final payload):
        setState(() {
          final baseTarget = _isEditing ? _settings.target : (_settings.height ?? _settings.target);
          _settings = _settings.copyWith(target: (baseTarget + payload.ticks).clamp(67, 130));
          _isEditing = true;
        });
      case DialDownEvent():
        _moveDesk();
      case TouchTapEvent(:final payload):
        final x = payload.tapPos.isNotEmpty ? payload.tapPos.first : 0;
        if (x < layout.touchWidth / 2) {
          _triggerPreset(isSit: true);
        } else {
          _triggerPreset(isSit: false);
        }
      case KeyDownEvent():
        final currentHeight = _settings.height ?? _settings.sitHeight;
        final isCloserToSit = (currentHeight - _settings.sitHeight).abs() < (currentHeight - _settings.standHeight).abs();
        _triggerPreset(isSit: !isCloserToSit);
      default:
        break;
    }
  }

  void _triggerPreset({required bool isSit}) {
    final targetH = isSit ? _settings.sitHeight : _settings.standHeight;
    ha.pressButton(isSit ? sitButton : standButton);
    setState(() {
      _isEditing = false;
      _showSaved = _settings.height == null || (_settings.height! - targetH).abs() > 0.5;
      _settings = _settings.copyWith(target: targetH);
    });
    _savedTimer?.cancel();
    _savedTimer = Timer(const Duration(milliseconds: 1500), () {
      if (mounted) setState(() => _showSaved = false);
    });
  }

  void _moveDesk() {
    final target = _settings.target;
    ha.setValue(targetEntity, value: target);

    final moved = _settings.height == null || (target - _settings.height!).abs() > 0.5;
    setState(() {
      _isEditing = false;
      _showSaved = moved;
    });
    if (moved) {
      _savedTimer?.cancel();
      _savedTimer = Timer(const Duration(milliseconds: 1500), () {
        if (mounted) setState(() => _showSaved = false);
      });
    }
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

    final Widget left;
    final Widget right;

    if (_isEditing) {
      left = FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '${_settings.target.toStringAsFixed(0)} cm',
          style: TextStyle(
            color: color,
            fontSize: 24,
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
            fontSize: 24,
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
            fontSize: 24,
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
          // Two white corner glows, matching the Figma "Tile" component
          // (top-left + bottom-right radial white over the near-black base).
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(-0.6, -0.4),
                radius: 1.2,
                colors: [Colors.white.withValues(alpha: style.bgGlow * 0.5), Colors.transparent],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.85, 0.95),
                radius: 1.1,
                colors: [Colors.white.withValues(alpha: style.bgGlow * 0.5), Colors.transparent],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(style.margin),
            child: lg.LiquidGlassLayer(
              settings: style.settings,
              child: Row(
                children: [
                  _cell(left, style, alignment: Alignment.centerLeft),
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

  Widget _cell(Widget child, GlassStyle style, {Alignment alignment = Alignment.center}) => Expanded(
    child: lg.LiquidGlass(
      shape: lg.LiquidRoundedSuperellipse(borderRadius: style.radius),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Align(alignment: alignment, child: child),
      ),
    ),
  );

  Widget _keypadUI(Color color) {
    final height = _settings.height;
    final theme = Theme.of(context);
    if (height == null) {
      return Text('--', style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.38), fontSize: 36));
    }
    return DeskDisplayNow(settings: _settings, color: color);
  }

  @override
  void dispose() {
    _sub.cancel();
    _savedTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const color = Color(0xFF30D158); // green
    final style = defaultGlassStyle;
    return StreamDeckAction(
      builder: (context) {
        final isEncoder = StreamDeck.actionOf(context)?.payload.controller == Controller.encoder;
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

