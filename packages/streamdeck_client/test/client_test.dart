import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:test/test.dart';

const _launchUuid = 'launch-uuid';

ConnectionInfo _makeInfo(int port) {
  return ConnectionInfo(
    port: port,
    uuid: _launchUuid,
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

    client = Client(_makeInfo(server.port));
    await client.connect();
    await serverReady.future;

    // Wait for the registration message.
    final reg = await serverMessages.stream.first;
    final regJson = jsonDecode(reg) as Map<String, dynamic>;
    expect(regJson['event'], 'registerPlugin');
  });

  Future<Map<String, dynamic>> nextSent(String event) {
    return serverMessages.stream
        .map((raw) => jsonDecode(raw) as Map<String, dynamic>)
        .firstWhere((msg) => msg['event'] == event)
        .timeout(const Duration(seconds: 2));
  }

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

  group('plugin-wide commands sent through a scoped client', () {
    test('getGlobalSettings uses the plugin UUID, not the action context', () async {
      final sent = nextSent('getGlobalSettings');
      client.scoped('action-ctx').getGlobalSettings().ignore();
      expect((await sent)['context'], _launchUuid);
    });

    test('setGlobalSettings uses the plugin UUID, not the action context', () async {
      final sent = nextSent('setGlobalSettings');
      client.scoped('action-ctx').setGlobalSettings(settings: {'a': 1});
      expect((await sent)['context'], _launchUuid);
    });

    test('switchToProfile uses the plugin UUID, not the action context', () async {
      final sent = nextSent('switchToProfile');
      client.scoped('action-ctx').switchToProfile(device: 'dev1', profile: 'p');
      expect((await sent)['context'], _launchUuid);
    });

    test('getSecrets uses the plugin UUID and completes on the reply', () async {
      final sent = nextSent('getSecrets');
      final result = client.scoped('action-ctx').getSecrets();
      expect((await sent)['context'], _launchUuid);

      serverWs.add(
        jsonEncode({
          'event': 'didReceiveSecrets',
          'payload': {
            'secrets': {'key': 'value'},
          },
        }),
      );

      expect((await result.timeout(const Duration(seconds: 2))).secrets, {'key': 'value'});
    });
  });

  group('connection lifecycle', () {
    test('a failed connect can be retried instead of staying connecting', () async {
      final plainHttp = await HttpServer.bind('localhost', 0);
      addTearDown(() => plainHttp.close(force: true));
      plainHttp.listen((request) {
        request.response.statusCode = HttpStatus.ok;
        request.response.close();
      });
      final refused = Client(_makeInfo(plainHttp.port));
      addTearDown(refused.dispose);

      await expectLater(refused.connect(), throwsA(isA<WebSocketException>()));
      expect(refused.connection.value, Connection.disconnected);

      await expectLater(refused.connect(), throwsA(isA<WebSocketException>()));
    });

    test('the socket closing reports disconnected and clears actions', () async {
      serverWs.add(
        jsonEncode({
          'event': 'willAppear',
          'action': 'com.test.action',
          'context': 'ctx1',
          'device': 'dev1',
          'payload': {
            'coordinates': {'column': 0, 'row': 0},
          },
        }),
      );
      await client.actions.firstWhere((a) => a.containsKey('ctx1')).timeout(const Duration(seconds: 2));

      await serverWs.close();

      await client.connection.firstWhere((s) => s == Connection.disconnected).timeout(const Duration(seconds: 2));
      expect(client.actions.value, isEmpty);
    });
  });
}
