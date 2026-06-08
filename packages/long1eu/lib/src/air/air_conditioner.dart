import 'dart:async';

import 'package:flutter/material.dart';
import 'package:long1eu/src/air/data/ac_logic.dart';
import 'package:long1eu/src/air/data/models/ac_settings.dart';
import 'package:long1eu/src/air/widgets/ac_power_key.dart';
import 'package:long1eu/src/air/widgets/ac_status.dart';
import 'package:long1eu/src/ha/connection.dart';
import 'package:long1eu/src/ha/models/entity.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const acEntity = 'climate.air_contidioner';
const roomTempEntity = 'sensor.living_room_living_room_temperature_temperature';

const _commitDelay = Duration(milliseconds: 900);
const _focusResetDelay = Duration(seconds: 2);

/// Controls the Home Assistant air conditioner. The encoder drives a
/// focus-cycle (push switches temp/mode/fan, rotate edits the focused field,
/// touch toggles power); a key version is a plain power toggle.
class AirConditionerAction extends StatefulWidget {
  const AirConditionerAction({super.key});

  @override
  State<AirConditionerAction> createState() => _AirConditionerActionState();
}

class _AirConditionerActionState extends State<AirConditionerAction> with StreamDeckMixin {
  final CompositeSubscription _sub = CompositeSubscription();

  AcSettings _settings = const AcSettings();
  AcCapabilities _caps = AcCapabilities.fallback;
  AcFocus _focus = AcFocus.temp;
  bool _editing = false;
  bool _haReady = false;
  bool _initialized = false;

  AcFocus? _pendingField;
  Timer? _commitTimer;
  Timer? _focusResetTimer;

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

    client.eventsFor().takeWhile((_) => mounted).listen(_onSdEvent).addTo(_sub);

    await ha.connect();
    if (!mounted) return;
    _haReady = true;
    _updateFromHa();

    ha
        .subscribeEvents('state_changed', ids: [acEntity, roomTempEntity])
        .takeWhile((_) => mounted)
        .listen((_) => _updateFromHa())
        .addTo(_sub);
  }

  // --- Home Assistant → UI -----------------------------------------------

  void _updateFromHa() {
    final entity = ha.state(acEntity);
    if (entity == null) return;
    final hvacMode = entity.state;
    // Prefer the dedicated room sensor; fall back to the AC's own reading.
    final current = ha.state(roomTempEntity)?.numericState ?? _attr(entity, 'current_temperature');
    final target = _attr(entity, 'temperature');
    final fan = entity.attributes['fan_mode'] as String?;

    setState(() {
      _caps = AcCapabilities.fromAttributes(entity.attributes);
      // Don't fight the user mid-edit: only the read-only sensor syncs then.
      if (_editing || _pendingField != null) {
        _settings = _settings.copyWith(currentTemp: current ?? _settings.currentTemp);
      } else {
        _settings = _settings.copyWith(
          currentTemp: current ?? _settings.currentTemp,
          targetTemp: target ?? _settings.targetTemp,
          hvacMode: hvacMode,
          fan: fan ?? _settings.fan,
          lastActiveMode: hvacMode != 'off' ? hvacMode : _settings.lastActiveMode,
        );
      }
    });
    client.setSettings(settings: _settings);
  }

  double? _attr(Entity e, String key) {
    final value = e.attributes[key];
    return value is num ? value.toDouble() : null;
  }

  // --- Stream Deck → AC --------------------------------------------------

  void _onSdEvent(CommonReceivedEvent event) {
    switch (event) {
      case DidReceiveSettingsEvent(:final payload):
        if (payload.settings.isNotEmpty) {
          final incoming = AcSettings.fromJson(payload.settings);
          setState(() => _settings = _haReady ? _settings.copyWith(style: incoming.style) : incoming);
        }
      case DialRotateEvent(:final payload):
        _edit(payload.ticks);
      case DialDownEvent():
        _flushCommit();
        setState(() {
          _focus = _focus.next;
          _editing = true;
        });
        _scheduleFocusReset();
      case TouchTapEvent(:final payload):
        // The power control sits on the left of the strip; ignore taps on the
        // right half (the temperature readout).
        final x = payload.tapPos.isNotEmpty ? payload.tapPos.first : 0;
        if (x < layout.touchWidth / 2) _togglePower();
      case KeyDownEvent():
        _togglePower();
      default:
        break;
    }
  }

  void _edit(int ticks) {
    setState(() {
      switch (_focus) {
        case AcFocus.temp:
          _settings = _settings.copyWith(targetTemp: stepTemp(_settings.targetTemp, ticks, _caps));
        case AcFocus.mode:
          final mode = cycleMode(_settings, ticks, _caps);
          _settings = _settings.copyWith(hvacMode: mode, lastActiveMode: mode);
        case AcFocus.fan:
          _settings = _settings.copyWith(fan: cycleOption(_caps.fanModes, _settings.fan, ticks));
      }
      _editing = true;
    });
    _pendingField = _focus;
    _scheduleCommit();
    _scheduleFocusReset();
  }

  void _togglePower() {
    _flushCommit();
    final mode = togglePower(_settings, _caps);
    setState(() {
      _settings = _settings.copyWith(
        hvacMode: mode,
        lastActiveMode: mode != 'off' ? mode : _settings.lastActiveMode,
      );
      _editing = false;
      _focus = AcFocus.temp;
    });
    _focusResetTimer?.cancel();
    ha.callService(domain: 'climate', service: 'set_hvac_mode', entityId: acEntity, data: {'hvac_mode': mode});
    client.setSettings(settings: _settings);
  }

  // --- Commit (debounced) ------------------------------------------------

  void _scheduleCommit() {
    _commitTimer?.cancel();
    _commitTimer = Timer(_commitDelay, _commit);
  }

  void _flushCommit() {
    _commitTimer?.cancel();
    if (_pendingField != null) _commit();
  }

  void _commit() {
    final field = _pendingField;
    if (field == null) return;
    _pendingField = null;
    switch (field) {
      case AcFocus.temp:
        ha.callService(domain: 'climate', service: 'set_temperature', entityId: acEntity, data: {'temperature': _settings.targetTemp});
      case AcFocus.mode:
        ha.callService(domain: 'climate', service: 'set_hvac_mode', entityId: acEntity, data: {'hvac_mode': _settings.hvacMode});
      case AcFocus.fan:
        ha.callService(domain: 'climate', service: 'set_fan_mode', entityId: acEntity, data: {'fan_mode': _settings.fan});
    }
    client.setSettings(settings: _settings);
  }

  void _scheduleFocusReset() {
    _focusResetTimer?.cancel();
    _focusResetTimer = Timer(_focusResetDelay, () {
      if (!mounted) return;
      setState(() {
        _editing = false;
        _focus = AcFocus.temp;
      });
    });
  }

  @override
  void dispose() {
    _sub.cancel();
    _commitTimer?.cancel();
    _focusResetTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      builder: (context) {
        final isEncoder = StreamDeck.actionOf(context)?.payload.controller == ActionType.encoder;
        return isEncoder
            ? AcStatus(settings: _settings, focus: _focus, editing: _editing)
            : AcPowerKey(settings: _settings);
      },
    );
  }
}
