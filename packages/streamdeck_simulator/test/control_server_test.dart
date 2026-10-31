import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_simulator/src/control_server.dart';
import 'package:streamdeck_simulator/src/plugin_bundle.dart';
import 'package:streamdeck_simulator/src/simulator.dart';

const _action = 'com.test.both';

void main() {
  late Simulator simulator;
  late ControlServer control;
  late HttpClient http;
  late List<Map<String, dynamic>> received;

  setUp(() async {
    final parent = Directory.systemTemp.createTempSync('control_test');
    addTearDown(() => parent.deleteSync(recursive: true));
    final dir = Directory('${parent.path}/com.test.sdPlugin')..createSync();
    File('${dir.path}/manifest.json').writeAsStringSync(
      jsonEncode({
        'UUID': 'com.test',
        'CodePath': 'missing',
        'Actions': [
          {
            'UUID': _action,
            'Name': 'Both',
            'Controllers': ['Keypad', 'Encoder'],
          },
        ],
      }),
    );
    simulator = Simulator(PluginBundle(dir.path));
    await simulator.listen();
    control = ControlServer(simulator);
    await control.start(0);
    http = HttpClient();

    received = [];
    final socket = await WebSocket.connect('ws://localhost:${simulator.port}');
    socket.listen((raw) => received.add(jsonDecode(raw as String) as Map<String, dynamic>));
    socket.add(jsonEncode({'event': Simulator.registerEvent, 'uuid': simulator.pluginUuid}));
    addTearDown(socket.close);
    while (simulator.status != PluginStatus.registered) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
  });

  tearDown(() async {
    http.close(force: true);
    await control.stop();
    await simulator.stop();
  });

  Future<(int, List<int>)> request(String method, String path, [String? body]) async {
    final request = await http.open(method, 'localhost', control.port, path);
    if (body != null) request.write(body);
    final response = await request.close();
    final bytes = await response.fold<List<int>>([], (all, chunk) => all..addAll(chunk));
    return (response.statusCode, bytes);
  }

  Future<(int, Map<String, dynamic>)> jsonRequest(String method, String path, [String? body]) async {
    final (status, bytes) = await request(method, path, body);
    return (status, jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>);
  }

  Future<Map<String, dynamic>> nextEvent(String event) async {
    final deadline = DateTime.now().add(const Duration(seconds: 2));
    while (DateTime.now().isBefore(deadline)) {
      final found = received.where((message) => message['event'] == event);
      if (found.isNotEmpty) return found.last;
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    fail('The plugin never received $event');
  }

  Future<void> place(String slot) async {
    final (status, _) = await jsonRequest('POST', '/slots/$slot/place', jsonEncode({'action': _action}));
    expect(status, HttpStatus.ok);
  }

  test('GET /state reports the slots and actions', () async {
    final (status, state) = await jsonRequest('GET', '/state');

    expect(status, HttpStatus.ok);
    expect(state['status'], 'registered');
    expect(state['slots'], hasLength(12));
    expect((state['actions'] as List).single, containsPair('uuid', _action));
  });

  test('place and remove reach the plugin', () async {
    await place('key-0-0');
    expect((await nextEvent('willAppear'))['action'], _action);

    final (status, _) = await jsonRequest('POST', '/slots/key-0-0/remove');

    expect(status, HttpStatus.ok);
    expect((await nextEvent('willDisappear'))['action'], _action);
    expect(simulator.slotById('key-0-0').isPlaced, isFalse);
  });

  test('key and dial input reach the plugin', () async {
    await place('key-0-0');
    await place('encoder-0');

    for (final (slot, command) in [
      ('key-0-0', 'keyDown'),
      ('key-0-0', 'keyUp'),
      ('encoder-0', 'dialDown'),
      ('encoder-0', 'dialUp'),
    ]) {
      await jsonRequest('POST', '/slots/$slot/$command');
      expect((await nextEvent(command))['event'], command);
    }
  });

  test('dialRotate and touchTap pass their values', () async {
    await place('encoder-0');

    await jsonRequest('POST', '/slots/encoder-0/dialRotate', '{"ticks": -2, "pressed": true}');
    final rotate = (await nextEvent('dialRotate'))['payload'] as Map<String, dynamic>;
    expect(rotate['ticks'], -2);
    expect(rotate['pressed'], isTrue);

    await jsonRequest('POST', '/slots/encoder-0/touchTap', '{"x": 10, "y": 20, "hold": true}');
    final tap = (await nextEvent('touchTap'))['payload'] as Map<String, dynamic>;
    expect(tap['tapPos'], [10, 20]);
    expect(tap['hold'], isTrue);
  });

  test('GET image returns the tile bytes, or 404 before there are any', () async {
    final (before, _) = await jsonRequest('GET', '/slots/key-0-0/image');
    expect(before, HttpStatus.notFound);

    final image = [1, 2, 3];
    simulator.slotById('key-0-0').image = .fromList(image);

    final (status, bytes) = await request('GET', '/slots/key-0-0/image');
    expect(status, HttpStatus.ok);
    expect(bytes, image);
  });

  test('bad requests get a 400 with a reason', () async {
    await place('encoder-0');

    for (final (path, body, reason) in [
      ('/slots/nope/keyDown', null, 'No slot'),
      ('/slots/key-0-0/place', '{}', 'needs'),
      ('/slots/key-0-0/place', '{"action": "no.such"}', 'no action'),
      ('/slots/encoder-0/dialRotate', '{"ticks": "x"}', 'needs'),
      ('/slots/encoder-0/touchTap', '{"x": 1}', 'needs'),
      ('/slots/key-0-0/fly', null, 'Unknown command'),
      ('/slots/key-0-0/place', 'not json', 'Unexpected'),
      ('/slots/key-0-0/place', '[1]', 'JSON object'),
    ]) {
      final (status, response) = await jsonRequest('POST', path, body);
      expect(status, HttpStatus.badRequest, reason: path);
      expect(response['error'], contains(reason), reason: path);
    }
  });

  test('unknown routes and wrong methods are refused', () async {
    final (missing, _) = await jsonRequest('GET', '/nope');
    expect(missing, HttpStatus.notFound);

    final (wrongMethod, _) = await jsonRequest('GET', '/slots/key-0-0/keyDown');
    expect(wrongMethod, HttpStatus.methodNotAllowed);
  });
}
