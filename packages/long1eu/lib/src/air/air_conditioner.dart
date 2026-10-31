import 'dart:async';

import 'package:flutter/material.dart';
import 'package:long1eu/src/air/data/ac_logic.dart';
import 'package:long1eu/src/air/data/models/ac_settings.dart';
import 'package:long1eu/src/air/widgets/ac_power_key.dart';
import 'package:long1eu/src/air/widgets/ac_status.dart';
import 'package:long1eu/src/ha/connection.dart';
import 'package:long1eu/src/ha/client.dart';
import 'package:long1eu/src/ha/models/entity.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const acEntity = 'climate.air_contidioner';
const roomTempEntity = 'sensor.living_room_living_room_temperature_temperature';

const _commitDelay = Duration(milliseconds: 900);

/// Controls the Home Assistant air conditioner. The encoder has split direct controls:
/// - Rotate Dial: always adjusts target temperature.
/// - Push Dial: cycles fan speed.
/// - Touchscreen Tap: Left half toggles power; Right half cycles HVAC modes.
/// - Keypad Key: toggles power.
class AirConditionerAction extends StatefulWidget {
  const AirConditionerAction({super.key});

  @override
  State<AirConditionerAction> createState() => _AirConditionerActionState();
}

class _AirConditionerActionState extends State<AirConditionerAction> with StreamDeckMixin {
  final CompositeSubscription _sub = CompositeSubscription();

  AcSettings _settings = const AcSettings();
  AcCapabilities _caps = AcCapabilities.fallback;
  bool _haReady = false;
  bool _initialized = false;

  Timer? _commitTimer;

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

    // Listen to connection changes to update state when ready.
    ha.connection
        .takeWhile((_) => mounted)
        .listen((state) {
          if (state == HaosConnectionState.ready) {
            _updateFromHa();
          }
        })
        .addTo(_sub);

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
      
      final isRotatingTemp = _commitTimer?.isActive == true;

      _settings = _settings.copyWith(
        currentTemp: current ?? _settings.currentTemp,
        targetTemp: isRotatingTemp ? _settings.targetTemp : (target ?? _settings.targetTemp),
        hvacMode: hvacMode,
        fan: fan ?? _settings.fan,
        lastActiveMode: hvacMode != 'off' ? hvacMode : _settings.lastActiveMode,
      );
    });
    client.setSettings(settings: _settings.toJson());
  }

  double? _attr(Entity e, String key) {
    final value = e.attributes[key];
    return value is num ? value.toDouble() : null;
  }

  // --- Stream Deck → AC --------------------------------------------------

  void _onSdEvent(ActionEvent event) {
    switch (event) {
      case DidReceiveSettingsEvent(:final payload):
        if (payload.settings.isNotEmpty) {
          final incoming = AcSettings.fromJson(payload.settings);
          setState(() => _settings = _haReady ? _settings.copyWith(style: incoming.style) : incoming);
        }
      case DialRotateEvent(:final payload):
        _editTemp(payload.ticks);
      case DialDownEvent():
        _cycleFan();
      case TouchTapEvent(:final payload):
        final x = payload.tapPos.isNotEmpty ? payload.tapPos.first : 0;
        if (x < layout.touchWidth / 2) {
          _togglePower();
        } else {
          _cycleMode();
        }
      case KeyDownEvent():
        _togglePower();
      default:
        break;
    }
  }

  void _editTemp(int ticks) {
    setState(() {
      _settings = _settings.copyWith(targetTemp: stepTemp(_settings.targetTemp, ticks, _caps));
    });
    _scheduleCommit();
  }

  void _cycleFan() {
    _flushCommit();
    final fan = cycleOption(_caps.fanModes, _settings.fan, 1);
    setState(() {
      _settings = _settings.copyWith(fan: fan);
    });
    ha.callService(domain: 'climate', service: 'set_fan_mode', entityId: acEntity, data: {'fan_mode': fan});
    client.setSettings(settings: _settings.toJson());
  }

  void _cycleMode() {
    _flushCommit();
    final mode = cycleMode(_settings, 1, _caps);
    setState(() {
      _settings = _settings.copyWith(
        hvacMode: mode,
        lastActiveMode: mode != 'off' ? mode : _settings.lastActiveMode,
      );
    });
    ha.callService(domain: 'climate', service: 'set_hvac_mode', entityId: acEntity, data: {'hvac_mode': mode});
    client.setSettings(settings: _settings.toJson());
  }

  void _togglePower() {
    _flushCommit();
    final mode = togglePower(_settings, _caps);
    setState(() {
      _settings = _settings.copyWith(
        hvacMode: mode,
        lastActiveMode: mode != 'off' ? mode : _settings.lastActiveMode,
      );
    });
    ha.callService(domain: 'climate', service: 'set_hvac_mode', entityId: acEntity, data: {'hvac_mode': mode});
    client.setSettings(settings: _settings.toJson());
  }

  // --- Commit (debounced) ------------------------------------------------

  void _scheduleCommit() {
    _commitTimer?.cancel();
    _commitTimer = Timer(_commitDelay, _commit);
  }

  void _flushCommit() {
    if (_commitTimer?.isActive == true) {
      _commitTimer?.cancel();
      _commit();
    }
  }

  void _commit() {
    ha.callService(domain: 'climate', service: 'set_temperature', entityId: acEntity, data: {'temperature': _settings.targetTemp});
    client.setSettings(settings: _settings.toJson());
  }

  @override
  void dispose() {
    _sub.cancel();
    _commitTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      builder: (context) {
        final isEncoder = StreamDeck.actionOf(context)?.payload.controller == Controller.encoder;
        return isEncoder
            ? AcStatus(settings: _settings)
            : AcPowerKey(settings: _settings);
      },
    );
  }
}
