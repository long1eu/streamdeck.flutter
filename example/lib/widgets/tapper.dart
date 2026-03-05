import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/widgets/tapper_settings.dart';

final _log = Logger('TapperAction');

Color _parseHex(String hex, Color fallback) {
  final h = hex.replaceFirst('#', '');
  final v = int.tryParse(h, radix: 16);
  if (v == null) return fallback;
  return h.length == 6 ? Color(0xFF000000 | v) : Color(v);
}

class TapperAction extends StatefulWidget {
  TapperAction({super.key, required this.action, http.Client? httpClient}) : httpClient = httpClient ?? http.Client();

  final ActionContext action;
  final http.Client httpClient;

  @override
  State<TapperAction> createState() => _TapperActionState();
}

class _TapperActionState extends State<TapperAction> {
  final _fetchTrigger = PublishSubject<void>();

  late TapperSettings _settings = TapperSettings.fromJson(widget.action.payload.settings);
  late StreamSubscription<TapperSettings>? _sub;
  StreamSubscription<Map<String, dynamic>>? _settingsSub;
  bool _isLoading = false;
  bool _isAdjusting = false;
  Timer? _resetTimer;
  int _consecutiveErrors = 0;

  @override
  void initState() {
    super.initState();
    _sub = Stream.periodic(const Duration(seconds: 2))
        .startWith(null)
        .mergeWith([_fetchTrigger])
        .asyncMap((_) => _doFetch())
        .where((result) => mounted && result != _settings)
        .listen(_saveSettings, onError: _onFetchError);
  }

  void _onControllerCreated(StreamDeckTileController controller) {
    _settingsSub = controller.settings.skip(1).listen((json) {
      if (!mounted) return;
      final updated = TapperSettings.fromJson(json);
      _saveSettings(_settings.copyWith(
        statusUrl: updated.statusUrl,
        logUrl: updated.logUrl,
        maxBackoffSeconds: updated.maxBackoffSeconds,
        maxDose: updated.maxDose,
        bgColor: updated.bgColor,
        barStartColor: updated.barStartColor,
        barEndColor: updated.barEndColor,
        doseStartColor: updated.doseStartColor,
        doseEndColor: updated.doseEndColor,
      ));
    });
  }

  void _onFetchError(Object error, StackTrace stackTrace) {
    _consecutiveErrors++;
    final backoff = (_consecutiveErrors * 2).clamp(2, _settings.maxBackoffSeconds);
    _log.warning('Fetch failed ($_consecutiveErrors, next in ${backoff}s)', error, stackTrace);
  }

  void _saveSettings(TapperSettings event) {
    if (_settings == event) {
      return;
    }

    setState(() => _settings = event);
    _client.setSettings(context: widget.action.context, settings: event.toJson());
  }

  StreamDeckClient get _client => StreamDeckScope.of(context).client;

  Future<TapperSettings> _doFetch() async {
    if (_consecutiveErrors > 0) {
      final backoff = (_consecutiveErrors * 2).clamp(2, _settings.maxBackoffSeconds);
      await Future<void>.delayed(Duration(seconds: backoff));
    }
    final response = await widget.httpClient.get(Uri.parse(_settings.statusUrl));
    if (response.statusCode == 200) {
      _consecutiveErrors = 0;
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return _settings.copyWith(
        remaining: json['remaining'] as int? ?? 0,
        usedToday: json['usedToday'] as int? ?? 0,
      );
    }
    _log.warning('GET status ${response.statusCode}');
    throw HttpException(response.body, uri: response.request?.url);
  }

  void _scheduleDialReset(Duration delay) {
    _resetTimer?.cancel();
    _resetTimer = Timer(delay, () {
      if (!mounted) {
        return;
      }

      setState(() => _isAdjusting = false);
    });
  }

  void _onDialRotate(int ticks) {
    setState(() => _isAdjusting = true);
    _saveSettings(_settings.copyWith(lastDose: (_settings.lastDose + ticks).clamp(0, _settings.maxDose)));
    _scheduleDialReset(const Duration(seconds: 3));
  }

  Future<void> _onDialDownEvent() async {
    if (_isLoading) {
      return;
    }

    setState(() => _isLoading = true);
    try {
      final response = await widget.httpClient.post(
        Uri.parse(_settings.logUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'units': _settings.lastDose}),
      );
      if (!mounted) {
        return;
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        _client.setSettings(context: widget.action.context, settings: _settings.toJson());
        _fetchTrigger.add(null);
      } else {
        _client.showAlert(context: widget.action.context);
      }
    } on Exception catch (error, stackTrace) {
      _log.warning('POST failed: ', error, stackTrace);
      if (mounted) {
        _client.showAlert(context: widget.action.context);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
        _scheduleDialReset(const Duration(seconds: 3));
      }
    }
  }

  @override
  void dispose() {
    _resetTimer?.cancel();
    _sub?.cancel();
    _settingsSub?.cancel();
    _fetchTrigger.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final action = widget.action;

    if (action.payload.type == ActionType.keypad) {
      return StreamDeckKey(
        key: ValueKey(action.context),
        context: action.context,
        column: action.payload.coordinates.column,
        row: action.payload.coordinates.row,
        continuous: true,
        onCreated: (controller) {
          _onControllerCreated(controller);
          controller.events.listen((event) {
            if (event is KeyDownEvent) {
              _saveSettings(_settings.copyWith(display: _settings.display.next));
            }
          });
        },
        child: _TapperKeyFill(settings: _settings),
      );
    }

    return StreamDeckDial(
      key: ValueKey(action.context),
      context: action.context,
      col: action.payload.coordinates.column,
      continuous: true,
      onCreated: (controller) {
        _onControllerCreated(controller);
        controller.events.listen((event) {
          switch (event) {
            case DialRotateEvent(:final ticks):
              _onDialRotate(ticks);
            case TouchTapEvent():
              _saveSettings(_settings.copyWith(display: _settings.display.next));
            case DialDownEvent():
              _onDialDownEvent();
            case DialUpEvent():
            case KeyDownEvent():
            case KeyUpEvent():
              break;
          }
        });
      },
      child: _TapperDialFill(settings: _settings, isLoading: _isLoading, isAdjusting: _isAdjusting),
    );
  }
}

class _TapperKeyFill extends StatelessWidget {
  const _TapperKeyFill({required this.settings});

  final TapperSettings settings;

  @override
  Widget build(BuildContext context) {
    final total = settings.remaining + settings.usedToday;
    final fraction = total > 0 ? (settings.usedToday / total).clamp(0.0, 1.0) : 0.0;
    final label = settings.display == DisplayMode.remaining ? 'remaining' : 'used today';

    final bg = _parseHex(settings.bgColor, const Color(0xFF263238));
    final barStart = _parseHex(settings.barStartColor, const Color(0xFFFF00BF));
    final barEnd = _parseHex(settings.barEndColor, const Color(0xFFFF5722));

    return Container(
      color: bg,
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            settings.displayValue,
            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
          const SizedBox(height: 6),
          CustomPaint(
            size: const Size(double.infinity, 20),
            painter: _BarPainter(fraction: fraction, borderColors: [barStart, barEnd], fillColors: [barStart, barEnd]),
          ),
        ],
      ),
    );
  }
}

class _TapperDialFill extends StatelessWidget {
  const _TapperDialFill({required this.settings, required this.isLoading, required this.isAdjusting});

  final TapperSettings settings;
  final bool isLoading;
  final bool isAdjusting;

  @override
  Widget build(BuildContext context) {
    final total = settings.remaining + settings.usedToday;
    final usedFraction = total > 0 ? (settings.usedToday / total).clamp(0.0, 1.0) : 0.0;
    final maxDose = settings.maxDose > 0 ? settings.maxDose : 100;
    final doseFraction = (settings.lastDose / maxDose).clamp(0.0, 1.0);

    final bg = _parseHex(settings.bgColor, const Color(0xFF263238));
    final barStart = _parseHex(settings.barStartColor, const Color(0xFFFF00BF));
    final barEnd = _parseHex(settings.barEndColor, const Color(0xFFFF5722));
    final doseStart = _parseHex(settings.doseStartColor, const Color(0xFF42A5F5));
    final doseEnd = _parseHex(settings.doseEndColor, const Color(0xFF1565C0));

    return Container(
      color: bg,
      child: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
          : Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  left: 8,
                  right: 8,
                  bottom: 6,
                  height: 16,
                  child: CustomPaint(
                    size: const Size(double.infinity, 16),
                    painter: isAdjusting
                        ? _BarPainter(fraction: doseFraction, borderColors: [doseStart, doseEnd], fillColors: [doseStart, doseEnd])
                        : _BarPainter(fraction: usedFraction, borderColors: [barStart, barEnd], fillColors: [barStart, barEnd]),
                  ),
                ),
                isAdjusting
                    ? Text(
                        '${settings.lastDose}',
                        style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                      )
                    : Text(
                        settings.displayValue,
                        style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                      ),
              ],
            ),
    );
  }
}

class _BarPainter extends CustomPainter {
  _BarPainter({required this.fraction, required this.borderColors, required this.fillColors});

  final double fraction;
  final List<Color> borderColors;
  final List<Color> fillColors;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.height / 2;
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final outer = RRect.fromRectAndRadius(rect, Radius.circular(r));

    // Gradient border
    final borderPaint = Paint()
      ..shader = LinearGradient(colors: borderColors).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    canvas.drawRRect(outer, borderPaint);

    // Fill
    if (fraction > 0) {
      const inset = 4.0;
      final fillH = size.height - inset * 2;
      final fillR = fillH / 2;
      final fillW = (size.width - inset * 2) * fraction.clamp(0.0, 1.0);
      if (fillW > 0) {
        final fillRect = RRect.fromLTRBR(inset, inset, inset + fillW, inset + fillH, Radius.circular(fillR));
        final fillPaint = Paint()
          ..shader = LinearGradient(colors: fillColors).createShader(Rect.fromLTWH(inset, inset, fillW, fillH));
        canvas.drawRRect(fillRect, fillPaint);
      }
    }
  }

  @override
  bool shouldRepaint(_BarPainter old) => old.fraction != fraction || old.borderColors != borderColors || old.fillColors != fillColors;
}
