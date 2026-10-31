import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:test/test.dart';

const _launchUuid = 'launch-uuid';

RegistrationParameters _makeInfo(int port) {
  return RegistrationParameters(
    port: port,
    pluginUuid: _launchUuid,
    registerEvent: 'registerPlugin',
    info: const RegistrationInfo(
      application: ApplicationInfo(font: '', language: 'en', platform: 'mac', platformVersion: '14.0', version: '6.9'),
      colors: ThemeColors(),
      devicePixelRatio: 1,
      devices: [],
      plugin: PluginInfo(uuid: 'com.test.plugin', version: '1.0'),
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

      final future = client.forAction('ctx1').getSettings();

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

    test('an action client sends its own context', () async {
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

      final future = client.forAction('ctx2').getSettings();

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
  });

  group('plugin-wide commands', () {
    test('getGlobalSettings uses the plugin UUID', () async {
      final sent = nextSent('getGlobalSettings');
      client.forAction('action-ctx').plugin.getGlobalSettings().ignore();
      expect((await sent)['context'], _launchUuid);
    });

    test('setGlobalSettings uses the plugin UUID and sends the settings as payload', () async {
      final sent = nextSent('setGlobalSettings');
      client.forAction('action-ctx').plugin.setGlobalSettings(settings: {'a': 1});
      final message = await sent;
      expect(message['context'], _launchUuid);
      expect(message['payload'], {'a': 1});
    });

    test('switchToProfile uses the plugin UUID and names the device', () async {
      final sent = nextSent('switchToProfile');
      client.switchToProfile(device: 'dev1', profile: 'p');
      final message = await sent;
      expect(message['context'], _launchUuid);
      expect(message['device'], 'dev1');
      expect(message['payload'], {'profile': 'p'});
    });

    test('getSecrets uses the plugin UUID and completes on the reply', () async {
      final sent = nextSent('getSecrets');
      final result = client.getSecrets();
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

  group('openUrl and logMessage', () {
    test('openUrl sends no context', () async {
      final sent = nextSent('openUrl');
      client.openUrl('https://example.com');
      final message = await sent;
      expect(message.containsKey('context'), isFalse);
      expect(message['payload'], {'url': 'https://example.com'});
    });

    test('logMessage sends no context', () async {
      final sent = nextSent('logMessage');
      client.logMessage('hello');
      final message = await sent;
      expect(message.containsKey('context'), isFalse);
      expect(message['payload'], {'message': 'hello'});
    });
  });

  group('action commands', () {
    Future<void> expectSent(String event, void Function(ActionClient) send, {Object? payload}) async {
      final sent = nextSent(event);
      send(client.forAction('action-ctx'));
      final message = await sent;
      expect(message['context'], 'action-ctx');
      if (payload == null) {
        expect(message.containsKey('payload'), isFalse);
      } else {
        expect(message['payload'], payload);
      }
    }

    test('setImage sends a data URI as image', () async {
      await expectSent(
        'setImage',
        (a) => a.setImage(data: Uint8List.fromList([1, 2, 3]), mimeType: 'image/png'),
        payload: {'image': 'data:image/png;base64,AQID'},
      );
    });

    test('setFeedback sends a data URI as canvas', () async {
      await expectSent(
        'setFeedback',
        (a) => a.setFeedback(data: Uint8List.fromList([1, 2, 3]), mimeType: 'image/png'),
        payload: {'canvas': 'data:image/png;base64,AQID'},
      );
    });

    test('setSettings sends the settings as payload', () async {
      await expectSent('setSettings', (a) => a.setSettings(settings: {'a': 1}), payload: {'a': 1});
    });

    test('showAlert and showOk carry no payload', () async {
      await expectSent('showAlert', (a) => a.showAlert());
      await expectSent('showOk', (a) => a.showOk());
    });

    test('setState sends the state', () async {
      await expectSent('setState', (a) => a.setState(state: 1), payload: {'state': 1});
    });

    test('setResources sends the resources as payload', () async {
      await expectSent('setResources', (a) => a.setResources(resources: {'a': 'b'}), payload: {'a': 'b'});
    });

    test('setTriggerDescription leaves out labels that are not set', () async {
      await expectSent(
        'setTriggerDescription',
        (a) => a.setTriggerDescription(rotate: 'Turn'),
        payload: {'rotate': 'Turn'},
      );
    });

    test('sendToPropertyInspector sends the payload', () async {
      await expectSent(
        'sendToPropertyInspector',
        (a) => a.sendToPropertyInspector(payload: {'a': 1}),
        payload: {'a': 1},
      );
    });

    test('nothing is sent while disconnected', () async {
      final action = client.forAction('action-ctx');
      await client.disconnect();
      action.showAlert();
      expect(client.isConnected, isFalse);
    });
  });

  group('incoming events', () {
    Map<String, Object?> willAppear(String context) => {
      'event': 'willAppear',
      'action': 'com.test.action',
      'context': context,
      'device': 'dev1',
      'payload': {
        'coordinates': {'column': 0, 'row': 0},
        'controller': 'Encoder',
      },
    };

    test('willAppear arrives as a WillAppearEvent and is tracked as ActionInfo', () async {
      final event = client.events.first;
      serverWs.add(jsonEncode(willAppear('ctx1')));

      expect(await event.timeout(const Duration(seconds: 2)), isA<WillAppearEvent>());
      final action = client.actions.value['ctx1'];
      expect(action, isA<ActionInfo>());
      expect(action!.id, 'action');
      expect(action.payload.controller, Controller.encoder);
    });

    test('willDisappear stops tracking the action', () async {
      serverWs.add(jsonEncode(willAppear('ctx1')));
      await client.actions.firstWhere((a) => a.containsKey('ctx1')).timeout(const Duration(seconds: 2));

      serverWs.add(jsonEncode({...willAppear('ctx1'), 'event': 'willDisappear'}));

      await client.actions.firstWhere((a) => a.isEmpty).timeout(const Duration(seconds: 2));
    });

    test('an action only sees its own events, including property inspector messages', () async {
      final received = <ActionEvent>[];
      final subscription = client.forAction('mine').events.listen(received.add);
      addTearDown(subscription.cancel);

      serverWs.add(jsonEncode({'event': 'sendToPlugin', 'action': 'com.test.action', 'context': 'other'}));
      serverWs.add(jsonEncode({'event': 'sendToPlugin', 'action': 'com.test.action', 'context': 'mine'}));
      await client.events
          .whereType<SendToPluginEvent>()
          .where((e) => e.context == 'mine')
          .first
          .timeout(const Duration(seconds: 2));

      expect(received, hasLength(1));
      expect(received.single, isA<SendToPluginEvent>());
    });

    test('a connected device is tracked and a changed one replaced', () async {
      Map<String, Object?> device(String event, int columns) => {
        'event': event,
        'device': 'dev1',
        'deviceInfo': {
          'name': 'Deck',
          'type': 7,
          'size': {'columns': columns, 'rows': 2},
        },
      };

      serverWs.add(jsonEncode(device('deviceDidConnect', 4)));
      await client.devices.firstWhere((d) => d.containsKey('dev1')).timeout(const Duration(seconds: 2));
      expect(client.devices.value['dev1']!.type, DeviceType.streamDeckPlus);

      serverWs.add(jsonEncode(device('deviceDidChange', 5)));
      await client.devices.firstWhere((d) => d['dev1']?.size.columns == 5).timeout(const Duration(seconds: 2));
    });

    test('a disconnected device stops being tracked', () async {
      serverWs.add(
        jsonEncode({
          'event': 'deviceDidConnect',
          'device': 'dev1',
          'deviceInfo': {
            'name': 'Deck',
            'type': 7,
            'size': {'columns': 4, 'rows': 2},
          },
        }),
      );
      await client.devices.firstWhere((d) => d.containsKey('dev1')).timeout(const Duration(seconds: 2));

      serverWs.add(jsonEncode({'event': 'deviceDidDisconnect', 'device': 'dev1'}));

      await client.devices.firstWhere((d) => d.isEmpty).timeout(const Duration(seconds: 2));
    });

    test('an unknown event is ignored and later events still arrive', () async {
      final next = client.events.first;
      serverWs.add(jsonEncode({'event': 'someFutureEvent'}));
      serverWs.add(jsonEncode({'event': 'systemDidWakeUp'}));

      expect(await next.timeout(const Duration(seconds: 2)), isA<SystemDidWakeUpEvent>());
    });

    test('malformed JSON is ignored and later events still arrive', () async {
      final next = client.events.first;
      serverWs.add('not json');
      serverWs.add(jsonEncode({'event': 'systemDidWakeUp'}));

      expect(await next.timeout(const Duration(seconds: 2)), isA<SystemDidWakeUpEvent>());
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
      expect(refused.state.value, ClientState.disconnected);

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

      await client.state.firstWhere((s) => s == ClientState.disconnected).timeout(const Duration(seconds: 2));
      expect(client.actions.value, isEmpty);
    });
  });
}
