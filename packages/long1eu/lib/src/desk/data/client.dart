import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:logging/logging.dart';
import 'package:long1eu/src/desk/data/models/entity.dart';
import 'package:long1eu/src/desk/data/models/events.dart';
import 'package:rxdart/rxdart.dart';

final _log = Logger('HaosClient');

enum HaosConnectionState { disconnected, connecting, connected, ready, failed }

class HaosClient {
  HaosClient({required this.url, required this.token});

  final String url;
  final String token;

  WebSocket? _ws;
  late Stream<Map<String, dynamic>> _incoming;
  int _msgId = 0;
  bool _disposed = false;
  Future<void>? _connectFuture;
  final _subscribedEventTypes = <String>{};

  final _connection = BehaviorSubject.seeded(HaosConnectionState.disconnected);
  final _events = StreamController<Event>.broadcast();
  final _states = <String, Entity>{};

  ValueStream<HaosConnectionState> get connection => _connection.stream;

  Stream<Event> get events => _events.stream;

  Entity? state(String entityId) => _states[entityId];

  Future<void> connect() => _connectFuture ??= _connect();

  Future<void> _connect() async {
    _connection.add(HaosConnectionState.connecting);
    try {
      _ws = await WebSocket.connect(url);
      _log.info('Connected to Home Assistant');
      _connection.add(HaosConnectionState.connected);

      _incoming = _ws!
          .map((raw) => jsonDecode(raw as String) as Map<String, dynamic>)
          .asBroadcastStream();
      _incoming.listen(
        _onMessage,
        onError: (Object e) {
          _log.warning('WS error: $e');
          _reconnect();
        },
        onDone: _reconnect,
      );

      // Wait for auth + initial states before returning.
      await _connection.firstWhere(
        (s) =>
            s == HaosConnectionState.ready || s == HaosConnectionState.failed,
      );
    } on Exception catch (e) {
      _log.warning('Connect failed: $e');
      _reconnect();
    }
  }

  void _reconnect() {
    _ws = null;
    _connectFuture = null;
    if (_disposed) return;
    _connection.add(HaosConnectionState.disconnected);
    Future<void>.delayed(const Duration(seconds: 5), () {
      if (!_disposed) connect();
    });
  }

  void _send(Map<String, dynamic> msg) {
    _ws?.add(jsonEncode(msg));
  }

  int _nextId() => ++_msgId;

  void _onMessage(Map<String, dynamic> msg) {
    final type = msg['type'] as String?;

    switch (type) {
      case 'auth_required':
        _send({'type': 'auth', 'access_token': token});

      case 'auth_ok':
        _log.info('Authenticated');
        _send({'id': _nextId(), 'type': 'get_states'});

      case 'auth_invalid':
        _log.severe('Auth failed: ${msg['message']}');
        _connection.add(HaosConnectionState.failed);

      case 'result':
        final result = msg['result'];
        if (result is List) {
          for (final raw in result) {
            if (raw is Map<String, dynamic>) {
              final entity = Entity.fromJson(raw);
              _states[entity.id] = entity;
            }
          }
          _log.info('Loaded ${_states.length} entities');
          // Re-subscribe to event types from before reconnect.
          for (final eventType in _subscribedEventTypes) {
            _send({
              'id': _nextId(),
              'type': 'subscribe_events',
              'event_type': eventType,
            });
          }
          _connection.add(HaosConnectionState.ready);
        }
    }
  }

  Stream<StateChanged> subscribeEvents(
    String eventType, {
    required List<String> ids,
  }) {
    if (!_subscribedEventTypes.contains(eventType)) {
      _subscribedEventTypes.add(eventType);
      _send({
        'id': _nextId(),
        'type': 'subscribe_events',
        'event_type': eventType,
      });
    }
    return _incoming
        .where((msg) => msg['type'] == 'event')
        .where((msg) => msg['event']?['event_type'] == eventType)
        .map((msg) => StateChanged.fromJson(msg['event']!['data']))
        .where((state) => ids.contains(state.id))
        .doOnData((state) => _states[state.id] = state.state);
  }

  void pressButton(String entityId) {
    callService(domain: 'button', service: 'press', entityId: entityId);
  }

  void setValue(String entityId, {required Object value}) {
    callService(
      domain: 'number',
      service: 'set_value',
      entityId: entityId,
      data: {'value': value},
    );
  }

  void callService({
    required String domain,
    required String service,
    String? entityId,
    Map<String, dynamic>? data,
  }) {
    _send({
      'id': _nextId(),
      'type': 'call_service',
      'domain': domain,
      'service': service,
      if (entityId != null) 'target': {'entity_id': entityId},
      'service_data': ?data,
    });
  }

  void dispose() {
    _disposed = true;
    _ws?.close();
    _events.close();
    _connection.close();
  }
}
