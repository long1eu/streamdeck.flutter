import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_client/src/connection.dart';
import 'package:streamdeck_client/src/layout.dart';
import 'package:streamdeck_client/src/protocol.dart';

final _logClient = Logger('Client');

final _contextMissingError = ArgumentError(
  'This method requires a context — pass one explicitly or use a scoped client',
);

/// Connection state of the Stream Deck WebSocket.
enum Connection { disconnected, connecting, connected, reconnecting, failed }

/// WebSocket client for the Elgato Stream Deck plugin protocol.
///
/// Connects to the Stream Deck application, registers the plugin, and
/// manages bidirectional communication: receiving user input events
/// and sending display updates.
///
/// ```dart
/// final client = Client(connectionInfo);
/// await client.connect();
///
/// // React to events
/// client.eventsFor('action-context-id').listen((event) {
///   switch (event) {
///     case KeyDownEvent(): print('Key pressed');
///     case DialRotateEvent(:final payload): print('Rotated ${payload.ticks}');
///   }
/// });
///
/// // Update display
/// client.setImage(context: 'action-context-id', data: pngBytes);
/// ```
///
/// The client automatically tracks active actions via [actions] and
/// connected devices via [devices]. On disconnect, it reconnects with
/// exponential backoff up to [maxReconnectAttempts].
class Client {
  factory Client(ConnectionInfo info, {int maxReconnectAttempts = 10, String? context}) {
    if (context != null) {
      return Client._(info, maxReconnectAttempts: maxReconnectAttempts, context: context);
    }
    return _cache.putIfAbsent(info.port, () => Client._(info, maxReconnectAttempts: maxReconnectAttempts));
  }

  Client._(this.info, {this.maxReconnectAttempts = 10, this.context});

  static final _cache = <int, Client>{};

  /// Connection parameters received from the Stream Deck app at launch.
  final ConnectionInfo info;

  /// Maximum reconnection attempts before giving up. Uses exponential
  /// backoff capped at 30 seconds between attempts.
  final int maxReconnectAttempts;

  /// Default action context for send methods. When set, methods like
  /// [setImage], [setSettings], etc. use this context if none is specified.
  final String? context;

  /// Returns a scoped view of this client that auto-fills [actionContext]
  /// on all send methods. Shares the same WebSocket connection and
  /// event streams.
  Client scoped(String actionContext) => _ScopedClient(this, actionContext);

  WebSocket? _socket;

  final _events = PublishSubject<SdEvent>();
  final _actions = BehaviorSubject<Map<String, ActionInfo>>.seeded({});
  final _devices = BehaviorSubject<Map<String, DeviceData>>.seeded({});
  final _connection = BehaviorSubject.seeded(Connection.disconnected);

  bool _disposed = false;
  bool _shouldReconnect = true;
  int _reconnectAttempts = 0;
  Timer? _reconnectTimer;
  static const _maxBackoff = Duration(seconds: 30);

  /// All raw WebSocket events from the Stream Deck application.
  Stream<SdEvent> get events => _events.stream;

  /// Connection lifecycle: [Connection.disconnected] → [Connection.connecting]
  /// → [Connection.connected]. Emits [Connection.reconnecting] during
  /// automatic reconnection and [Connection.failed] when attempts are
  /// exhausted.
  ValueStream<Connection> get connection => _connection.stream;

  /// Current connection state (synchronous read).
  Connection get connectionValue => _connection.value;

  /// Currently visible actions keyed by their context ID. Updated on
  /// `willAppear` / `willDisappear` events and when settings or state change.
  ValueStream<Map<String, ActionInfo>> get actions => _actions.stream;

  /// Current actions map (synchronous read).
  Map<String, ActionInfo> get actionsValue => _actions.value;

  /// Connected Stream Deck devices keyed by device ID. Seeded from
  /// registration info and updated on `deviceDidConnect` /
  /// `deviceDidDisconnect`.
  ValueStream<Map<String, DeviceData>> get devices => _devices.stream;

  /// Current devices map (synchronous read).
  Map<String, DeviceData> get devicesValue => _devices.value;

  /// Full grid of actions per device, including empty placeholders for
  /// unfilled slots. Emits whenever actions or devices change.
  ///
  /// Each device's list contains an [ActionInfo] for every key and
  /// encoder position. Real actions (from `willAppear`) are placed at
  /// their coordinates; empty slots get a placeholder with an empty
  /// `action` field and a synthetic context ID.
  Stream<Map<String, List<ActionInfo>>> get grid {
    return Rx.combineLatest2(_actions.stream, _devices.stream, _buildGrid);
  }

  /// Current grid (synchronous read).
  Map<String, List<ActionInfo>> get gridValue => _buildGrid(_actions.value, _devices.value);

  static Map<String, List<ActionInfo>> _buildGrid(Map<String, ActionInfo> actions, Map<String, DeviceData> devices) {
    final byDevice = <String, List<ActionInfo>>{};
    for (final action in actions.values) {
      byDevice.putIfAbsent(action.device, () => []).add(action);
    }

    final grid = <String, List<ActionInfo>>{};
    for (final entry in devices.entries) {
      final deviceId = entry.key;
      final device = entry.value;
      final layout = Layout.forDevice(device.type);
      final deviceActions = byDevice[deviceId] ?? [];
      final slots = <ActionInfo>[];

      // Key slots — always use device-reported size since it reflects
      // the actual grid the user configured (e.g. Mobile is 3x2, not 8x8).
      final cols = device.size.columns;
      final rows = device.size.rows;
      for (var row = 0; row < rows; row++) {
        for (var col = 0; col < cols; col++) {
          final existing = deviceActions.cast<ActionInfo?>().firstWhere(
            (a) =>
                a!.payload.controller != ActionType.encoder &&
                a.payload.coordinates.column == col &&
                a.payload.coordinates.row == row,
            orElse: () => null,
          );
          slots.add(
            existing ??
                ActionInfo(
                  action: '',
                  context: '_empty_${deviceId}_keypad_${col}_$row',
                  device: deviceId,
                  payload: ContextPayload(
                    coordinates: Coordinates(column: col, row: row),
                    controller: ActionType.keypad,
                  ),
                ),
          );
        }
      }

      // Encoder slots.
      final encoderCols = layout?.encoderCols ?? 0;
      for (var col = 0; col < encoderCols; col++) {
        final existing = deviceActions.cast<ActionInfo?>().firstWhere(
          (a) => a!.payload.controller == ActionType.encoder && a.payload.coordinates.column == col,
          orElse: () => null,
        );
        slots.add(
          existing ??
              ActionInfo(
                action: '',
                context: '_empty_${deviceId}_encoder_${col}_0',
                device: deviceId,
                payload: ContextPayload(
                  coordinates: Coordinates(column: col, row: 0),
                  controller: ActionType.encoder,
                ),
              ),
        );
      }

      grid[deviceId] = slots;
    }
    return grid;
  }

  final _eventsCache = <String, Stream<CommonReceivedEvent>>{};

  /// Returns received events filtered for a specific action context ID.
  Stream<CommonReceivedEvent> eventsFor([String? context]) {
    context ??= this.context;
    if (context == null) {
      _logClient.warning('eventsFor() called without context and no default context set');
      return const Stream.empty();
    }

    return _eventsCache.putIfAbsent(context, () {
      _logClient.fine('Creating event stream for context: $context');
      return _events.stream.whereType<CommonReceivedEvent>().where((event) => event.context == context).doOnDone(() {
        _eventsCache.remove(context);
        _logClient.fine('Closed event stream for context: $context');
      }).share();
    });
  }

  /// Whether the WebSocket is open and the plugin is registered.
  bool get isConnected => _socket != null && _connection.value == Connection.connected;

  /// Opens the WebSocket, sends the registration message, seeds the
  /// device map, and starts listening for incoming events.
  ///
  /// Throws [SocketException] if the initial connection fails.
  /// Does nothing if already connected or connecting.
  Future<void> connect() async {
    if (_connection.value == Connection.connected || _connection.value == Connection.connecting) {
      _logClient.warning('connect() called while ${_connection.value.name}, ignoring');
      return;
    }

    _shouldReconnect = true;
    _logClient.info('Connecting to ws://localhost:${info.port}');
    _connection.value = Connection.connecting;
    try {
      _socket = await WebSocket.connect('ws://localhost:${info.port}');
    } on SocketException catch (e) {
      _logClient.severe('Connection failed: $e');
      _connection.value = Connection.disconnected;
      rethrow;
    }
    _logClient.info('Connected to Stream Deck on port ${info.port}');
    _connection.value = Connection.connected;
    _reconnectAttempts = 0;

    _socket!.add(jsonEncode({'event': info.registerEvent, 'uuid': info.uuid}));
    _logClient.info('Sent registration: ${info.registerEvent}');

    // Seed device map from registration info.
    final seedDevices = <String, DeviceData>{for (final d in info.info.devices) d.id: d};
    _devices.add(seedDevices);

    _socket!.listen(
      _handleMessage,
      onDone: _handleDisconnect,
      onError: (Object e) {
        _logClient.warning('WebSocket error: $e');
        _handleDisconnect();
      },
    );
  }

  /// Closes the WebSocket and stops automatic reconnection.
  /// Active actions are cleared.
  Future<void> disconnect() async {
    _shouldReconnect = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _eventsCache.clear();
    await _socket?.close();
    _socket = null;
    if (!_disposed) {
      _actions.add({});
      _connection.value = Connection.disconnected;
    }
  }

  /// Disconnects and closes all streams. Safe to call multiple times.
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await disconnect();
    _events.close();
    _actions.close();
    _devices.close();
    _connection.close();
  }

  /// Updates the key image for a keypad action. [data] must be PNG bytes.
  void setImage({String? context, required Uint8List data}) {
    final image = UriData.fromBytes(data, mimeType: 'image/png');
    _send({
      'event': 'setImage',
      'context': context,
      'payload': {'image': '$image'},
    });
  }

  /// Updates the encoder touchscreen canvas. [data] must be PNG bytes.
  void setFeedback({String? context, required Uint8List data}) {
    final image = UriData.fromBytes(data, mimeType: 'image/png');
    _send({
      'event': 'setFeedback',
      'context': context,
      'payload': {'canvas': '$image'},
    });
  }

  /// Sets the encoder touchscreen layout (e.g. `assets/layouts/canvas.json`).
  void setFeedbackLayout({String? context, required String layout}) {
    _send({
      'event': 'setFeedbackLayout',
      'context': context,
      'payload': {'layout': layout},
    });
  }

  /// Persists [settings] for an action. Triggers a `didReceiveSettings`
  /// event on both the plugin and the property inspector.
  void setSettings({String? context, required Map<String, dynamic> settings}) {
    _send({'event': 'setSettings', 'context': context, 'payload': settings});
  }

  /// Flashes an alert icon on the action's key.
  void showAlert([String? context]) {
    _send({'event': 'showAlert', 'context': context});
  }

  /// Switches a multi-state action to [state] (0 or 1).
  void setState({String? context, required int state}) {
    _send({
      'event': 'setState',
      'context': context,
      'payload': {'state': state},
    });
  }

  /// Sets the action's title text. Optionally targets a specific [state].
  void setTitle({String? context, required String title, int? state}) {
    final payload = <String, Object?>{'title': title};
    if (state != null) payload['state'] = state;
    _send({'event': 'setTitle', 'context': context, 'payload': payload});
  }

  /// Flashes a checkmark icon on the action's key.
  void showOk([String? context]) {
    _send({'event': 'showOk', 'context': context});
  }

  /// Stream Deck 7.1+: set resource image overrides for an action.
  void setResources({String? context, required Map<String, String> resources}) {
    _send({'event': 'setResources', 'context': context, 'payload': resources});
  }

  /// Requests the current settings for an action and waits for the
  /// response. Returns the [DidReceiveSettingsEvent] containing the
  /// settings payload.
  Future<DidReceiveSettingsEvent> getSettings([String? context]) {
    context ??= this.context;
    if (context == null) {
      return Future.error(_contextMissingError);
    }
    final result = eventsFor(context).whereType<DidReceiveSettingsEvent>().first;
    _send({'event': 'getSettings', 'context': context});
    return result;
  }

  /// Persists global [settings] shared across all actions of this plugin.
  void setGlobalSettings({String? context, required Map<String, dynamic> settings}) {
    _send({'event': 'setGlobalSettings', 'context': context, 'payload': settings});
  }

  /// Requests global settings and waits for the response.
  Future<DidReceiveGlobalSettingsEvent> getGlobalSettings() {
    final result = events.whereType<DidReceiveGlobalSettingsEvent>().first;
    _send({'event': 'getGlobalSettings', 'context': context});
    return result;
  }

  /// Requests the resource overrides for an action and waits for the
  /// response.
  Future<DidReceiveResourcesEvent> getResources([String? context]) {
    context ??= this.context;
    if (context == null) {
      return Future.error(_contextMissingError);
    }
    final result = eventsFor(context).whereType<DidReceiveResourcesEvent>().first;
    _send({'event': 'getResources', 'context': context});
    return result;
  }

  /// Requests the plugin secrets and waits for the response.
  Future<DidReceiveSecretsEvent> getSecrets([String? context]) {
    context ??= this.context;
    if (context == null) {
      return Future.error(_contextMissingError);
    }
    final result = eventsFor(context).whereType<DidReceiveSecretsEvent>().first;
    _send({'event': 'getSecrets', 'context': context});
    return result;
  }

  /// Opens [url] in the user's default browser.
  void openUrl(String url) {
    _send({
      'event': 'openUrl',
      'payload': {'url': url},
    });
  }

  /// Writes [message] to the Stream Deck application's plugin log.
  void logMessage(String message) {
    _send({
      'event': 'logMessage',
      'payload': {'message': message},
    });
  }

  /// Switches the Stream Deck [device] to a pre-defined [profile].
  /// Pass `null` for [profile] to switch back to the previous profile.
  void switchToProfile({String? context, required String device, String? profile, int? page}) {
    _send({
      'event': 'switchToProfile',
      'context': context,
      'device': device,
      'payload': {'profile': ?profile, 'page': ?page},
    });
  }

  /// Updates the encoder's trigger description labels shown in the
  /// Stream Deck UI (rotate, push, touch, longTouch).
  void setTriggerDescription({String? context, String? rotate, String? push, String? touch, String? longTouch}) {
    _send({
      'event': 'setTriggerDescription',
      'context': context,
      'payload': <String, Object?>{'rotate': ?rotate, 'push': ?push, 'touch': ?touch, 'longTouch': ?longTouch},
    });
  }

  /// Sends a custom [payload] to the property inspector for the action.
  void sendToPropertyInspector({String? context, required Map<String, Object?> payload}) {
    _send({'event': 'sendToPropertyInspector', 'context': context, 'payload': payload});
  }

  void _handleMessage(dynamic raw) {
    if (raw is! String) return;
    _logClient.fine('SD recv: $raw');
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      final event = _parseEvent(data);
      if (event == null) return;

      switch (event.event) {
        case 'willAppear':
          _handleWillAppear(event as ActionInfo);
        case 'willDisappear':
          _handleWillDisappear(event as WillDisappearEvent);
        case 'didReceiveSettings':
          _handleDidReceiveSettings(event as DidReceiveSettingsEvent);
        case 'keyUp':
          _handleStateChange(event as KeyUpEvent);
        case 'deviceDidConnect':
          _handleDeviceConnect(data);
        case 'deviceDidDisconnect':
          _handleDeviceDisconnect(data);
      }

      _logClient.fine('event(${event.event}): ${jsonEncode(event.toJson())}');
      _events.add(event);
    } on Object catch (error, stackTrace) {
      _logClient.warning('Failed to parse SD message: ', error, stackTrace);
    }
  }

  SdEvent? _parseEvent(Map<String, Object?> data) {
    final json = data.cast<String, dynamic>();
    return switch (data['event']) {
      'deviceDidConnect' => DeviceDidConnectEvent.fromJson(json),
      'deviceDidDisconnect' => DeviceDidDisconnectEvent.fromJson(json),
      'deviceDidChange' => DeviceDidChangeEvent.fromJson(json),
      'didReceiveSettings' => DidReceiveSettingsEvent.fromJson(json),
      'didReceiveGlobalSettings' => DidReceiveGlobalSettingsEvent.fromJson(json),
      'didReceiveResources' => DidReceiveResourcesEvent.fromJson(json),
      'didReceiveSecrets' => DidReceiveSecretsEvent.fromJson(json),
      'didReceiveDeepLink' => DidReceiveDeepLinkEvent.fromJson(json),
      'applicationDidLaunch' => ApplicationDidLaunchEvent.fromJson(json),
      'applicationDidTerminate' => ApplicationDidTerminateEvent.fromJson(json),
      'keyDown' => KeyDownEvent.fromJson(json),
      'keyUp' => KeyUpEvent.fromJson(json),
      'sendToPlugin' => SendToPluginEvent.fromJson(json),
      'willAppear' => ActionInfo.fromJson(json),
      'willDisappear' => WillDisappearEvent.fromJson(json),
      'touchTap' => TouchTapEvent.fromJson(json),
      'dialDown' => DialDownEvent.fromJson(json),
      'dialUp' => DialUpEvent.fromJson(json),
      'dialRotate' => DialRotateEvent.fromJson(json),
      'titleParametersDidChange' => TitleParametersDidChangeEvent.fromJson(json),
      'systemDidWakeUp' => SystemDidWakeUpEvent.fromJson(json),
      'propertyInspectorDidAppear' => PropertyInspectorDidAppearEvent.fromJson(json),
      'propertyInspectorDidDisappear' => PropertyInspectorDidDisappearEvent.fromJson(json),
      _ => () {
        _logClient.fine('Unhandled event: ${data['event']}');
        return null;
      }(),
    };
  }

  void _send(Map<String, Object?> json) {
    if (json['context'] == null) {
      if (context != null) {
        json['context'] = context;
      } else if (_requiresContext(json['event'] as String?)) {
        _logClient.warning('No context for event: ${json['event']}');
        return;
      }
    }
    if (!isConnected) {
      _logClient.warning('Send while disconnected: ${json['event']}');
      return;
    }
    try {
      _socket!.add(jsonEncode(json));
    } on StateError catch (e) {
      _logClient.warning('Send failed (${json['event']}): $e');
    }
  }

  static const _contextFreeEvents = {
    'openUrl',
    'logMessage',
    'switchToProfile',
    'setGlobalSettings',
    'getGlobalSettings',
  };

  static bool _requiresContext(String? event) {
    return event != null && !_contextFreeEvents.contains(event);
  }

  void _handleWillAppear(ActionInfo event) {
    if (_disposed) return;
    _actions.add({..._actions.value, event.context: event});
    _logClient.info(
      'Action appeared: ${event.action} type: ${event.payload.controller?.name} context: ${event.context}',
    );
  }

  void _handleWillDisappear(WillDisappearEvent event) {
    if (_disposed) return;
    _actions.add({..._actions.value}..remove(event.context));
    _logClient.info('Action disappeared: context: ${event.context}');
  }

  void _handleStateChange(KeyUpEvent event) {
    if (_disposed) return;
    final action = _actions.value[event.context];
    if (action == null) return;
    final newState = event.payload.state ?? action.payload.state;
    if (newState != action.payload.state) {
      _actions.add({..._actions.value, event.context: action.copyWith.payload(state: newState)});
    }
  }

  void _handleDidReceiveSettings(DidReceiveSettingsEvent event) {
    if (_disposed) return;
    final action = _actions.value[event.context];
    if (action == null) return;
    _actions.add({..._actions.value, event.context: action.copyWith.payload(settings: event.payload.settings)});
    _logClient.info('Settings updated: ${event.action} context: ${event.context}');
  }

  void _handleDeviceConnect(Map<String, dynamic> json) {
    if (_disposed) return;
    final deviceId = json['device'] as String?;
    final info = json['deviceInfo'] as Map<String, dynamic>?;
    if (deviceId == null || info == null) return;
    final data = DeviceData.fromJson({...info, 'id': deviceId});
    _devices.add({..._devices.value, deviceId: data});
    _logClient.info('Device connected: $deviceId (${data.type.label} ${data.size.columns}x${data.size.rows})');
  }

  void _handleDeviceDisconnect(Map<String, dynamic> json) {
    if (_disposed) return;
    final deviceId = json['device'] as String?;
    if (deviceId == null) return;
    _devices.add({..._devices.value}..remove(deviceId));
    _logClient.info('Device disconnected: $deviceId');
  }

  void _handleDisconnect() {
    _logClient.info('Disconnected from Stream Deck');
    _socket = null;
    _eventsCache.clear();
    if (_disposed) return;
    _actions.add({});
    _connection.value = Connection.disconnected;
    if (_shouldReconnect) {
      _scheduleReconnect();
    }
  }

  void _scheduleReconnect() {
    if (_reconnectAttempts >= maxReconnectAttempts) {
      _logClient.severe('Max reconnect attempts ($maxReconnectAttempts) exceeded');
      _connection.value = Connection.failed;
      return;
    }
    final delay = Duration(seconds: min(pow(2, _reconnectAttempts).toInt(), _maxBackoff.inSeconds));
    _reconnectAttempts++;
    _connection.value = Connection.reconnecting;
    _logClient.info('Reconnecting in ${delay.inSeconds}s (attempt $_reconnectAttempts)');
    _reconnectTimer = Timer(delay, _reconnect);
  }

  Future<void> _reconnect() async {
    try {
      await connect();
      _logClient.info('Reconnected successfully');
    } on SocketException {
      _logClient.warning('Reconnect failed, will retry');
      _scheduleReconnect();
    }
  }
}

/// A lightweight wrapper around [Client] that auto-fills [context] on
/// all send methods while sharing the parent's WebSocket and streams.
class _ScopedClient extends Client {
  _ScopedClient(this._parent, String actionContext) : super._(_parent.info, context: actionContext);

  final Client _parent;

  @override
  Stream<SdEvent> get events => _parent.events;

  @override
  ValueStream<Connection> get connection => _parent.connection;

  @override
  Connection get connectionValue => _parent.connectionValue;

  @override
  ValueStream<Map<String, ActionInfo>> get actions => _parent.actions;

  @override
  Map<String, ActionInfo> get actionsValue => _parent.actionsValue;

  @override
  ValueStream<Map<String, DeviceData>> get devices => _parent.devices;

  @override
  Map<String, DeviceData> get devicesValue => _parent.devicesValue;

  @override
  Stream<CommonReceivedEvent> eventsFor([String? context]) => _parent.eventsFor(context ?? this.context);

  @override
  bool get isConnected => _parent.isConnected;

  @override
  void _send(Map<String, Object?> json) {
    json['context'] ??= context;
    _parent._send(json);
  }
}
