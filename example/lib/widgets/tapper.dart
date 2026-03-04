import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

final _log = Logger('TapperAction');

class TapperAction extends StatefulWidget {
  const TapperAction({super.key, required this.action});

  final ActionContext action;

  @override
  State<TapperAction> createState() => _TapperActionState();
}

class _TapperActionState extends State<TapperAction> {
  final _fetchTrigger = PublishSubject<void>();
  StreamSubscription<String>? _pollSub;
  Timer? _pollTimer;
  Timer? _resetTimer;

  late String _display = widget.action.payload.settings['lastDisplay'] as String? ?? '...';

  // Dial state
  int? _dialUnits;
  bool _posting = false;

  @override
  void initState() {
    super.initState();

    _pollSub = _fetchTrigger.stream
        .startWith(null)
        .exhaustMap((_) => Stream.fromFuture(_doFetch()))
        .listen((value) {
      if (!mounted) return;
      if (value == _display) return;
      setState(() => _display = value);
      _saveSettings();
    });

    _pollTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      _fetchTrigger.add(null);
    });
  }

  @override
  void dispose() {
    _resetTimer?.cancel();
    _pollTimer?.cancel();
    _pollSub?.cancel();
    _fetchTrigger.close();
    super.dispose();
  }

  StreamDeckClient get client => StreamDeckScope.of(context).client;

  Future<String> _doFetch() async {
    try {
      final response = await http.get(
        Uri.parse('https://taper.long1.eu/status'),
      );
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body) as Map<String, dynamic>;
        return '${body['remaining'] ?? '?'}';
      }
      return 'Error ${response.statusCode}';
    } on Exception catch (e) {
      _log.warning('GET failed: $e');
      return 'Failed';
    }
  }

  void _triggerRefresh() => _fetchTrigger.add(null);

  void _saveSettings() {
    client.setSettings(
      context: widget.action.context,
      settings: {
        'lastDisplay': _display,
        'lastUnits': _dialUnits ?? _lastUnits,
      },
    );
  }

  /// Finds a keypad context for the same action, since showOk/showAlert
  /// only work on keypad actions.
  String? _findKeypadContext() {
    final action = widget.action;
    if (action.payload.type == ActionType.keypad) {
      return action.context;
    }
    for (final ac in client.activeContexts.values) {
      if (ac.action == action.action &&
          ac.payload.type == ActionType.keypad) {
        return ac.context;
      }
    }
    return null;
  }

  void _scheduleDialReset(Duration delay) {
    _resetTimer?.cancel();
    _resetTimer = Timer(delay, () {
      if (!mounted) return;
      setState(() => _dialUnits = null);
    });
  }

  int get _lastUnits {
    final saved = widget.action.payload.settings['lastUnits'];
    if (saved is num) return saved.toInt();
    return 25;
  }

  void _onDialRotate(int ticks) {
    setState(() {
      _dialUnits = ((_dialUnits ?? _lastUnits) + ticks).clamp(0, 999);
    });
    _scheduleDialReset(const Duration(seconds: 3));
  }

  Future<void> _onDialTap() async {
    if (_posting || _dialUnits == null) return;
    _resetTimer?.cancel();
    setState(() => _posting = true);
    try {
      final response = await http.post(
        Uri.parse('https://taper.long1.eu/log'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'units': _dialUnits}),
      );
      if (!mounted) return;
      final ok = response.statusCode >= 200 && response.statusCode < 300;
      if (!ok) {
        final keyCtx = _findKeypadContext();
        if (keyCtx != null) {
          client.showAlert(context: keyCtx);
        }
      }
      setState(() => _posting = false);
      if (ok) {
        _saveSettings();
        _scheduleDialReset(const Duration(seconds: 2));
        _triggerRefresh();
      }
    } on Exception catch (e) {
      _log.warning('POST failed: $e');
      if (mounted) {
        final keyCtx = _findKeypadContext();
        if (keyCtx != null) {
          client.showAlert(context: keyCtx);
        }
        setState(() => _posting = false);
      }
    }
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
          onTap: _triggerRefresh,
          child: Container(
            color: Colors.blueGrey,
            padding: const EdgeInsets.all(8),
            child: Center(
              child: Text(
                _display,
                style: const TextStyle(color: Colors.white, fontSize: 32),
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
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
            case DialDownEvent():
              _onDialTap();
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
          child: _posting
              ? const CircularProgressIndicator(
                  color: Colors.white, strokeWidth: 2)
              : _dialUnits == null
              ? Text(
                  _display,
                  style: const TextStyle(
                    color: Colors.white, fontSize: 32),
                  textAlign: TextAlign.center,
                )
              : Text(
                  '$_dialUnits',
                  style: const TextStyle(
                    color: Colors.white, fontSize: 32),
                ),
        ),
      ),
    );
  }
}
