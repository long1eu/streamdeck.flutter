import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_remote_display/services/logger.dart';

class StreamDeckClient {
  StreamDeckClient({
    required this.port,
    required this.pluginUUID,
    required this.registerEvent,
    required this.info,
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

    if (port == null ||
        pluginUUID == null ||
        registerEvent == null ||
        info == null) {
      throw ArgumentError(
        'Missing required SD args: '
        '-port, -pluginUUID, -registerEvent, -info',
      );
    }

    return StreamDeckClient(
      port: port,
      pluginUUID: pluginUUID,
      registerEvent: registerEvent,
      info: info,
    );
  }

  final int port;
  final String pluginUUID;
  final String registerEvent;
  final Map<String, dynamic> info;

  WebSocket? _socket;
  final _eventController =
      StreamController<Map<String, dynamic>>.broadcast();
  final _contexts = <String, ActionContext>{};

  Stream<Map<String, dynamic>> get events => _eventController.stream;
  Map<String, ActionContext> get activeContexts =>
      Map.unmodifiable(_contexts);
  bool get isConnected => _socket != null;

  Future<void> connect() async {
    sdLog('Connecting to ws://localhost:$port');
    _socket = await WebSocket.connect('ws://localhost:$port');
    sdLog('Connected to Stream Deck on port $port');

    _socket!.add(jsonEncode({
      'event': registerEvent,
      'uuid': pluginUUID,
    }));
    sdLog('Sent registration: $registerEvent');

    _socket!.listen(
      _handleMessage,
      onDone: _handleDisconnect,
      onError: (_) => _handleDisconnect(),
    );
  }

  void setImage({
    required String context,
    required String base64Png,
  }) {
    _send({
      'event': 'setImage',
      'context': context,
      'payload': {
        'image': 'data:image/png;base64,$base64Png',
        'target': 0,
      },
    });
  }

  void setFeedback({
    required String context,
    required String key,
    required String base64Png,
  }) {
    _send({
      'event': 'setFeedback',
      'context': context,
      'payload': {
        key: 'data:image/png;base64,$base64Png',
      },
    });
  }

  void setTitle({
    required String context,
    required String title,
  }) {
    _send({
      'event': 'setTitle',
      'context': context,
      'payload': {
        'title': title,
        'target': 0,
      },
    });
  }

  void setFeedbackLayout({
    required String context,
    required String layout,
  }) {
    _send({
      'event': 'setFeedbackLayout',
      'context': context,
      'payload': {
        'layout': layout,
      },
    });
  }

  Future<void> disconnect() async {
    await _socket?.close();
    _socket = null;
    _contexts.clear();
  }

  void dispose() {
    disconnect();
    _eventController.close();
  }

  void _send(Map<String, dynamic> message) {
    final event = message['event'];
    sdLog('SD send: $event');
    _socket?.add(jsonEncode(message));
  }

  void _handleMessage(dynamic data) {
    if (data is! String) return;
    sdLog('SD recv: $data');
    try {
      final msg = jsonDecode(data) as Map<String, dynamic>;
      final event = msg['event'] as String?;

      switch (event) {
        case 'willAppear':
          _handleWillAppear(msg);
        case 'willDisappear':
          _handleWillDisappear(msg);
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

    final controller = payload['controller'] as String? ?? 'Keypad';
    final coords =
        payload['coordinates'] as Map<String, dynamic>? ?? {};
    final col = (coords['column'] as num?)?.toInt() ?? 0;
    final row = (coords['row'] as num?)?.toInt() ?? 0;

    _contexts[context] = ActionContext(
      contextId: context,
      action: msg['action'] as String? ?? '',
      controller: controller,
      column: col,
      row: row,
    );
    sdLog(
      'Action appeared: $controller at ($col, $row) '
      'context=$context',
    );
  }

  void _handleWillDisappear(Map<String, dynamic> msg) {
    final context = msg['context'] as String?;
    if (context == null) return;
    _contexts.remove(context);
    sdLog('Action disappeared: context=$context');
  }

  void _handleDisconnect() {
    sdLog('Disconnected from Stream Deck');
    _socket = null;
  }
}

class ActionContext {
  const ActionContext({
    required this.contextId,
    required this.action,
    required this.controller,
    required this.column,
    required this.row,
  });

  final String contextId;
  final String action;
  final String controller;
  final int column;
  final int row;

  bool get isKeypad => controller == 'Keypad';
  bool get isEncoder => controller == 'Encoder';
}
