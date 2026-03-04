import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

final _log = Logger('StreamDeckClient');

/// The type of Stream Deck action controller.
enum ControllerType {
  keypad,
  encoder;

  static ControllerType fromString(String value) {
    return switch (value.toLowerCase()) {
      'keypad' => ControllerType.keypad,
      'encoder' => ControllerType.encoder,
      _ => throw ArgumentError('Unknown controller type: $value'),
    };
  }
}

class StreamDeckClient extends ChangeNotifier {
  StreamDeckClient({
    required this.port,
    required this.pluginUUID,
    required this.registerEvent,
    required this.info,
    this.maxReconnectAttempts = 10,
    this.onReconnectFailed,
  });

  factory StreamDeckClient.fromArgs(List<String> args) {
    int? port;
    String? pluginUUID;
    String? registerEvent;
    Map<String, dynamic>? info;

    for (var i = 0; i < args.length; i++) {
      switch (args[i]) {
        case '-port':
          port = int.parse(args[++i]);
        case '-pluginUUID':
          pluginUUID = args[++i];
        case '-registerEvent':
          registerEvent = args[++i];
        case '-info':
          info = jsonDecode(args[++i]) as Map<String, dynamic>;
      }
    }

    if (port == null || pluginUUID == null || registerEvent == null || info == null) {
      throw ArgumentError('Missing required SD args: -port, -pluginUUID, -registerEvent, -info');
    }

    return StreamDeckClient(port: port, pluginUUID: pluginUUID, registerEvent: registerEvent, info: info);
  }

  final int port;
  final String pluginUUID;
  final String registerEvent;
  final Map<String, dynamic> info;
  final int maxReconnectAttempts;
  final void Function()? onReconnectFailed;

  WebSocket? _socket;
  final _contexts = <String, ActionContext>{};
  final _eventController = StreamController<Map<String, dynamic>>.broadcast();
  final _contextStreams = <String, StreamController<Map<String, dynamic>>>{};
  void Function()? onDisconnect;
  void Function()? onReconnect;
  bool _shouldReconnect = true;
  int _reconnectAttempts = 0;
  Timer? _reconnectTimer;
  static const _maxBackoff = Duration(seconds: 30);

  Stream<Map<String, dynamic>> get events => _eventController.stream;

  /// Returns a stream scoped to a single context ID.
  /// Events are dispatched directly — no filtering needed.
  Stream<Map<String, dynamic>> contextEvents(String contextId) {
    final ctrl = _contextStreams.putIfAbsent(contextId, () => StreamController<Map<String, dynamic>>.broadcast());
    return ctrl.stream;
  }

  Map<String, ActionContext> get activeContexts => Map.unmodifiable(_contexts);

  bool get isConnected => _socket != null;

  Future<void> connect() async {
    _log.info('Connecting to ws://localhost:$port');
    try {
      _socket = await WebSocket.connect('ws://localhost:$port');
    } on SocketException catch (e) {
      _log.severe('Connection failed: $e');
      rethrow;
    }
    _log.info('Connected to Stream Deck on port $port');
    _reconnectAttempts = 0;

    _socket!.add(jsonEncode({'event': registerEvent, 'uuid': pluginUUID}));
    _log.info('Sent registration: $registerEvent');

    _socket!.listen(
      _handleMessage,
      onDone: _handleDisconnect,
      onError: (Object e) {
        _log.warning('WebSocket error: $e');
        _handleDisconnect();
      },
    );
  }

  void setImage({required String context, required String base64Png}) {
    _send({
      'event': 'setImage',
      'context': context,
      'payload': {'image': 'data:image/png;base64,$base64Png', 'target': 0},
    });
  }

  void setFeedback({required String context, required String base64Png}) {
    _send({
      'event': 'setFeedback',
      'context': context,
      'payload': {'canvas': 'data:image/png;base64,$base64Png'},
    });
  }

  void setFeedbackLayout({required String context, required String layout}) {
    _send({
      'event': 'setFeedbackLayout',
      'context': context,
      'payload': {'layout': layout},
    });
  }

  Future<void> disconnect() async {
    _shouldReconnect = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    await _socket?.close();
    _socket = null;
    _contexts.clear();
    for (final ctrl in _contextStreams.values) {
      ctrl.close();
    }
    _contextStreams.clear();
  }

  @override
  void dispose() {
    disconnect();
    _eventController.close();
    super.dispose();
  }

  void _send(Map<String, dynamic> message) {
    final socket = _socket;
    if (socket == null) return;
    final event = message['event'];
    _log.fine('SD send: $event');
    try {
      socket.add(jsonEncode(message));
    } on StateError catch (e) {
      _log.warning('Send failed ($event): $e');
    }
  }

  void _handleMessage(dynamic data) {
    if (data is! String) return;
    _log.fine('SD recv: $data');
    try {
      final msg = jsonDecode(data) as Map<String, dynamic>;
      final event = msg['event'] as String?;

      switch (event) {
        case 'willAppear':
          _handleWillAppear(msg);
        case 'willDisappear':
          _handleWillDisappear(msg);
        case 'didReceiveSettings':
          _handleSettings(msg);
      }

      // Dispatch to per-context stream if available.
      final contextId = msg['context'] as String?;
      if (contextId != null) {
        _contextStreams[contextId]?.add(msg);
      }

      _eventController.add(msg);
    } on FormatException {
      // ignore malformed JSON
    }
  }

  void _handleWillAppear(Map<String, dynamic> msg) {
    final context = msg['context'] as String?;
    final payload = msg['payload'] as Map<String, dynamic>?;
    if (context == null || payload == null) return;

    final controllerStr = payload['controller'] as String? ?? 'Keypad';
    final controller = ControllerType.fromString(controllerStr);
    final coords = payload['coordinates'] as Map<String, dynamic>? ?? {};
    final col = (coords['column'] as num?)?.toInt() ?? 0;
    final row = (coords['row'] as num?)?.toInt() ?? 0;

    final settings = payload['settings'] as Map<String, dynamic>? ?? {};
    _contexts[context] = ActionContext(
      contextId: context,
      action: msg['action'] as String? ?? '',
      controller: controller,
      column: col,
      row: row,
      settings: settings,
    );
    _log.info('Action appeared: ${controller.name} at ($col, $row) context=$context');
    notifyListeners();

    if (controller == ControllerType.encoder) {
      setFeedbackLayout(context: context, layout: 'assets/layouts/canvas.json');
    }
  }

  void _handleSettings(Map<String, dynamic> msg) {
    final context = msg['context'] as String?;
    final payload = msg['payload'] as Map<String, dynamic>?;
    if (context == null || payload == null) return;
    final existing = _contexts[context];
    if (existing == null) return;
    final settings = payload['settings'] as Map<String, dynamic>? ?? {};
    _contexts[context] = existing.copyWith(settings: settings);
    _log.info('Settings updated: context=$context');
  }

  void _handleWillDisappear(Map<String, dynamic> msg) {
    final context = msg['context'] as String?;
    if (context == null) return;
    _contexts.remove(context);
    _contextStreams.remove(context)?.close();
    _log.info('Action disappeared: context=$context');
    notifyListeners();
  }

  void _handleDisconnect() {
    _log.info('Disconnected from Stream Deck');
    _socket = null;
    _contexts.clear();
    for (final ctrl in _contextStreams.values) {
      ctrl.close();
    }
    _contextStreams.clear();
    onDisconnect?.call();
    if (_shouldReconnect) {
      _scheduleReconnect();
    }
  }

  void _scheduleReconnect() {
    if (_reconnectAttempts >= maxReconnectAttempts) {
      _log.severe('Max reconnect attempts ($maxReconnectAttempts) exceeded');
      onReconnectFailed?.call();
      return;
    }
    final delay = Duration(seconds: min(pow(2, _reconnectAttempts).toInt(), _maxBackoff.inSeconds));
    _reconnectAttempts++;
    _log.info('Reconnecting in ${delay.inSeconds}s (attempt $_reconnectAttempts)');
    _reconnectTimer = Timer(delay, _reconnect);
  }

  Future<void> _reconnect() async {
    try {
      await connect();
      _log.info('Reconnected successfully');
      onReconnect?.call();
    } on SocketException {
      _log.warning('Reconnect failed, will retry');
      _scheduleReconnect();
    }
  }
}

class ActionContext {
  const ActionContext({
    required this.contextId,
    required this.action,
    required this.controller,
    required this.column,
    required this.row,
    this.settings = const {},
  });

  final String contextId;
  final String action;
  final ControllerType controller;
  final int column;
  final int row;
  final Map<String, dynamic> settings;

  bool get isKeypad => controller == ControllerType.keypad;

  bool get isEncoder => controller == ControllerType.encoder;

  ActionContext copyWith({Map<String, dynamic>? settings}) {
    return ActionContext(
      contextId: contextId,
      action: action,
      controller: controller,
      column: column,
      row: row,
      settings: settings ?? this.settings,
    );
  }
}
