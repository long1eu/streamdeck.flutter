import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/animation.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/src/models.dart';

final _log = Logger('StreamDeckClient');

/// The type of Stream Deck action controller.
class StreamDeckClient {
  StreamDeckClient(
    this.setup, {
    this.maxReconnectAttempts = 10,
    this.onDisconnect,
    this.onReconnect,
    this.onReconnectFailed,
  });

  final PluginSetup setup;
  final int maxReconnectAttempts;
  final VoidCallback? onDisconnect;
  final VoidCallback? onReconnect;
  final VoidCallback? onReconnectFailed;

  WebSocket? _socket;
  final _contexts = BehaviorSubject<Map<String, ActionContext>>.seeded({});
  final _eventController = PublishSubject<Map<String, dynamic>>();
  final _contextStreams = <String, PublishSubject<Map<String, dynamic>>>{};
  bool _disposed = false;
  bool _shouldReconnect = true;
  int _reconnectAttempts = 0;
  Timer? _reconnectTimer;
  static const _maxBackoff = Duration(seconds: 30);

  Stream<Map<String, dynamic>> get events => _eventController.stream;

  /// Returns a stream scoped to a single context ID.
  /// Events are dispatched directly — no filtering needed.
  Stream<Map<String, dynamic>> contextEvents(String contextId) {
    final ctrl = _contextStreams.putIfAbsent(contextId, () => PublishSubject<Map<String, dynamic>>());
    return ctrl.stream;
  }

  /// Current active contexts snapshot.
  Map<String, ActionContext> get activeContexts => Map.unmodifiable(_contexts.value);

  /// Stream of active context changes.
  ValueStream<Map<String, ActionContext>> get activeContexts$ => _contexts.stream;

  bool get isConnected => _socket != null;

  Future<void> connect() async {
    _log.info('Connecting to ws://localhost:${setup.port}');
    try {
      _socket = await WebSocket.connect('ws://localhost:${setup.port}');
    } on SocketException catch (e) {
      _log.severe('Connection failed: $e');
      rethrow;
    }
    _log.info('Connected to Stream Deck on port ${setup.port}');
    _reconnectAttempts = 0;

    _socket!.add(jsonEncode({'event': setup.registerEvent, 'uuid': setup.uuid}));
    _log.info('Sent registration: ${setup.registerEvent}');

    _socket!.listen(
      _handleMessage,
      onDone: _handleDisconnect,
      onError: (Object e) {
        _log.warning('WebSocket error: $e');
        _handleDisconnect();
      },
    );
  }

  void setImage({required String context, required Uint8List data}) {
    _send({
      'event': 'setImage',
      'context': context,
      'payload': {'image': '${UriData.fromBytes(data, mimeType: 'image/png')}', 'target': 0},
    });
  }

  void setFeedback({required String context, required Uint8List data}) {
    _send({
      'event': 'setFeedback',
      'context': context,
      'payload': {'canvas': '${UriData.fromBytes(data, mimeType: 'image/png')}'},
    });
  }

  void setFeedbackLayout({required String context, required String layout}) {
    _send({
      'event': 'setFeedbackLayout',
      'context': context,
      'payload': {'layout': layout},
    });
  }

  void setSettings({required String context, required Map<String, dynamic> settings}) {
    _send({'event': 'setSettings', 'context': context, 'payload': settings});
  }

  void showOk({required String context}) {
    _send({'event': 'showOk', 'context': context});
  }

  void showAlert({required String context}) {
    _send({'event': 'showAlert', 'context': context});
  }

  void sendToPropertyInspector({
    required String action,
    required String context,
    required Map<String, dynamic> payload,
  }) {
    _send({'event': 'sendToPropertyInspector', 'action': action, 'context': context, 'payload': payload});
  }

  Future<void> disconnect() async {
    _shouldReconnect = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    await _socket?.close();
    _socket = null;
    if (!_disposed) {
      _contexts.add({});
    }
    for (final ctrl in _contextStreams.values) {
      ctrl.close();
    }
    _contextStreams.clear();
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    disconnect();
    _eventController.close();
    _contexts.close();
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
    } on Object catch (error, stackTrace) {
      _log.warning('Failed to parse SD message: ', error, stackTrace);
    }
  }

  void _handleWillAppear(Map<String, dynamic> msg) {
    if (_disposed) return;
    final context = ActionContext.fromJson(msg);
    final updated = Map<String, ActionContext>.of(_contexts.value);
    updated[context.context] = context;
    _contexts.add(updated);
    _log.info('Action appeared: ${context.action} at (${context.payload}) context=$context');
  }

  void _handleSettings(Map<String, dynamic> msg) {
    if (_disposed) {
      return;
    }
    final context = msg['context'] as String?;
    final payload = msg['payload'] as Map<String, dynamic>?;
    if (context == null || payload == null) {
      return;
    }
    final existing = _contexts.value[context];
    if (existing == null) {
      return;
    }
    final settings = payload['settings'] as Map<String, dynamic>? ?? {};
    final updated = Map<String, ActionContext>.of(_contexts.value);
    updated[context] = existing.copyWith.payload(settings: settings);
    _contexts.add(updated);
    _log.info('Settings updated: context=$context');
  }

  void _handleWillDisappear(Map<String, dynamic> msg) {
    if (_disposed) {
      return;
    }
    final context = msg['context'] as String?;
    if (context == null) {
      return;
    }
    final updated = Map<String, ActionContext>.of(_contexts.value);
    updated.remove(context);
    _contexts.add(updated);
    _contextStreams.remove(context)?.close();
    _log.info('Action disappeared: context=$context');
  }

  void _handleDisconnect() {
    _log.info('Disconnected from Stream Deck');
    _socket = null;
    if (!_disposed) {
      _contexts.add({});
    }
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
