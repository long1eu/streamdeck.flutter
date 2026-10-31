import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:streamdeck_simulator/src/plugin_bundle.dart';
import 'package:streamdeck_simulator/src/slot.dart';

enum PluginStatus { stopped, waiting, registered, disconnected, exited }

/// Plays the part of the Stream Deck app and a Stream Deck +: it launches a plugin with the same
/// arguments, speaks the WebSocket protocol, and turns simulated input into events.
///
/// Event shapes follow the types in Elgato's `@elgato/streamdeck` SDK rather than this repo's own
/// client, so a test run can catch a mismatch in the client. It can't prove the real app agrees.
class Simulator extends ChangeNotifier {
  Simulator(this.bundle) {
    _restoreState();
  }

  final PluginBundle bundle;

  static const deviceId = 'simulator-stream-deck-plus';
  static const registerEvent = 'registerPlugin';
  static const _columns = 4;
  static const _rows = 2;
  static const _flashDuration = Duration(milliseconds: 1200);
  static const _maxLogLines = 500;

  /// The value passed as `-pluginUUID`.
  final String pluginUuid = _randomHex();

  final List<Slot> slots = [
    for (var row = 0; row < _rows; row++)
      for (var column = 0; column < _columns; column++) Slot.key(column: column, row: row),
    for (var column = 0; column < _columns; column++) Slot.encoder(column: column),
  ];

  final List<String> log = [];

  /// What the plugin has sent since it last started that the real app might treat differently.
  /// Empty is the goal.
  final List<String> warnings = [];

  PluginStatus status = PluginStatus.stopped;
  List<PluginAction> actions = const [];
  Map<String, Object?> globalSettings = {};

  HttpServer? _server;
  WebSocket? _socket;
  Process? _process;

  int get port => _server!.port;

  File get _stateFile => File(
    '${bundle.directory.parent.path}/${bundle.directory.uri.pathSegments.lastWhere((segment) => segment.isNotEmpty)}.simulator.json',
  );

  /// The JSON passed as `-info`.
  Map<String, Object?> get registrationInfo => {
    'application': {
      'font': 'Helvetica',
      'language': 'en',
      'platform': 'mac',
      'platformVersion': Platform.operatingSystemVersion,
      'version': '7.0.0',
    },
    'colors': {
      'buttonMouseOverBackgroundColor': '#464646FF',
      'buttonPressedBackgroundColor': '#303030FF',
      'buttonPressedBorderColor': '#646464FF',
      'buttonPressedTextColor': '#969696FF',
      'highlightColor': '#0078FFFF',
    },
    'devicePixelRatio': 1,
    'devices': [
      {
        'id': deviceId,
        'name': 'Simulated Stream Deck +',
        'size': {'columns': _columns, 'rows': _rows},
        'type': 7,
      },
    ],
    'plugin': {'uuid': bundle.uuid, 'version': bundle.version},
  };

  Slot slotById(String id) =>
      slots.firstWhere((slot) => slot.id == id, orElse: () => throw ArgumentError('No slot "$id"'));

  /// Starts listening, then launches the plugin.
  Future<void> start() async {
    await listen();
    await launchPlugin();
  }

  /// Starts the WebSocket server without launching anything, so a test can connect its own client.
  Future<void> listen() async {
    _server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    _server!.listen(_handleRequest);
    status = PluginStatus.waiting;
    _addLog('Listening on port $port');
    actions = bundle.actions;
    notifyListeners();
  }

  /// Launches the plugin the way the Stream Deck app does.
  Future<void> launchPlugin() async {
    final binary = bundle.binary;
    if (!binary.existsSync()) {
      throw FileSystemException('Plugin binary not found. Build the plugin first.', binary.path);
    }
    status = PluginStatus.waiting;
    final process = await Process.start(binary.path, [
      '-port',
      '$port',
      '-pluginUUID',
      pluginUuid,
      '-registerEvent',
      registerEvent,
      '-info',
      jsonEncode(registrationInfo),
    ]);
    _process = process;
    _addLog('Launched ${binary.path} (pid ${process.pid})');
    process.stdout.transform(utf8.decoder).transform(const LineSplitter()).listen((line) => _addLog('plugin: $line'));
    process.stderr.transform(utf8.decoder).transform(const LineSplitter()).listen((line) => _addLog('plugin: $line'));
    unawaited(process.exitCode.then((code) => _handlePluginExit(process, code)));
    notifyListeners();
  }

  Future<void> restartPlugin() async {
    final process = _process;
    if (process != null) {
      _process = null;
      process.kill();
      await process.exitCode;
      _addLog('Stopped the plugin');
    }
    _clearDisplays();
    warnings.clear();
    await launchPlugin();
  }

  /// Stops the plugin and the server.
  Future<void> stop() async {
    _process?.kill();
    _process = null;
    await _socket?.close();
    _socket = null;
    await _server?.close(force: true);
    _server = null;
    status = PluginStatus.stopped;
  }

  /// Puts an action on a slot and tells the plugin it appeared.
  void place(Slot slot, String actionUuid) {
    final action = actions.where((candidate) => candidate.uuid == actionUuid).firstOrNull;
    if (action == null) throw ArgumentError('The manifest has no action "$actionUuid"');
    if (!action.fits(slot.controller)) {
      throw ArgumentError('"${action.name}" does not support ${slot.controller}');
    }
    if (slot.isPlaced) remove(slot);
    slot
      ..action = actionUuid
      ..context = _randomHex();
    _saveState();
    _sendWillAppear(slot);
    notifyListeners();
  }

  /// Takes an action off a slot and tells the plugin it disappeared.
  void remove(Slot slot) {
    if (!slot.isPlaced) return;
    _sendActionEvent('willDisappear', slot, _fullPayload(slot));
    slot.clearPlacement();
    _saveState();
    notifyListeners();
  }

  void keyDown(Slot slot) => _sendActionEvent('keyDown', slot, _fullPayload(slot));

  void keyUp(Slot slot) => _sendActionEvent('keyUp', slot, _fullPayload(slot));

  void dialDown(Slot slot) => _sendActionEvent('dialDown', slot, _encoderPayload(slot));

  void dialUp(Slot slot) => _sendActionEvent('dialUp', slot, _encoderPayload(slot));

  void dialRotate(Slot slot, int ticks, {bool pressed = false}) {
    _sendActionEvent('dialRotate', slot, {..._encoderPayload(slot), 'ticks': ticks, 'pressed': pressed});
  }

  /// [x] and [y] are relative to the action's 200×100 canvas.
  void touchTap(Slot slot, int x, int y, {bool hold = false}) {
    _sendActionEvent('touchTap', slot, {
      ..._encoderPayload(slot),
      'tapPos': [x, y],
      'hold': hold,
    });
  }

  Map<String, Object?> toJson() => {
    'status': status.name,
    'plugin': bundle.uuid,
    'actions': actions.map((action) => action.toJson()).toList(),
    'globalSettings': globalSettings,
    'slots': slots.map((slot) => slot.toJson()).toList(),
    'warnings': warnings,
    'log': log.length > 40 ? log.sublist(log.length - 40) : log,
  };

  void _handleRequest(HttpRequest request) {
    if (!WebSocketTransformer.isUpgradeRequest(request)) {
      request.response
        ..statusCode = HttpStatus.notFound
        ..close();
      return;
    }
    unawaited(WebSocketTransformer.upgrade(request).then(_handleSocket));
  }

  void _handleSocket(WebSocket socket) {
    var registered = false;
    socket.listen(
      (raw) {
        final message = _decode(raw);
        if (message == null) return;
        if (!registered) {
          registered = _register(socket, message);
          return;
        }
        _handleCommand(message);
        notifyListeners();
      },
      onDone: () {
        if (identical(_socket, socket)) _handleDisconnect();
      },
    );
  }

  Map<String, dynamic>? _decode(Object? raw) {
    if (raw is! String) {
      _warn('Received a binary message; the protocol is JSON text');
      return null;
    }
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } on FormatException catch (error) {
      _warn('Received invalid JSON: ${error.message}');
      return null;
    }
  }

  bool _register(WebSocket socket, Map<String, dynamic> message) {
    if (message['event'] != registerEvent || message['uuid'] != pluginUuid) {
      _warn('First message was not a valid registration: ${jsonEncode(message)}');
      socket.close(WebSocketStatus.policyViolation, 'Registration required');
      return false;
    }
    _socket = socket;
    status = PluginStatus.registered;
    _addLog('Plugin registered');
    _send({
      'event': 'deviceDidConnect',
      'device': deviceId,
      'deviceInfo': {
        'name': 'Simulated Stream Deck +',
        'size': {'columns': _columns, 'rows': _rows},
        'type': 7,
      },
    });
    _reloadActions();
    for (final slot in slots.where((slot) => slot.isPlaced)) {
      _sendWillAppear(slot);
    }
    notifyListeners();
    return true;
  }

  void _reloadActions() {
    actions = bundle.actions;
    for (final slot in slots.where((slot) => slot.isPlaced)) {
      if (actions.every((action) => action.uuid != slot.action)) {
        _warn('${slot.id}: the manifest no longer has ${slot.action}, removing it');
        slot.clearPlacement();
      }
    }
    _saveState();
  }

  void _handleCommand(Map<String, dynamic> message) {
    final event = message['event'] as String?;
    final payload = message['payload'];
    switch (event) {
      case 'getGlobalSettings':
        _checkPluginContext(message);
        _send({
          'event': 'didReceiveGlobalSettings',
          'payload': {'settings': globalSettings},
        });
      case 'setGlobalSettings':
        _checkPluginContext(message);
        globalSettings = (payload as Map<String, dynamic>?) ?? {};
        _saveState();
      case 'getSecrets':
        _checkPluginContext(message);
        _send({
          'event': 'didReceiveSecrets',
          'payload': {'secrets': <String, Object?>{}},
        });
      case 'switchToProfile':
        _checkPluginContext(message);
        _addLog('switchToProfile: ${jsonEncode(payload)}');
      case 'openUrl':
        _addLog('openUrl (not opened): ${jsonEncode(payload)}');
      case 'logMessage':
        _addLog('logMessage: ${(payload as Map<String, dynamic>?)?['message']}');
      default:
        _handleActionCommand(event, message['context'] as String?, payload);
    }
  }

  void _handleActionCommand(String? event, String? context, Object? payload) {
    const known = {
      'setImage',
      'setFeedback',
      'setFeedbackLayout',
      'setTitle',
      'setSettings',
      'getSettings',
      'setState',
      'showAlert',
      'showOk',
      'setTriggerDescription',
      'sendToPropertyInspector',
      'setResources',
      'getResources',
    };
    if (!known.contains(event)) {
      _warn('Unknown command "$event"');
      return;
    }
    final slot = slots.where((slot) => slot.context != null && slot.context == context).firstOrNull;
    if (slot == null) {
      _warn('$event for context "$context", which is not a visible action');
      return;
    }
    final map = payload is Map<String, dynamic> ? payload : const <String, dynamic>{};
    switch (event) {
      case 'setImage':
        _setImage(slot, map['image']);
      case 'setFeedback':
        _setFeedback(slot, map);
      case 'setTitle':
        slot.title = map['title'] as String?;
      case 'setSettings':
        slot.settings = Map.of(map);
        _saveState();
      case 'getSettings':
        _sendActionEvent('didReceiveSettings', slot, _fullPayload(slot));
      case 'setState':
        slot.state = map['state'] as int? ?? 0;
        _saveState();
      case 'showAlert':
        _flash(slot, 'alert');
      case 'showOk':
        _flash(slot, 'ok');
      case 'setTriggerDescription':
        slot.triggerDescription = Map.of(map);
      case 'getResources':
        _sendActionEvent('didReceiveResources', slot, _fullPayload(slot));
      default:
        _addLog('$event for ${slot.id}: ${jsonEncode(payload)}');
    }
  }

  void _checkPluginContext(Map<String, dynamic> message) {
    if (message['context'] != pluginUuid) {
      _warn('${message['event']} sent context "${message['context']}"; Elgato\'s SDK sends the plugin UUID');
    }
  }

  void _setImage(Slot slot, Object? image) {
    if (slot.isEncoder) {
      _addLog('setImage on ${slot.id}: a dial shows setFeedback, so this was ignored');
      return;
    }
    _storeImage(slot, 'setImage', image);
  }

  void _setFeedback(Slot slot, Map<String, dynamic> payload) {
    if (!slot.isEncoder) {
      _warn('setFeedback on ${slot.id}, which is a key');
      return;
    }
    if (payload.containsKey('canvas')) {
      _storeImage(slot, 'setFeedback', payload['canvas']);
    } else {
      _addLog('setFeedback on ${slot.id} without a canvas: ${jsonEncode(payload)}');
    }
  }

  void _storeImage(Slot slot, String command, Object? image) {
    if (image == null) {
      slot.image = null;
      return;
    }
    if (image is! String || !image.startsWith('data:image/')) {
      _warn('$command on ${slot.id} is not an image data URI');
      return;
    }
    try {
      final bytes = UriData.parse(image).contentAsBytes();
      slot
        ..image = bytes
        ..imageSize = _pngSize(bytes)
        ..frames += 1;
      _checkTileSize(slot);
    } on FormatException catch (error) {
      _warn('$command on ${slot.id} has invalid image data: ${error.message}');
    }
  }

  /// Reads the size from a PNG's header, or null for anything else.
  static (int, int)? _pngSize(Uint8List bytes) {
    const signature = [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A];
    if (bytes.length < 24) return null;
    for (var i = 0; i < signature.length; i++) {
      if (bytes[i] != signature[i]) return null;
    }
    final data = ByteData.sublistView(bytes);
    return (data.getUint32(16), data.getUint32(20));
  }

  void _checkTileSize(Slot slot) {
    final size = slot.imageSize;
    if (size == null || size == slot.displaySize) return;
    final message =
        '${slot.id} sent a ${size.$1}x${size.$2} image, but this control shows '
        '${slot.displaySize.$1}x${slot.displaySize.$2}, so it will be scaled';
    if (!warnings.contains(message)) _warn(message);
  }

  void _flash(Slot slot, String kind) {
    slot.flash = kind;
    Timer(_flashDuration, () {
      if (slot.flash == kind) {
        slot.flash = null;
        notifyListeners();
      }
    });
  }

  void _sendWillAppear(Slot slot) => _sendActionEvent('willAppear', slot, _fullPayload(slot));

  Map<String, Object?> _coordinates(Slot slot) => {'column': slot.column, 'row': slot.row};

  Map<String, Object?> _fullPayload(Slot slot) => {
    'controller': slot.controller,
    'coordinates': _coordinates(slot),
    'isInMultiAction': false,
    'resources': <String, Object?>{},
    'settings': slot.settings,
    'state': slot.state,
  };

  Map<String, Object?> _encoderPayload(Slot slot) => {
    'controller': slot.controller,
    'coordinates': _coordinates(slot),
    'resources': <String, Object?>{},
    'settings': slot.settings,
  };

  void _sendActionEvent(String event, Slot slot, Map<String, Object?> payload) {
    if (!slot.isPlaced) return;
    _send({'event': event, 'action': slot.action, 'context': slot.context, 'device': deviceId, 'payload': payload});
  }

  void _send(Map<String, Object?> message) {
    final socket = _socket;
    if (socket == null) {
      _addLog('Not connected, dropped ${message['event']}');
      return;
    }
    socket.add(jsonEncode(message));
  }

  void _handleDisconnect() {
    _socket = null;
    if (status == PluginStatus.registered) status = PluginStatus.disconnected;
    _addLog('Plugin disconnected');
    _clearDisplays();
    notifyListeners();
  }

  void _handlePluginExit(Process process, int code) {
    _addLog('Plugin exited with code $code');
    if (identical(_process, process)) {
      _process = null;
      status = PluginStatus.exited;
      _clearDisplays();
    }
    notifyListeners();
  }

  void _clearDisplays() {
    for (final slot in slots) {
      slot.clearDisplay();
    }
  }

  void _restoreState() {
    if (!_stateFile.existsSync()) return;
    final state = jsonDecode(_stateFile.readAsStringSync()) as Map<String, dynamic>;
    globalSettings = (state['globalSettings'] as Map<String, dynamic>?) ?? {};
    final saved = (state['slots'] as Map<String, dynamic>?) ?? {};
    for (final slot in slots) {
      final json = saved[slot.id];
      if (json is Map<String, dynamic>) slot.restore(json);
    }
  }

  void _saveState() {
    _stateFile.writeAsStringSync(
      const JsonEncoder.withIndent('  ').convert({
        'globalSettings': globalSettings,
        'slots': {for (final slot in slots.where((slot) => slot.isPlaced)) slot.id: slot.toPersisted()},
      }),
    );
  }

  void _warn(String message) {
    warnings.add(message);
    _addLog('WARNING: $message');
  }

  void _addLog(String line) {
    log.add(line);
    if (log.length > _maxLogLines) log.removeAt(0);
    stdout.writeln(line);
    notifyListeners();
  }

  static String _randomHex() {
    final random = Random.secure();
    return List.generate(16, (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
  }
}
