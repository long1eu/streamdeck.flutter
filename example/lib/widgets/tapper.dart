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

/// Delegates to top-level [http] functions so no real client is created
/// unless tests inject one.
class _DefaultHttpClient implements http.Client {
  const _DefaultHttpClient();

  @override
  Future<http.Response> get(Uri url, {Map<String, String>? headers}) => http.get(url, headers: headers);

  @override
  Future<http.Response> post(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) =>
      http.post(url, headers: headers, body: body, encoding: encoding);

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class TapperAction extends StatefulWidget {
  const TapperAction({super.key, required this.action, http.Client? httpClient})
      : httpClient = httpClient ?? const _DefaultHttpClient();

  final ActionContext action;
  final http.Client httpClient;

  @override
  State<TapperAction> createState() => _TapperActionState();
}

class _TapperActionState extends State<TapperAction> {
  final _fetchTrigger = PublishSubject<void>();

  late TapperSettings _settings = TapperSettings.fromJson(widget.action.payload.settings);
  late StreamSubscription<TapperSettings>? _sub;
  bool _isLoading = false;
  Timer? _resetTimer;

  @override
  void initState() {
    super.initState();
    _sub = Stream.periodic(const Duration(seconds: 2))
        .startWith(null)
        .mergeWith([_fetchTrigger])
        .asyncMap((_) => _doFetch())
        .where((result) => mounted && result != _settings)
        .map((result) => result.copyWith(lastDose: _settings.lastDose, display: _settings.display))
        .listen(_saveSettings, onError: (Object e, StackTrace s) => _log.warning('Fetch failed', e, s));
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
    final response = await widget.httpClient.get(Uri.parse('https://taper.long1.eu/status'));
    if (response.statusCode == 200) {
      return TapperSettings.fromJson(jsonDecode(response.body));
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

      _saveSettings(_settings.copyWith(display: DisplayMode.remaining));
    });
  }

  void _onDialRotate(int ticks) {
    _saveSettings(_settings.copyWith(lastDose: (_settings.lastDose + ticks).clamp(0, 998)));
    _scheduleDialReset(const Duration(seconds: 3));
  }

  Future<void> _onDialDownEvent() async {
    if (_isLoading || _settings.lastDose < 0) {
      return;
    }

    setState(() => _isLoading = true);
    try {
      final response = await widget.httpClient.post(
        Uri.parse('https://taper.long1.eu/log'),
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
        child: GestureDetector(
          onTap: () => _saveSettings(_settings.copyWith(display: _settings.display.next)),
          child: _TapperKeyFill(settings: _settings),
        ),
      );
    }

    return StreamDeckDial(
      key: ValueKey(action.context),
      context: action.context,
      col: action.payload.coordinates.column,
      continuous: true,
      onCreated: (controller) {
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
      child: Container(
        color: Colors.blueGrey,
        padding: const EdgeInsets.all(8),
        child: Center(
          child: _isLoading
              ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
              : Text(
                  _settings.displayValue,
                  style: const TextStyle(color: Colors.white, fontSize: 32),
                  textAlign: TextAlign.center,
                ),
        ),
      ),
    );
  }
}

class _TapperKeyFill extends StatelessWidget {
  const _TapperKeyFill({required this.settings});

  final TapperSettings settings;

  @override
  Widget build(BuildContext context) {
    final total = settings.remaining + settings.usedToday;
    final fraction = total > 0 ? settings.usedToday / total : 0.0;
    final label = settings.display == DisplayMode.remaining
        ? 'remaining'
        : 'used today';

    return Container(
      color: const Color(0xFF263238),
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            settings.displayValue,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 16,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white38, width: 1.5),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    children: [
                      Container(color: Colors.white10),
                      Container(
                        width: constraints.maxWidth * fraction,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFF00E676),
                              Color(0xFFFF4081),
                              Color(0xFFFF9100),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
