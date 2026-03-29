part of '../streamdeck_flutter.dart';

final _logClient = Logger('StreamDeckClient');

/// Connection state of the Stream Deck WebSocket.
enum SdConnectionState { disconnected, connecting, connected, reconnecting, failed }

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

  final _events = PublishSubject<sd.Event>();
  final _actions = BehaviorSubject<Map<String, ActionInfo>>.seeded({});
  final connectionState = ValueNotifier(SdConnectionState.disconnected);

  bool _disposed = false;
  bool _shouldReconnect = true;
  int _reconnectAttempts = 0;
  Timer? _reconnectTimer;
  static const _maxBackoff = Duration(seconds: 30);

  Stream<sd.Event> get events => _events.stream;

  Stream<Map<String, ActionInfo>> get actions => _actions.stream;

  bool get isConnected => _socket != null;

  Future<void> connect() async {
    _logClient.info('Connecting to ws://localhost:${setup.port}');
    connectionState.value = SdConnectionState.connecting;
    try {
      _socket = await WebSocket.connect('ws://localhost:${setup.port}');
    } on SocketException catch (e) {
      _logClient.severe('Connection failed: $e');
      connectionState.value = SdConnectionState.disconnected;
      rethrow;
    }
    _logClient.info('Connected to Stream Deck on port ${setup.port}');
    connectionState.value = SdConnectionState.connected;
    _reconnectAttempts = 0;

    _socket!.add(jsonEncode({'event': setup.registerEvent, 'uuid': setup.uuid}));
    _logClient.info('Sent registration: ${setup.registerEvent}');

    _socket!.listen(
      _handleMessage,
      onDone: _handleDisconnect,
      onError: (Object e) {
        _logClient.warning('WebSocket error: $e');
        _handleDisconnect();
      },
    );
  }

  Future<void> disconnect() async {
    _shouldReconnect = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    await _socket?.close();
    _socket = null;
    if (!_disposed) {
      _actions.add({});
    }
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    disconnect();
    _events.close();
    _actions.close();
    connectionState.dispose();
  }

  void setImage({required String context, required Uint8List data}) {
    final image = UriData.fromBytes(data, mimeType: 'image/png');
    _send(
      sd.SetImageEvent(
        context: context,
        payload: sd.SetImagePayload(image: '$image'),
      ),
    );
  }

  void setFeedback({required String context, required Uint8List data}) {
    final image = UriData.fromBytes(data, mimeType: 'image/png');
    _send(sd.SetFeedbackEvent(context: context, payload: {'canvas': '$image'}));
  }

  void setFeedbackLayout({required String context, required String layout}) {
    _send(
      sd.SetFeedbackLayoutEvent(
        context: context,
        payload: sd.SetFeedbackLayoutPayload(layout: layout),
      ),
    );
  }

  void setSettings({required String context, required Map<String, dynamic> settings}) {
    _send(sd.SetSettingsEvent(context: context, payload: settings));
  }

  void showAlert({required String context}) {
    _send(sd.ShowAlertEvent(context: context));
  }

  void setState(String context, int state) {
    _send(
      sd.SetStateEvent(
        context: context,
        payload: sd.SetStatePayload(state: state),
      ),
    );
  }

  void _handleMessage(dynamic raw) {
    if (raw is! String) return;
    // _logClient.fine('SD recv: $raw');
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      final event = _parseEvent(data);
      if (event == null) return;

      // Track actions directly from raw JSON since parsed events
      // don't preserve the controller field needed for ActionType.
      switch (data['event']) {
        case sd.WillAppearEvent.eventId:
          _handleWillAppear(data);
        case sd.WillDisappearEvent.eventId:
          _handleWillDisappear(event as sd.WillDisappearEvent);
        case sd.DidReceiveSettingsEvent.eventId:
          _handleDidReceiveSettings(event as sd.DidReceiveSettingsEvent);
        case sd.KeyUpEvent.eventId:
          _handleStateChange(event as sd.KeyUpEvent);
      }

      _events.add(event);
    } on Object catch (error, stackTrace) {
      _logClient.warning('Failed to parse SD message: ', error, stackTrace);
    }
  }

  sd.Event? _parseEvent(Map<String, Object?> data) {
    switch (data['event']) {
      case sd.DeviceDidConnectEvent.eventId:
        return sd.DeviceDidConnectEvent.fromJson(data);
      case sd.DeviceDidDisconnectEvent.eventId:
        return sd.DeviceDidDisconnectEvent.fromJson(data);
      case sd.DidReceiveSettingsEvent.eventId:
        return sd.DidReceiveSettingsEvent.fromJson(data);
      case sd.DidReceiveGlobalSettingsEvent.eventId:
        return sd.DidReceiveGlobalSettingsEvent.fromJson(data);
      case sd.ApplicationDidLaunchEvent.eventId:
        return sd.ApplicationDidLaunchEvent.fromJson(data);
      case sd.ApplicationDidTerminateEvent.eventId:
        return sd.ApplicationDidTerminateEvent.fromJson(data);
      case sd.KeyDownEvent.eventId:
        return sd.KeyDownEvent.fromJson(data);
      case sd.KeyUpEvent.eventId:
        return sd.KeyUpEvent.fromJson(data);
      case sd.SendToPluginEvent.eventId:
        return sd.SendToPluginEvent.fromJson(data);
      case sd.WillAppearEvent.eventId:
        return sd.WillAppearEvent.fromJson(data);
      case sd.WillDisappearEvent.eventId:
        return sd.WillDisappearEvent.fromJson(data);
      case sd.TouchTapEvent.eventId:
        return sd.TouchTapEvent.fromJson(data);
      case sd.DialPressEvent.eventId:
        return sd.DialPressEvent.fromJson(data);
      case sd.DialRotateEvent.eventId:
        return sd.DialRotateEvent.fromJson(data);
      case sd.TitleParametersDidChangeEvent.eventId:
        return sd.TitleParametersDidChangeEvent.fromJson(data);
      default:
        _logClient.fine('Unhandled event: ${data['event']}');
        return null;
    }
  }

  void _send(sd.CommonSentEvent event) {
    // _logClient.fine('SD send: $event');
    try {
      _socket!.add(jsonEncode(event));
    } on StateError catch (e) {
      _logClient.warning('Send failed ($event): $e');
    }
  }

  void _handleWillAppear(Map<String, dynamic> json) {
    if (_disposed) return;

    final payload = json['payload'] as Map<String, dynamic>;
    final controller = payload['controller'] as String?;
    final type = controller == 'Encoder' ? ActionType.encoder : ActionType.keypad;
    final contextPayload = sd.ContextPayload.fromJson(payload);

    final info = ActionInfo(
      action: json['action'] as String,
      context: json['context'] as String,
      device: json['device'] as String,
      payload: contextPayload,
      type: type,
      settings: contextPayload.settings,
      state: contextPayload.state ?? 0,
    );
    _actions.add({..._actions.value, info.context: info});
    _logClient.info('Action appeared: ${info.action} type=${type.name} context=${info.context}');
  }

  void _handleWillDisappear(sd.WillDisappearEvent event) {
    if (_disposed) {
      return;
    }
    _actions.add({..._actions.value}..remove(event.context));
    _logClient.info('Action disappeared: context=${event.context}');
  }

  void _handleStateChange(sd.KeyUpEvent event) {
    if (_disposed) return;
    final action = _actions.value[event.context];
    if (action == null) return;
    final newState = event.payload.state ?? action.state;
    if (newState != action.state) {
      _actions.add({..._actions.value, event.context: action.copyWith(state: newState)});
    }
  }

  void _handleDidReceiveSettings(sd.DidReceiveSettingsEvent event) {
    if (_disposed) {
      return;
    }

    var action = _actions.value[event.context];

    if (action == null) {
      return;
    }

    _actions.add({..._actions.value, event.context: action.copyWith(settings: event.payload.settings)});

    _logClient.info('Action appeared: ${event.action} at (${event.payload}) context=${event.context}');
  }

  void _handleDisconnect() {
    _logClient.info('Disconnected from Stream Deck');
    _socket = null;
    if (!_disposed) {
      _actions.add({});
    }

    connectionState.value = SdConnectionState.disconnected;
    onDisconnect?.call();
    if (_shouldReconnect) {
      _scheduleReconnect();
    }
  }

  void _scheduleReconnect() {
    if (_reconnectAttempts >= maxReconnectAttempts) {
      _logClient.severe('Max reconnect attempts ($maxReconnectAttempts) exceeded');
      connectionState.value = SdConnectionState.failed;
      onReconnectFailed?.call();
      return;
    }
    final delay = Duration(seconds: min(pow(2, _reconnectAttempts).toInt(), _maxBackoff.inSeconds));
    _reconnectAttempts++;
    connectionState.value = SdConnectionState.reconnecting;
    _logClient.info('Reconnecting in ${delay.inSeconds}s (attempt $_reconnectAttempts)');
    _reconnectTimer = Timer(delay, _reconnect);
  }

  Future<void> _reconnect() async {
    try {
      await connect();
      _logClient.info('Reconnected successfully');
      onReconnect?.call();
    } on SocketException {
      _logClient.warning('Reconnect failed, will retry');
      _scheduleReconnect();
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StreamDeckClient &&
          runtimeType == other.runtimeType &&
          setup == other.setup &&
          maxReconnectAttempts == other.maxReconnectAttempts &&
          onDisconnect == other.onDisconnect &&
          onReconnect == other.onReconnect &&
          onReconnectFailed == other.onReconnectFailed &&
          _socket == other._socket &&
          _events == other._events &&
          _actions == other._actions &&
          connectionState == other.connectionState &&
          _disposed == other._disposed &&
          _shouldReconnect == other._shouldReconnect &&
          _reconnectAttempts == other._reconnectAttempts &&
          _reconnectTimer == other._reconnectTimer;

  @override
  int get hashCode => Object.hash(
    setup,
    maxReconnectAttempts,
    onDisconnect,
    onReconnect,
    onReconnectFailed,
    _socket,
    _events,
    _actions,
    connectionState,
    _disposed,
    _shouldReconnect,
    _reconnectAttempts,
    _reconnectTimer,
  );
}
