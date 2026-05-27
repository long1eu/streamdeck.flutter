import 'dart:async';

import 'package:flutter/material.dart';
import 'package:long1eu/src/desk/data/client.dart';
import 'package:long1eu/src/desk/data/models/desk_settings.dart';
import 'package:long1eu/src/desk/widgets/desk_display.dart';
import 'package:long1eu/src/desk/widgets/desk_editing.dart';
import 'package:long1eu/src/desk/widgets/desk_mode.dart';
import 'package:long1eu/src/desk/widgets/desk_saved.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const haWsUrl = 'ws://192.168.0.231:8123/api/websocket';
const haToken =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJlMTYzMjA5Y2E4Njk0OTBjYTk5MDNlYTliOWYxMzdjNCIsImlhdCI6MTc2MjMyNjA0MSwiZXhwIjoyMDc3Njg2MDQxfQ.ZAkpS8LPgInRSUKW76GIoNTDt3qIjuUJ-xAGUj72864';
const heightEntity = 'sensor.desk_controller_height';
const targetEntity = 'number.desk_controller_target_height';
const sitButton = 'button.desk_controller_sit';
const standButton = 'button.desk_controller_stand';
const sittingHeight = 'number.desk_controller_sitting_height';
const standingHeight = 'number.desk_controller_standing_height';

HaosClient? _haInstance;

HaosClient get ha => _haInstance ??= HaosClient(url: haWsUrl, token: haToken);

enum DeskDisplayMode { display, sit, stand }

class DeskHeightAction extends StatefulWidget {
  const DeskHeightAction({super.key});

  @override
  State<DeskHeightAction> createState() => _DeskHeightActionState();
}

class _DeskHeightActionState extends State<DeskHeightAction>
    with StreamDeckMixin {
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
            _settings = _settings.copyWith(
              target: (_settings.target + payload.ticks).clamp(67, 130),
            );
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
        final targetH = next == DeskDisplayMode.sit
            ? _settings.sitHeight
            : _settings.standHeight;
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

  Widget _encoderUI(Color color) {
    final height = _settings.height;
    if (height == null) {
      return const Text(
        '--',
        style: TextStyle(color: Colors.white38, fontSize: 28),
      );
    }
    if (_mode != DeskDisplayMode.display) {
      return DeskMode.encoder(mode: _mode, settings: _settings);
    }
    if (_isEditing) {
      return DeskEditingDisplay(settings: _settings, color: color);
    }
    if (_showSaved) {
      return DeskSavedDisplay(target: _settings.target, color: color);
    }
    return DeskDisplayNow(settings: _settings, color: color);
  }

  Widget _keypadUI(Color color) {
    final height = _settings.height;
    if (height == null) {
      return const Text(
        '--',
        style: TextStyle(color: Colors.white38, fontSize: 36),
      );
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
    final color = Colors.teal;
    return StreamDeckAction(
      builder: (context) {
        final isEncoder =
            StreamDeck.actionOf(context)?.payload.controller ==
            ActionType.encoder;
        return ColoredBox(
          color: Colors.black,
          child: Center(
            child: isEncoder ? _encoderUI(color) : _keypadUI(color),
          ),
        );
      },
    );
  }
}
