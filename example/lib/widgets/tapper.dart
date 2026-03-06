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
  int _keyState = 0;
  bool _isLoading = false;
  bool _isAdjusting = false;
  bool _hasError = false;
  bool _isStale = false;
  bool _pendingConfirm = false;
  Timer? _resetTimer;
  Timer? _debounceTimer;
  Timer? _confirmTimer;
  Timer? _staleTimer;
  Timer? _longPressTimer;
  Timer? _queueTimer;
  int _consecutiveErrors = 0;
  int _queuedDoses = 0;

  @override
  void initState() {
    super.initState();
    _keyState = widget.action.payload.state ?? 0;
    _sub = Stream.periodic(const Duration(seconds: 2))
        .startWith(null)
        .mergeWith([_fetchTrigger])
        .asyncMap((_) => _doFetch())
        .where((result) => mounted && result != _settings)
        .listen(_saveSettings, onError: _onFetchError);
  }

  void _onControllerCreated(StreamDeckActionController controller) {
    _settingsSub = controller.settings.skip(1).listen((json) {
      if (!mounted) return;
      final updated = TapperSettings.fromJson(json);
      _saveSettings(
        _settings.copyWith(
          statusUrl: updated.statusUrl,
          logUrl: updated.logUrl,
          maxBackoffSeconds: updated.maxBackoffSeconds,
          maxDose: updated.maxDose,
          defaultDose: updated.defaultDose,
          confirmThreshold: updated.confirmThreshold,
          units: updated.units,
          bgColor: updated.bgColor,
          barStartColor: updated.barStartColor,
          barEndColor: updated.barEndColor,
          doseStartColor: updated.doseStartColor,
          doseEndColor: updated.doseEndColor,
        ),
      );
    });
  }

  void _onFetchError(Object error, StackTrace stackTrace) {
    _consecutiveErrors++;
    if (mounted) {
      setState(() => _hasError = true);
    }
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
      if (mounted) {
        setState(() {
          _hasError = false;
          _isStale = false;
        });
        _scheduleStaleCheck();
      }
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return _settings.copyWith(
        remaining: (json['remaining'] as num?)?.toInt() ?? 0,
        usedToday: (json['usedToday'] as num?)?.toInt() ?? 0,
      );
    }
    _log.warning('GET status ${response.statusCode}');
    throw HttpException(response.body, uri: response.request?.url);
  }

  void _scheduleStaleCheck() {
    _staleTimer?.cancel();
    _staleTimer = Timer(const Duration(seconds: 30), () {
      if (mounted) {
        setState(() => _isStale = true);
      }
    });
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
    final unclamped = _settings.lastDose + ticks;
    final newDose = unclamped.clamp(0, _settings.maxDose);
    if (unclamped != newDose) {
      _client.showAlert(context: widget.action.context);
    }
    setState(() {
      _isAdjusting = true;
      _settings = _settings.copyWith(lastDose: newDose);
    });
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 150), () {
      _client.setSettings(context: widget.action.context, settings: _settings.toJson());
    });
    _scheduleDialReset(const Duration(seconds: 3));
  }

  void _onKeyDown() {
    _longPressTimer?.cancel();
    _longPressTimer = Timer(const Duration(seconds: 1), () {
      if (!mounted) return;
      _postDose(_settings.defaultDose);
    });
  }

  void _onKeyUp() {
    if (_longPressTimer?.isActive ?? false) {
      _longPressTimer?.cancel();
      setState(() => _keyState = _keyState == 0 ? 1 : 0);
    }
  }

  void _queueDose() {
    _queuedDoses++;
    _queueTimer?.cancel();
    _queueTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      final total = _queuedDoses * _settings.lastDose;
      _queuedDoses = 0;
      _postDose(total);
    });
    setState(() {});
  }

  Future<void> _postDose(int units) async {
    if (_isLoading) return;
    setState(() => _isLoading = true);
    try {
      final response = await widget.httpClient.post(
        Uri.parse(_settings.logUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'units': units}),
      );
      if (!mounted) return;
      if (response.statusCode >= 200 && response.statusCode < 300) {
        _saveSettings(_settings.copyWith(lastDose: _settings.defaultDose));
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

  void _onDialDownEvent() {
    if (_isLoading) return;

    final needsConfirm = _settings.lastDose >= _settings.confirmThreshold;
    if (needsConfirm && !_pendingConfirm) {
      setState(() => _pendingConfirm = true);
      _confirmTimer?.cancel();
      _confirmTimer = Timer(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() => _pendingConfirm = false);
        }
      });
      return;
    }
    _confirmTimer?.cancel();
    setState(() => _pendingConfirm = false);
    _queueDose();
  }

  @override
  void dispose() {
    _resetTimer?.cancel();
    _debounceTimer?.cancel();
    _confirmTimer?.cancel();
    _staleTimer?.cancel();
    _longPressTimer?.cancel();
    _queueTimer?.cancel();
    _sub?.cancel();
    _settingsSub?.cancel();
    _fetchTrigger.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final action = widget.action;

    if (action.payload.type == ActionType.keypad) {
      return StreamDeckKeypad(
        key: ValueKey(action.context),
        context: action.context,
        column: action.payload.coordinates.column,
        row: action.payload.coordinates.row,
        animating: true,
        onCreated: (controller) {
          _onControllerCreated(controller);
          controller.events.listen((event) {
            if (event is KeyDownEvent) {
              _onKeyDown();
            } else if (event is KeyUpEvent) {
              _onKeyUp();
            }
          });
        },
        child: _TapperKeyFill(
          settings: _settings,
          keyState: _keyState,
          hasError: _hasError,
          isStale: _isStale,
          isLoading: _isLoading,
        ),
      );
    }

    return StreamDeckEncoder(
      key: ValueKey(action.context),
      context: action.context,
      col: action.payload.coordinates.column,
      animating: true,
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
            case SendToPluginEvent():
            case WillAppearEvent():
            case WillDisappearEvent():
              break;
          }
        });
      },
      child: _TapperDialFill(
        settings: _settings,
        isLoading: _isLoading,
        isAdjusting: _isAdjusting,
        hasError: _hasError,
        isStale: _isStale,
        pendingConfirm: _pendingConfirm,
        queuedDoses: _queuedDoses,
      ),
    );
  }
}

class _TapperKeyFill extends StatelessWidget {
  const _TapperKeyFill({
    required this.settings,
    required this.keyState,
    required this.hasError,
    required this.isStale,
    required this.isLoading,
  });

  final TapperSettings settings;
  final int keyState;
  final bool hasError;
  final bool isStale;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final total = settings.remaining + settings.usedToday;
    final fraction = total > 0 ? (settings.usedToday / total).clamp(0.0, 1.0) : 0.0;

    final bg = _parseHex(settings.bgColor, const Color(0xFF263238));
    final barStart = _parseHex(settings.barStartColor, const Color(0xFFFF00BF));
    final barEnd = _parseHex(settings.barEndColor, const Color(0xFFFF5722));

    final String displayValue;
    final String modeLabel;
    if (keyState == 0) {
      displayValue = '${settings.remaining}';
      modeLabel = 'remaining';
    } else {
      displayValue = '${settings.usedToday}';
      modeLabel = 'used';
    }

    final Color valueColor;
    final String statusLabel;
    if (hasError) {
      valueColor = const Color(0xFFFF5252);
      statusLabel = '⚠ offline';
    } else if (isStale) {
      valueColor = const Color(0xFFFFAB40);
      statusLabel = '⏳ stale';
    } else {
      valueColor = Colors.white;
      statusLabel = '$modeLabel ${settings.units}';
    }

    if (isLoading) {
      return Container(
        color: bg,
        padding: const EdgeInsets.all(4),
        child: const Center(child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
      );
    }

    return Container(
      color: bg,
      padding: const EdgeInsets.all(4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              displayValue,
              style: TextStyle(color: valueColor, fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 2),
          Text(statusLabel, style: TextStyle(color: hasError || isStale ? valueColor : Colors.white70, fontSize: 14)),
          const SizedBox(height: 4),
          CustomPaint(
            size: const Size(double.infinity, 14),
            painter: _BarPainter(fraction: fraction, borderColors: [barStart, barEnd], fillColors: [barStart, barEnd]),
          ),
        ],
      ),
    );
  }
}

class _TapperDialFill extends StatelessWidget {
  const _TapperDialFill({
    required this.settings,
    required this.isLoading,
    required this.isAdjusting,
    required this.hasError,
    required this.isStale,
    required this.pendingConfirm,
    required this.queuedDoses,
  });

  final TapperSettings settings;
  final bool isLoading;
  final bool isAdjusting;
  final bool hasError;
  final bool isStale;
  final bool pendingConfirm;
  final int queuedDoses;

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
    final units = settings.units.isNotEmpty ? ' ${settings.units}' : '';

    final Color valueColor;
    if (hasError) {
      valueColor = const Color(0xFFFF5252);
    } else if (isStale) {
      valueColor = const Color(0xFFFFAB40);
    } else {
      valueColor = Colors.white;
    }

    if (isLoading) {
      return Container(
        color: bg,
        child: const Center(child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
      );
    }

    final String label;
    final String value;
    final bool showDoseBar;
    if (queuedDoses > 0) {
      final queueTotal = queuedDoses * settings.lastDose;
      label = '${queuedDoses}x = $queueTotal$units';
      value = '${settings.lastDose}';
      showDoseBar = true;
    } else if (pendingConfirm) {
      label = 'confirm?';
      value = '${settings.lastDose}$units';
      showDoseBar = true;
    } else if (isAdjusting) {
      label = 'dose';
      value = '${settings.lastDose}$units';
      showDoseBar = true;
    } else {
      label = settings.units;
      value = settings.displayValue;
      showDoseBar = false;
    }

    final String statusLabel;
    if (hasError) {
      statusLabel = '⚠ offline';
    } else if (isStale) {
      statusLabel = '⏳ stale';
    } else {
      statusLabel = label;
    }

    return Container(
      color: bg,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 8,
            right: 8,
            bottom: 6,
            height: 16,
            child: CustomPaint(
              size: const Size(double.infinity, 16),
              painter: showDoseBar
                  ? _BarPainter(
                      fraction: doseFraction,
                      borderColors: [doseStart, doseEnd],
                      fillColors: [doseStart, doseEnd],
                    )
                  : _BarPainter(
                      fraction: usedFraction,
                      borderColors: [barStart, barEnd],
                      fillColors: [barStart, barEnd],
                    ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value,
                  style: TextStyle(
                    color: pendingConfirm ? const Color(0xFFFFAB40) : valueColor,
                    fontSize: showDoseBar ? 36 : 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                statusLabel,
                style: TextStyle(
                  color: hasError || isStale || pendingConfirm
                      ? (pendingConfirm ? const Color(0xFFFFAB40) : valueColor)
                      : Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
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
  bool shouldRepaint(_BarPainter old) =>
      old.fraction != fraction || old.borderColors != borderColors || old.fillColors != fillColors;
}
