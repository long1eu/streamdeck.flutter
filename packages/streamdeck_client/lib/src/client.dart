import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_client/src/protocol.dart';
import 'package:streamdeck_client/src/registration.dart';

final _logClient = Logger('Client');

/// Connection state of the Stream Deck WebSocket.
enum ClientState { disconnected, connecting, connected }

/// WebSocket client for the Elgato Stream Deck plugin protocol.
///
/// Connects to the Stream Deck application, registers the plugin, and manages
/// bidirectional communication. This class holds the connection and the
/// plugin-wide commands; use [forAction] to talk to one action.
///
/// ```dart
/// final client = Client(RegistrationParameters.fromArgs(args));
/// await client.connect();
///
/// final action = client.forAction('action-context-id');
/// action.events.listen((event) {
///   switch (event) {
///     case KeyDownEvent(): action.setImage(data: pngBytes);
///     case DialRotateEvent(:final payload): print('Rotated ${payload.ticks}');
///     default: break;
///   }
/// });
/// ```
///
/// The client tracks visible actions via [actions] and connected devices via
/// [devices].
///
/// There is no reconnection: the Stream Deck app gives a plugin its port at
/// launch and relaunches the plugin when needed, so a plugin should exit once
/// [state] reports [ClientState.disconnected].
class Client {
  Client(this.registration);

  /// Connection parameters received from the Stream Deck app at launch.
  final RegistrationParameters registration;

  /// Returns a client for one action, identified by its context ID. It shares
  /// this client's WebSocket and event streams.
  ActionClient forAction(String context) => ActionClient._(this, context);

  WebSocket? _socket;

  final _events = PublishSubject<StreamDeckEvent>();
  final _actions = BehaviorSubject<Map<String, ActionInfo>>.seeded({});
  final _devices = BehaviorSubject<Map<String, DeviceInfo>>.seeded({});
  final _state = BehaviorSubject.seeded(ClientState.disconnected);

  bool _disposed = false;

  /// All events from the Stream Deck application.
  Stream<StreamDeckEvent> get events => _events.stream;

  /// Connection lifecycle: [ClientState.disconnected] → [ClientState.connecting]
  /// → [ClientState.connected], and back to [ClientState.disconnected] when the
  /// socket closes.
  ValueStream<ClientState> get state => _state.stream;

  /// Currently visible actions keyed by their context ID. Updated on
  /// `willAppear` / `willDisappear` events and when settings or state change.
  ValueStream<Map<String, ActionInfo>> get actions => _actions.stream;

  /// Connected Stream Deck devices keyed by device ID. Seeded from
  /// registration info and updated on `deviceDidConnect` /
  /// `deviceDidDisconnect`.
  ValueStream<Map<String, DeviceInfo>> get devices => _devices.stream;

  /// Events for the action with this [context] ID.
  Stream<ActionEvent> eventsFor(String context) {
    return _events.stream.whereType<ActionEvent>().where((event) => event.context == context);
  }

  /// Whether the WebSocket is open and the plugin is registered.
  bool get isConnected => _socket != null && _state.value == ClientState.connected;

  /// Opens the WebSocket, sends the registration message, seeds the
  /// device map, and starts listening for incoming events.
  ///
  /// Rethrows whatever [WebSocket.connect] throws, leaving the client
  /// [ClientState.disconnected] so that connecting can be retried.
  /// Does nothing if already connected or connecting.
  Future<void> connect() async {
    if (_state.value != ClientState.disconnected) {
      _logClient.warning('connect() called while ${_state.value.name}, ignoring');
      return;
    }

    final port = registration.port;
    _logClient.info('Connecting to ws://localhost:$port');
    _state.value = ClientState.connecting;
    try {
      _socket = await WebSocket.connect('ws://localhost:$port');
    } on Exception catch (e) {
      _logClient.severe('Connection failed: $e');
      _state.value = ClientState.disconnected;
      rethrow;
    }
    _logClient.info('Connected to Stream Deck on port $port');
    _state.value = ClientState.connected;

    _socket!.add(jsonEncode({'event': registration.registerEvent, 'uuid': registration.pluginUuid}));
    _logClient.info('Sent registration: ${registration.registerEvent}');

    _devices.add({for (final device in registration.info.devices) device.id: device});

    _socket!.listen(
      _handleMessage,
      onDone: _handleDisconnect,
      onError: (Object e) {
        _logClient.warning('WebSocket error: $e');
        _handleDisconnect();
      },
    );
  }

  /// Closes the WebSocket. Active actions are cleared.
  Future<void> disconnect() async {
    await _socket?.close();
    _socket = null;
    if (!_disposed) {
      _actions.add({});
      _state.value = ClientState.disconnected;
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
    _state.close();
  }

  /// Persists global [settings] shared across all actions of this plugin.
  void setGlobalSettings({required Map<String, Object?> settings}) {
    _send('setGlobalSettings', context: registration.pluginUuid, payload: settings);
  }

  /// Requests global settings and waits for the response.
  Future<DidReceiveGlobalSettingsEvent> getGlobalSettings() {
    final result = events.whereType<DidReceiveGlobalSettingsEvent>().first;
    _send('getGlobalSettings', context: registration.pluginUuid);
    return result;
  }

  /// Requests the plugin secrets and waits for the response.
  Future<DidReceiveSecretsEvent> getSecrets() {
    final result = events.whereType<DidReceiveSecretsEvent>().first;
    _send('getSecrets', context: registration.pluginUuid);
    return result;
  }

  /// Opens [url] in the user's default browser.
  void openUrl(String url) {
    _send('openUrl', payload: {'url': url});
  }

  /// Writes [message] to the Stream Deck application's plugin log.
  void logMessage(String message) {
    _send('logMessage', payload: {'message': message});
  }

  /// Switches the Stream Deck [device] to a pre-defined [profile].
  /// Pass `null` for [profile] to switch back to the previous profile.
  void switchToProfile({required String device, String? profile, int? page}) {
    _send(
      'switchToProfile',
      context: registration.pluginUuid,
      device: device,
      payload: {'profile': ?profile, 'page': ?page},
    );
  }

  void _send(String event, {String? context, String? device, Object? payload}) {
    if (!isConnected) {
      _logClient.warning('Send while disconnected: $event');
      return;
    }
    try {
      _socket!.add(jsonEncode({'event': event, 'context': ?context, 'device': ?device, 'payload': ?payload}));
    } on StateError catch (e) {
      _logClient.warning('Send failed ($event): $e');
    }
  }

  void _handleMessage(dynamic raw) {
    if (raw is! String) return;
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      final event = _parseEvent(data);
      if (event == null) {
        _logClient.fine('Unhandled event: ${data['event']}');
        return;
      }

      if (!_disposed) _updateState(event);

      // didReceiveGlobalSettings doubles as a latency probe while frames are
      // moving, so skip logging it to keep the console readable.
      if (event is! DidReceiveGlobalSettingsEvent) {
        _logClient.fine('event(${event.event}): ${jsonEncode(event.toJson())}');
      }
      _events.add(event);
    } on Object catch (error, stackTrace) {
      _logClient.warning('Failed to parse SD message: ', error, stackTrace);
    }
  }

  StreamDeckEvent? _parseEvent(Map<String, dynamic> json) {
    return switch (json['event']) {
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
      'willAppear' => WillAppearEvent.fromJson(json),
      'willDisappear' => WillDisappearEvent.fromJson(json),
      'touchTap' => TouchTapEvent.fromJson(json),
      'dialDown' => DialDownEvent.fromJson(json),
      'dialUp' => DialUpEvent.fromJson(json),
      'dialRotate' => DialRotateEvent.fromJson(json),
      'titleParametersDidChange' => TitleParametersDidChangeEvent.fromJson(json),
      'systemDidWakeUp' => SystemDidWakeUpEvent.fromJson(json),
      'propertyInspectorDidAppear' => PropertyInspectorDidAppearEvent.fromJson(json),
      'propertyInspectorDidDisappear' => PropertyInspectorDidDisappearEvent.fromJson(json),
      _ => null,
    };
  }

  void _updateState(StreamDeckEvent event) {
    switch (event) {
      case WillAppearEvent():
        _handleWillAppear(event);
      case WillDisappearEvent():
        _handleWillDisappear(event);
      case DidReceiveSettingsEvent():
        _handleDidReceiveSettings(event);
      case KeyUpEvent():
        _handleKeyUp(event);
      case DeviceDidConnectEvent(:final device, :final deviceInfo):
      case DeviceDidChangeEvent(:final device, :final deviceInfo):
        _handleDeviceConnect(device, deviceInfo);
      case DeviceDidDisconnectEvent(:final device):
        _handleDeviceDisconnect(device);
      case KeyDownEvent():
      case DialRotateEvent():
      case DialDownEvent():
      case DialUpEvent():
      case TouchTapEvent():
      case TitleParametersDidChangeEvent():
      case PropertyInspectorDidAppearEvent():
      case PropertyInspectorDidDisappearEvent():
      case DidReceiveResourcesEvent():
      case SendToPluginEvent():
      case ApplicationDidLaunchEvent():
      case ApplicationDidTerminateEvent():
      case DidReceiveGlobalSettingsEvent():
      case SystemDidWakeUpEvent():
      case DidReceiveDeepLinkEvent():
      case DidReceiveSecretsEvent():
        break;
    }
  }

  void _handleWillAppear(WillAppearEvent event) {
    _actions.add({..._actions.value, event.context: ActionInfo.fromEvent(event)});
    _logClient.info(
      'Action appeared: ${event.action} type: ${event.payload.controller?.name} context: ${event.context}',
    );
  }

  void _handleWillDisappear(WillDisappearEvent event) {
    _actions.add({..._actions.value}..remove(event.context));
    _logClient.info('Action disappeared: context: ${event.context}');
  }

  void _handleKeyUp(KeyUpEvent event) {
    final action = _actions.value[event.context];
    if (action == null) return;
    final newState = event.payload.state ?? action.payload.state;
    if (newState != action.payload.state) {
      _actions.add({..._actions.value, event.context: action.copyWith.payload(state: newState)});
    }
  }

  void _handleDidReceiveSettings(DidReceiveSettingsEvent event) {
    final action = _actions.value[event.context];
    if (action == null) return;
    _actions.add({..._actions.value, event.context: action.copyWith.payload(settings: event.payload.settings)});
    _logClient.info('Settings updated: ${event.action} context: ${event.context}');
  }

  void _handleDeviceConnect(String deviceId, Map<String, dynamic> deviceInfo) {
    final device = DeviceInfo.fromJson({...deviceInfo, 'id': deviceId});
    _devices.add({..._devices.value, deviceId: device});
    _logClient.info('Device connected: $deviceId (${device.type.label} ${device.size.columns}x${device.size.rows})');
  }

  void _handleDeviceDisconnect(String deviceId) {
    _devices.add({..._devices.value}..remove(deviceId));
    _logClient.info('Device disconnected: $deviceId');
  }

  void _handleDisconnect() {
    _logClient.info('Disconnected from Stream Deck');
    _socket = null;
    if (_disposed) return;
    _actions.add({});
    _state.value = ClientState.disconnected;
  }
}

/// Talks to one action: receives its events and sends it commands.
///
/// Get one from [Client.forAction]. For plugin-wide commands such as global
/// settings, use [plugin].
class ActionClient {
  ActionClient._(this.plugin, this.context);

  /// The client holding the connection and the plugin-wide commands.
  final Client plugin;

  /// The context ID of this action.
  final String context;

  /// Events for this action.
  Stream<ActionEvent> get events => plugin.eventsFor(context);

  /// Updates the key image for a keypad action. [data] is encoded image
  /// bytes of [mimeType] (e.g. `image/png` or `image/jpeg`).
  void setImage({required Uint8List data, String mimeType = 'image/png'}) {
    final image = UriData.fromBytes(data, mimeType: mimeType);
    plugin._send('setImage', context: context, payload: {'image': '$image'});
  }

  /// Updates the encoder touchscreen canvas. [data] is encoded image
  /// bytes of [mimeType] (e.g. `image/png` or `image/jpeg`).
  void setFeedback({required Uint8List data, String mimeType = 'image/png'}) {
    final image = UriData.fromBytes(data, mimeType: mimeType);
    plugin._send('setFeedback', context: context, payload: {'canvas': '$image'});
  }

  /// Persists [settings] for this action. Triggers a `didReceiveSettings`
  /// event on both the plugin and the property inspector.
  void setSettings({required Map<String, Object?> settings}) {
    plugin._send('setSettings', context: context, payload: settings);
  }

  /// Requests the current settings for this action and waits for the response.
  Future<DidReceiveSettingsEvent> getSettings() {
    final result = events.whereType<DidReceiveSettingsEvent>().first;
    plugin._send('getSettings', context: context);
    return result;
  }

  /// Flashes an alert icon on the action's key.
  void showAlert() {
    plugin._send('showAlert', context: context);
  }

  /// Flashes a checkmark icon on the action's key.
  void showOk() {
    plugin._send('showOk', context: context);
  }

  /// Switches a multi-state action to [state] (0 or 1).
  void setState({required int state}) {
    plugin._send('setState', context: context, payload: {'state': state});
  }

  /// Stream Deck 7.1+: set resource image overrides for this action.
  void setResources({required Map<String, String> resources}) {
    plugin._send('setResources', context: context, payload: resources);
  }

  /// Requests the resource overrides for this action and waits for the response.
  Future<DidReceiveResourcesEvent> getResources() {
    final result = events.whereType<DidReceiveResourcesEvent>().first;
    plugin._send('getResources', context: context);
    return result;
  }

  /// Updates the encoder's trigger description labels shown in the
  /// Stream Deck UI (rotate, push, touch, longTouch).
  void setTriggerDescription({String? rotate, String? push, String? touch, String? longTouch}) {
    plugin._send(
      'setTriggerDescription',
      context: context,
      payload: {'rotate': ?rotate, 'push': ?push, 'touch': ?touch, 'longTouch': ?longTouch},
    );
  }

  /// Sends a custom [payload] to this action's property inspector.
  void sendToPropertyInspector({required Map<String, Object?> payload}) {
    plugin._send('sendToPropertyInspector', context: context, payload: payload);
  }
}
