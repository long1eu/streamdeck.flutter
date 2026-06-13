import 'dart:async';

import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/provider.dart';
import 'package:long1eu/src/taper/widgets/background.dart';
import 'package:long1eu/src/taper/widgets/gauge.dart';
import 'package:long1eu/src/taper/widgets/loading.dart';
import 'package:long1eu/src/taper/widgets/route_badge.dart';
import 'package:long1eu/src/taper/widgets/dose_split.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

enum TaperDisplayMode { resting, dosing, history, posting }

class TaperAction extends StatefulWidget {
  const TaperAction({super.key});

  @override
  State<TaperAction> createState() => _TaperActionState();
}

class _TaperActionState extends State<TaperAction> with StreamDeckMixin {
  // Keypad setting
  Source _source = Source.diluted;

  // Encoder settings
  double _dose = 25;
  Unit _unit = Unit.mg;
  Route _route = Route.oral;
  bool _showSaved = false;

  // UI state
  TaperDisplayMode _mode = TaperDisplayMode.resting;
  Timer? _resetTimer;
  StreamSubscription<CommonReceivedEvent>? _sub;

  // History state
  final _entries = <HistoryEntry>[];
  int _selected = 0;
  bool _loadingMore = false;
  bool _hasMore = true;
  double? _lastTodayMg;
  DateTime? _lastRotateTime;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_sub == null) {
      _sub = client.eventsFor().listen(_onEvent);
      client.getSettings();
      _fetchInitialHistory();
    }

    final status = TaperProvider.statusOf(context);
    final todayMg = status?.total.today.toDouble();
    if (_lastTodayMg != null && todayMg != _lastTodayMg) {
      _fetchInitialHistory();
    }
    _lastTodayMg = todayMg;
  }

  Future<void> _fetchInitialHistory() async {
    try {
      final api = TaperProvider.apiOf(context);
      final entries = await api.getHistory(limit: 20);
      if (mounted) {
        setState(() {
          _entries
            ..clear()
            ..addAll(entries);
          _selected = 0;
          _hasMore = entries.length >= 20;
        });
        _sendToPI();
      }
    } on Exception catch (_) {
      // Silently fail
    }
  }

  Future<void> _fetchMoreHistory() async {
    if (_loadingMore || !_hasMore) return;
    _loadingMore = true;
    try {
      final api = TaperProvider.apiOf(context);
      final entries = await api.getHistory(limit: 20, offset: _entries.length);
      if (mounted) {
        setState(() {
          _entries.addAll(entries);
          _hasMore = entries.length >= 20;
        });
      }
    } on Exception catch (_) {
      // Silently fail
    }
    _loadingMore = false;
  }

  void _onEvent(CommonReceivedEvent event) {
    switch (event) {
      case DidReceiveSettingsEvent(:final payload):
        final sourceRaw = payload.settings['source'] as String?;
        if (sourceRaw != null) {
          final parsed = Source.values.where((s) => s.name == sourceRaw).firstOrNull;
          if (parsed != null && parsed != _source) {
            setState(() => _source = parsed);
          }
        }

        final doseRaw = payload.settings['dose'];
        final newDose = doseRaw is num ? doseRaw.toDouble() : double.tryParse('$doseRaw');
        if (newDose != null && newDose != _dose) {
          setState(() => _dose = newDose);
        }

        final routeRaw = payload.settings['route'] as String?;
        if (routeRaw != null) {
          final parsed = Route.values.where((r) => r.name == routeRaw).firstOrNull;
          if (parsed != null && parsed != _route) {
            setState(() => _route = parsed);
          }
        }
      case PropertyInspectorDidAppearEvent():
        _sendToPI();
      case DialRotateEvent(:final payload):
        if (_mode == TaperDisplayMode.history) {
          if (_entries.isEmpty) return;
          final next = (_selected + payload.ticks).clamp(0, _entries.length - 1);
          if (next >= _entries.length - 3) _fetchMoreHistory();
          setState(() => _selected = next);
        } else {
          // Adjusting Dose Mode
          final now = DateTime.now();
          double multiplier = 1.0;
          if (_lastRotateTime != null) {
            final ms = now.difference(_lastRotateTime!).inMilliseconds;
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
            _mode = TaperDisplayMode.dosing;
            _showSaved = false;
            _scheduleResetToResting();
          });

          client.setSettings(settings: {'dose': _doseInMg, 'route': _route.name});
        }
      case DialDownEvent():
        if (_mode == TaperDisplayMode.dosing) {
          _logDose(_dose);
        } else if (_mode == TaperDisplayMode.resting) {
          if (_entries.isNotEmpty) {
            setState(() {
              _selected = 0;
              _mode = TaperDisplayMode.history;
            });
          }
        } else if (_mode == TaperDisplayMode.history) {
          setState(() {
            _mode = TaperDisplayMode.resting;
          });
        }
      case TouchTapEvent(:final payload):
        final isEncoder = StreamDeck.actionOf(context)?.payload.controller == ActionType.encoder;
        if (!isEncoder) {
          // Keypad force refresh
          _fetchInitialHistory();
          break;
        }

        final x = payload.tapPos.isNotEmpty ? payload.tapPos.first : 0;
        final isLeft = x < 100; // split touchscreen width (200) in half

        setState(() {
          _mode = TaperDisplayMode.dosing;
          _showSaved = false;
          if (isLeft) {
            _toggleUnit();
          } else {
            _cycleRoute();
          }
          _scheduleResetToResting();
        });
      default:
        break;
    }
  }

  Summary? get _diluted => TaperProvider.statusOf(context)?.diluted;

  double get _doseInMg => _convertDose(_dose, Unit.mg);

  void _toggleUnit() {
    final toggled = _unit == Unit.mg ? Unit.ml : Unit.mg;
    final converted = _convertDose(_dose, toggled);
    setState(() {
      _unit = toggled;
      _dose = converted;
    });
    client.setSettings(settings: {'dose': _doseInMg, 'route': _route.name});
  }

  void _cycleRoute() {
    final nextIndex = (Route.values.indexOf(_route) + 1) % Route.values.length;
    setState(() {
      _route = Route.values[nextIndex];
    });
    client.setSettings(settings: {'dose': _doseInMg, 'route': _route.name});
  }

  double _convertDose(double value, Unit target) {
    final diluted = _diluted;
    if (diluted == null || diluted.concentration <= 0) return value;
    final converted = Summary(
      today: value,
      concentration: diluted.concentration,
      unit: _unit,
    ).convert(target).today.toDouble();
    final decimals = target == Unit.ml ? 1 : 0;
    return double.parse(converted.toStringAsFixed(decimals));
  }

  void _scheduleResetToResting() {
    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _dose = _doseInMg;
          _unit = Unit.mg;
          _showSaved = false;
          _mode = TaperDisplayMode.resting;
        });
      }
    });
  }

  Future<void> _logDose(double dose) async {
    if (_mode == TaperDisplayMode.posting || dose <= 0) return;
    _resetTimer?.cancel();
    final startTime = DateTime.now();
    setState(() => _mode = TaperDisplayMode.posting);
    final rounded = double.parse(dose.toStringAsFixed(1));

    try {
      await TaperProvider.logDose(context, LogRequest(value: rounded, unit: _unit, route: _route));

      final elapsed = DateTime.now().difference(startTime);
      const minDuration = Duration(milliseconds: 600);
      if (elapsed < minDuration) {
        await Future<void>.delayed(minDuration - elapsed);
      }

      if (mounted) {
        setState(() {
          _dose = _doseInMg;
          _unit = Unit.mg;
          _showSaved = true;
          _mode = TaperDisplayMode.dosing;
        });
        await _fetchInitialHistory();
        await Future<void>.delayed(const Duration(seconds: 1));
        if (mounted) {
          setState(() {
            _showSaved = false;
            _mode = TaperDisplayMode.resting;
          });
        }
      }
    } on Exception catch (_) {
      final elapsed = DateTime.now().difference(startTime);
      const minDuration = Duration(milliseconds: 600);
      if (elapsed < minDuration) {
        await Future<void>.delayed(minDuration - elapsed);
      }
      if (mounted) {
        setState(() {
          _dose = _doseInMg;
          _unit = Unit.mg;
          _showSaved = false;
          _mode = TaperDisplayMode.resting;
        });
        client.showAlert();
      }
    }
  }

  void _sendToPI() {
    final status = TaperProvider.statusOf(context);
    if (status != null) {
      client.sendToPropertyInspector(payload: {
        'type': 'taperStatus',
        'status': status.toJson(),
      });
    }
  }

  @override
  void dispose() {
    _resetTimer?.cancel();
    _sub?.cancel();
    super.dispose();
  }

  Widget _keypadUI(Status status, ThemeData theme) {
    final summary = switch (_source) {
      Source.diluted => status.diluted,
      Source.stock => status.stock,
      Source.solid => status.solid,
    };

    final color = switch (_source) {
      Source.diluted => Colors.orangeAccent,
      Source.stock => Colors.greenAccent,
      Source.solid => Colors.blueAccent,
    };

    return TaperBackground(
      glowColor: color,
      child: Gauge(summary: summary, color: color),
    );
  }

  Widget _encoderUI(Status status, Color color) {
    if (_mode == TaperDisplayMode.posting) {
      return TaperBackground(glowColor: color, child: TapperLoadingIndicator(color: color));
    }

    if (_mode == TaperDisplayMode.dosing) {
      final label = _showSaved ? 'saved' : '';
      final decimals = _unit == Unit.ml ? 1 : 0;
      final amount = _dose.toStringAsFixed(decimals);

      return DoseSplit(
        color: color,
        left: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '$amount ${_unit.name}',
                style: TextStyle(
                  color: color,
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            if (label.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  color: color.withValues(alpha: 0.8),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ],
        ),
        right: RouteBadge(route: _route, color: color),
      );
    }

    if (_mode == TaperDisplayMode.history) {
      if (_entries.isEmpty) {
        return TaperBackground(
          child: const Center(
            child: Text(
              'no history',
              style: TextStyle(color: Colors.white24, fontSize: 14),
            ),
          ),
        );
      }

      final selectedIndex = _selected.clamp(0, _entries.length - 1);
      final sel = _entries[selectedIndex];
      final selColor = routeColor(sel.route);

      final local = sel.time.toLocal();
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final entryDay = DateTime(local.year, local.month, local.day);
      final diff = today.difference(entryDay).inDays;
      final hm = '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
      final timeLabel = switch (diff) {
        0 => hm,
        1 => 'yday $hm',
        _ => '${local.day}/${local.month} $hm',
      };
      final amountStr = sel.amount.truncateToDouble() == sel.amount
          ? sel.amount.toInt().toString()
          : sel.amount.toStringAsFixed(1);

      // Trend window center
      const maxBars = 8;
      final count = _entries.length < maxBars ? _entries.length : maxBars;
      final maxStart = _entries.length - count;
      var start = selectedIndex - count ~/ 2;
      start = start.clamp(0, maxStart < 0 ? 0 : maxStart);
      final window = _entries.sublist(start, start + count);

      var maxAmount = 0.0;
      for (final e in window) {
        if (e.amount > maxAmount) maxAmount = e.amount;
      }

      return DoseSplit(
        color: selColor,
        left: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '$amountStr ${sel.unit.name}',
                style: TextStyle(color: selColor, fontSize: 22, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                timeLabel,
                style: const TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        right: CustomPaint(
          size: const Size(double.infinity, double.infinity),
          painter: _TrendBarsPainter(
            bars: [for (final e in window) (amount: e.amount, color: routeColor(e.route))],
            selectedIndex: selectedIndex - start,
            maxAmount: maxAmount,
          ),
        ),
      );
    }

    // Default Resting Mode: Left = Today's total, Right = Trend bar chart
    final totalDose = status.total.today;
    final unitStr = status.total.unit.name;
    final activeColor = routeColor(_route);

    // Prepare trend window for resting mode
    const maxBars = 10;
    final count = _entries.length < maxBars ? _entries.length : maxBars;
    final window = _entries.sublist(0, count);

    var maxAmount = 0.0;
    for (final e in window) {
      if (e.amount > maxAmount) maxAmount = e.amount;
    }

    return DoseSplit(
      color: activeColor,
      left: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '${totalDose.toStringAsFixed(0)} $unitStr',
          style: TextStyle(
            color: activeColor,
            fontSize: 28,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
      ),
      right: _entries.isEmpty
          ? RouteBadge(route: _route, color: activeColor)
          : CustomPaint(
              size: const Size(double.infinity, double.infinity),
              painter: _TrendBarsPainter(
                bars: [for (final e in window) (amount: e.amount, color: routeColor(e.route))],
                selectedIndex: -1, // no bar selected in resting mode
                maxAmount: maxAmount,
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return StreamDeckAction(
      builder: (context) {
        final status = TaperProvider.statusOf(context);
        final isEncoder = StreamDeck.actionOf(context)?.payload.controller == ActionType.encoder;
        final color = routeColor(_route);

        if (status == null) {
          return TaperBackground(glowColor: color, child: TapperLoadingIndicator(color: color));
        }

        if (isEncoder) {
          return _encoderUI(status, color);
        } else {
          return _keypadUI(status, theme);
        }
      },
    );
  }
}

class _TrendBarsPainter extends CustomPainter {
  _TrendBarsPainter({required this.bars, required this.selectedIndex, required this.maxAmount});

  final List<({double amount, Color color})> bars;
  final int selectedIndex;
  final double maxAmount;

  @override
  void paint(Canvas canvas, Size size) {
    final n = bars.length;
    if (n == 0) return;
    final slot = size.width / n;
    final baseWidth = slot * 0.6;
    const topInset = 6.0;
    final fullHeight = size.height - topInset;

    for (var i = 0; i < n; i++) {
      final selected = i == selectedIndex;
      final raw = maxAmount > 0 ? bars[i].amount / maxAmount : 0.0;
      final height = raw.clamp(0.12, 1.0) * fullHeight;
      final width = selected ? baseWidth * 1.3 : baseWidth;
      final x = slot * i + (slot - width) / 2;
      final y = size.height - height;
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(x, y, width, height),
          topLeft: const Radius.circular(2),
          topRight: const Radius.circular(2),
        ),
        Paint()..color = bars[i].color.withValues(alpha: selected ? 1.0 : (selectedIndex == -1 ? 0.75 : 0.25)),
      );
    }
  }

  @override
  bool shouldRepaint(_TrendBarsPainter old) => true;
}
