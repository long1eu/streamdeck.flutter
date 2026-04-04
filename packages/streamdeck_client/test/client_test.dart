import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:test/test.dart';

ConnectionInfo _makeInfo(int port) {
  return ConnectionInfo(
    port: port,
    uuid: 'com.test.plugin',
    registerEvent: 'registerPlugin',
    info: const DeviceInfo(
      application: DeviceApplication(
        font: '',
        language: 'en',
        platform: 'mac',
        platformVersion: '14.0',
        version: '6.9',
      ),
      colors: DeviceColors(),
      devicePixelRatio: 1,
      devices: [],
      plugin: DevicePlugin(uuid: 'com.test.plugin', version: '1.0'),
    ),
  );
}

void main() {
  late HttpServer server;
  late WebSocket serverWs;
  late StreamController<String> serverMessages;
  late Client client;

  setUp(() async {
    server = await HttpServer.bind('localhost', 0);
    serverMessages = StreamController<String>.broadcast();
    final serverReady = Completer<void>();

    server.transform(WebSocketTransformer()).listen((ws) {
      serverWs = ws;
      ws.listen(
        (data) => serverMessages.add(data as String),
        onDone: () {
          if (!serverMessages.isClosed) serverMessages.close();
        },
      );
      serverReady.complete();
    });

    client = Client(_makeInfo(server.port), maxReconnectAttempts: 0);
    await client.connect();
    await serverReady.future;

    // Wait for the registration message.
    final reg = await serverMessages.stream.first;
    final regJson = jsonDecode(reg) as Map<String, dynamic>;
    expect(regJson['event'], 'registerPlugin');
  });

  tearDown(() async {
    // Disconnect client first to avoid writing to closed subjects
    // when the server drops the socket.
    await client.disconnect();
    await client.dispose();
    await server.close(force: true);
  });

  group('getSettings', () {
    test('returns DidReceiveSettingsEvent for the requested context', () async {
      serverWs.add(
        jsonEncode({
          'event': 'willAppear',
          'action': 'com.test.action',
          'context': 'ctx1',
          'device': 'dev1',
          'payload': {
            'coordinates': {'column': 0, 'row': 0},
            'settings': {'color': 'red'},
            'isInMultiAction': false,
            'controller': 'Keypad',
          },
        }),
      );

      await client.actions.firstWhere((a) => a.containsKey('ctx1'));

      final future = client.getSettings('ctx1');

      // Wait for the outgoing getSettings message.
      final sent = await serverMessages.stream
          .map((raw) => jsonDecode(raw) as Map<String, dynamic>)
          .firstWhere((msg) => msg['event'] == 'getSettings')
          .timeout(const Duration(seconds: 2));
      expect(sent['context'], 'ctx1');

      // Simulate the SD app's response.
      serverWs.add(
        jsonEncode({
          'event': 'didReceiveSettings',
          'action': 'com.test.action',
          'context': 'ctx1',
          'device': 'dev1',
          'payload': {
            'coordinates': {'column': 0, 'row': 0},
            'settings': {'color': 'blue', 'speed': 42},
            'isInMultiAction': false,
            'controller': 'Keypad',
          },
        }),
      );

      final result = await future.timeout(const Duration(seconds: 2));
      expect(result.context, 'ctx1');
      expect(result.payload.settings['color'], 'blue');
      expect(result.payload.settings['speed'], 42);
    });

    test('scoped client resolves context automatically', () async {
      serverWs.add(
        jsonEncode({
          'event': 'willAppear',
          'action': 'com.test.action',
          'context': 'ctx2',
          'device': 'dev1',
          'payload': {
            'coordinates': {'column': 1, 'row': 0},
            'settings': {},
            'isInMultiAction': false,
            'controller': 'Keypad',
          },
        }),
      );

      await client.actions.firstWhere((a) => a.containsKey('ctx2'));

      final scoped = client.scoped('ctx2');
      final future = scoped.getSettings();

      await serverMessages.stream
          .map((raw) => jsonDecode(raw) as Map<String, dynamic>)
          .firstWhere((msg) => msg['event'] == 'getSettings')
          .timeout(const Duration(seconds: 2));

      serverWs.add(
        jsonEncode({
          'event': 'didReceiveSettings',
          'action': 'com.test.action',
          'context': 'ctx2',
          'device': 'dev1',
          'payload': {
            'coordinates': {'column': 1, 'row': 0},
            'settings': {'key': 'value'},
            'isInMultiAction': false,
            'controller': 'Keypad',
          },
        }),
      );

      final result = await future.timeout(const Duration(seconds: 2));
      expect(result.context, 'ctx2');
      expect(result.payload.settings['key'], 'value');
    });

    test('errors when no context provided and not scoped', () {
      expect(client.getSettings(), throwsA(isA<ArgumentError>()));
    });
  });
}
