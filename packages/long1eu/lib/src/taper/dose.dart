import 'dart:async';

import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/provider.dart';
import 'package:long1eu/src/taper/widgets/background.dart';
import 'package:long1eu/src/taper/widgets/display_daily.dart';
import 'package:long1eu/src/taper/widgets/display_dosing.dart';
import 'package:long1eu/src/taper/widgets/loading.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

enum _DisplayMode { daily, dosing, posting }

class TaperDoseAction extends StatefulWidget {
  const TaperDoseAction({super.key});

  @override
  State<TaperDoseAction> createState() => _TaperDoseActionState();
}

class _TaperDoseActionState extends State<TaperDoseAction> with StreamDeckMixin {
  double _dose = 25;
  Unit _unit = Unit.mg;
  Route _route = Route.oral;
  bool _showSaved = false;
  _DisplayMode _mode = _DisplayMode.daily;
  Timer? _resetTimer;
  StreamSubscription<CommonReceivedEvent>? _sub;
  DateTime? _lastRotateTime;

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
      case DialRotateEvent(:final payload):
        final now = DateTime.now();
        double multiplier = 1.0;
        if (_lastRotateTime != null) {
          final ms = now
              .difference(_lastRotateTime!)
              .inMilliseconds;
          if (ms < 200) {
            multiplier = (1.0 + (200 - ms) / 25.0).clamp(1.0, 8.0);
          }
        }
        _lastRotateTime = now;

        final step = _unit == Unit.ml ? 0.1 : 1.0;
        double delta = payload.ticks * step * multiplier;
        if (_unit == Unit.mg) {
          delta = delta.roundToDouble();
          if (delta == 0 && payload.ticks != 0) {
            delta = payload.ticks.sign.toDouble();
          }
        }

        setState(() {
          _dose = (_dose + delta).clamp(0.0, 200.0);
          if (_unit == Unit.ml) {
            _dose = double.parse(_dose.toStringAsFixed(1));
          } else {
            _dose = _dose.roundToDouble();
          }
          _setDosingMode();
          _scheduleReset();
        });

        final mgDose = _doseInMg;
        client.setSettings(settings: {'dose': mgDose, 'route': _route.name});
      case DialDownEvent():
        if (_mode == _DisplayMode.dosing) {
          _logDose(_dose);
        } else if (_mode == _DisplayMode.daily) {
          final toggled = _unit == Unit.mg ? Unit.ml : Unit.mg;
          final converted = _convertDose(_dose, toggled);
          setState(() {
            _unit = toggled;
            if (converted != null) _dose = converted;
          });
          _setDosingMode();
          _scheduleReset();
        }
      case TouchTapEvent():
        if (_mode == _DisplayMode.dosing) {
          final nextIndex = (_route.index + 1) % Route.values.length;
          setState(() {
            _route = Route.values[nextIndex];
          });
          client.setSettings(
              settings: {'dose': _doseInMg, 'route': _route.name});
          _sendStatusToPI();
          _scheduleReset();
        } else if (_mode == _DisplayMode.daily) {
          final toggled = _unit == Unit.mg ? Unit.ml : Unit.mg;
          final converted = _convertDose(_dose, toggled);
          setState(() {
            _unit = toggled;
            if (converted != null) _dose = converted;
          });
          _setDosingMode();
          _scheduleReset();
        }
      case DidReceiveSettingsEvent(:final payload):
        final raw = payload.settings['dose'];
        final newDose = raw is num ? raw.toDouble() : double.tryParse('$raw');
        if (newDose != null) {
          _resetTimer?.cancel();
          setState(() {
            _dose = newDose;
            _returnToDaily();
          });
        }
        final rawRoute = payload.settings['route'];
        if (rawRoute is String) {
          final matched = Route.values.firstWhere(
                (r) => r.name == rawRoute,
            orElse: () => Route.oral,
          );
          setState(() {
            _route = matched;
          });
        }
      case PropertyInspectorDidAppearEvent():
        _sendStatusToPI();
      default:
        break;
    }
  }

  void _sendStatusToPI() {
    final status = TaperProvider.statusOf(context);
    if (status == null) return;
    client.sendToPropertyInspector(payload: {'type': 'taperStatus', 'status': status.toJson()});
  }

  Summary? get _diluted => TaperProvider.statusOf(context)?.diluted;

  double get _doseInMg => _convertDose(_dose, Unit.mg) ?? _dose;

  double? _convertDose(double dose, Unit target) {
    final diluted = _diluted;
    if (diluted == null || diluted.concentration <= 0) return null;
    final converted = Summary(
      today: dose,
      concentration: diluted.concentration,
      unit: _unit,
    ).convert(target).today.toDouble();
    final decimals = target == Unit.ml ? 1 : 0;
    return double.parse(converted.toStringAsFixed(decimals));
  }

  void _setDosingMode() {
    setState(() {
      _showSaved = false;
      _mode = _DisplayMode.dosing;
    });
  }

  void _returnToDaily() {
    _dose = _doseInMg;
    _showSaved = false;
    _mode = _DisplayMode.daily;
    _unit = Unit.mg;
  }

  void _scheduleReset() {
    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(_returnToDaily);
    });
  }

  Future<void> _logDose(double dose) async {
    if (_mode == _DisplayMode.posting || dose <= 0) {
      return;
    }
    _resetTimer?.cancel();
    final startTime = DateTime.now();
    setState(() => _mode = _DisplayMode.posting);
    final rounded = double.parse(dose.toStringAsFixed(1));
    try {
      await TaperProvider.logDose(
          context, LogRequest(value: rounded, unit: _unit, route: _route));

      final elapsed = DateTime.now().difference(startTime);
      const minDuration = Duration(milliseconds: 600);
      if (elapsed < minDuration) {
        await Future<void>.delayed(minDuration - elapsed);
      }

      if (mounted) {
        // Convert back to mg and show the saved value briefly.
        final mgDose = _doseInMg;
        setState(() {
          _dose = mgDose;
          _unit = Unit.mg;
          _showSaved = true;
          _mode = _DisplayMode.dosing;
        });
        await Future<void>.delayed(const Duration(seconds: 1));
        if (mounted) {
          setState(() {
            _showSaved = false;
            _mode = _DisplayMode.daily;
          });
          _sendStatusToPI();
        }
      }
    } on Exception catch (_) {
      final elapsed = DateTime.now().difference(startTime);
      const minDuration = Duration(milliseconds: 600);
      if (elapsed < minDuration) {
        await Future<void>.delayed(minDuration - elapsed);
      }
      if (mounted) {
        setState(_returnToDaily);
        client.showAlert();
      }
    }
  }

  @override
  void dispose() {
    _resetTimer?.cancel();
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      builder: (context) {
        final status = TaperProvider.statusOf(context);

        Widget child;
        final color = Colors.deepPurpleAccent;
        if (status == null || _mode == _DisplayMode.posting) {
          child = TapperLoadingIndicator(color: color);
        } else if (_mode == _DisplayMode.dosing) {
          child = DisplayDosing(
            dose: _dose,
            unit: _unit,
            label: _showSaved ? 'saved' : 'press dial to log',
            route: _route,
            color: color,
          );
        } else {
          child =
              DisplayDaily(summary: status.total, route: _route, color: color);
        }

        return TaperBackground(glowColor: color, child: child);
      },
    );
  }
}
