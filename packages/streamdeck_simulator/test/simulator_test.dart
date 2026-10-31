import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_simulator/src/plugin_bundle.dart';
import 'package:streamdeck_simulator/src/simulator.dart';

const _both = 'com.test.both';
const _keyOnly = 'com.test.key';
const _timeout = Duration(seconds: 2);
const _png = 'data:image/png;base64,AQID';

Directory _bundleDir({String binary = 'plugin.sh', String? script}) {
  final parent = Directory.systemTemp.createTempSync('simulator_test');
  final dir = Directory('${parent.path}/com.test.sdPlugin')..createSync();
  File('${dir.path}/manifest.json').writeAsStringSync(
    jsonEncode({
      'UUID': 'com.test',
      'Name': 'Test Plugin',
      'Version': '1.2.3.4',
      'CodePath': binary,
      'Actions': [
        {
          'UUID': _both,
          'Name': 'Both',
          'Controllers': ['Keypad', 'Encoder'],
        },
        {'UUID': _keyOnly, 'Name': 'Key only'},
      ],
    }),
  );
  if (script != null) {
    final file = File('${dir.path}/$binary')..writeAsStringSync(script);
    Process.runSync('chmod', ['+x', file.path]);
  }
  addTearDown(() => parent.deleteSync(recursive: true));
  return dir;
}

Future<void> _settled(bool Function() condition) async {
  final deadline = DateTime.now().add(_timeout);
  while (!condition()) {
    if (DateTime.now().isAfter(deadline)) fail('Timed out waiting for the simulator');
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

void main() {
  late Simulator simulator;

  setUp(() async {
    simulator = Simulator(PluginBundle(_bundleDir().path));
    await simulator.listen();
  });

  tearDown(() => simulator.stop());

  /// Connects a raw socket and registers, returning every message the simulator sends.
  Future<(WebSocket, StreamController<Map<String, dynamic>>)> connectRaw() async {
    final socket = await WebSocket.connect('ws://localhost:${simulator.port}');
    final messages = StreamController<Map<String, dynamic>>.broadcast();
    socket.listen((raw) => messages.add(jsonDecode(raw as String) as Map<String, dynamic>));
    addTearDown(() async {
      await socket.close();
      await messages.close();
    });
    socket.add(jsonEncode({'event': Simulator.registerEvent, 'uuid': simulator.pluginUuid}));
    await _settled(() => simulator.status == PluginStatus.registered);
    return (socket, messages);
  }

  Client realClient() {
    final client = Client(
      RegistrationParameters(
        port: simulator.port,
        pluginUuid: simulator.pluginUuid,
        registerEvent: Simulator.registerEvent,
        info: RegistrationInfo.fromJson(jsonDecode(jsonEncode(simulator.registrationInfo)) as Map<String, dynamic>),
      ),
    );
    addTearDown(client.dispose);
    return client;
  }

  group('with the real client', () {
    test('it registers and sees the simulated Stream Deck +', () async {
      final client = realClient();
      await client.connect();

      await _settled(() => simulator.status == PluginStatus.registered);
      final devices = await client.devices.firstWhere((devices) => devices.isNotEmpty).timeout(_timeout);

      expect(devices[Simulator.deviceId]!.type, DeviceType.streamDeckPlus);
      expect(simulator.warnings, isEmpty);
    });

    test('placed actions arrive as willAppear with the right controller and position', () async {
      final client = realClient();
      await client.connect();
      await _settled(() => simulator.status == PluginStatus.registered);

      simulator.place(simulator.slotById('key-2-1'), _both);
      final action = await client.actions.map((a) => a.values).firstWhere((a) => a.isNotEmpty).timeout(_timeout);

      expect(action.single.id, 'both');
      expect(action.single.payload.controller, Controller.keypad);
      expect(action.single.payload.coordinates, const Coordinates(column: 2, row: 1));
    });

    test('every input arrives as its typed event', () async {
      final client = realClient();
      await client.connect();
      await _settled(() => simulator.status == PluginStatus.registered);
      final key = simulator.slotById('key-0-0');
      final dial = simulator.slotById('encoder-1');
      simulator
        ..place(key, _both)
        ..place(dial, _both);
      await client.actions.firstWhere((a) => a.length == 2).timeout(_timeout);

      final received = <ActionEvent>[];
      final subscription = client.events.whereType<ActionEvent>().listen(received.add);
      addTearDown(subscription.cancel);

      simulator
        ..keyDown(key)
        ..keyUp(key)
        ..dialDown(dial)
        ..dialUp(dial)
        ..dialRotate(dial, -3, pressed: true)
        ..touchTap(dial, 120, 40, hold: true);
      await _settled(() => received.length == 6);

      expect(received.map((event) => event.runtimeType.toString()).toList(), [
        contains('KeyDownEvent'),
        contains('KeyUpEvent'),
        contains('DialDownEvent'),
        contains('DialUpEvent'),
        contains('DialRotateEvent'),
        contains('TouchTapEvent'),
      ]);
      final rotate = received[4] as DialRotateEvent;
      expect(rotate.payload.ticks, -3);
      expect(rotate.payload.pressed, isTrue);
      final tap = received[5] as TouchTapEvent;
      expect(tap.payload.tapPos, [120, 40]);
      expect(tap.payload.hold, isTrue);
      expect(tap.payload.coordinates, const Coordinates(column: 1, row: 0));
    });

    test('settings and global settings round trip, with no protocol warnings', () async {
      final client = realClient();
      await client.connect();
      await _settled(() => simulator.status == PluginStatus.registered);
      simulator.place(simulator.slotById('key-0-0'), _both);
      final context = (await client.actions.firstWhere((a) => a.isNotEmpty).timeout(_timeout)).keys.single;
      final action = client.forAction(context);

      action.setSettings(settings: {'count': 7});
      final settings = await action.getSettings().timeout(_timeout);
      client.setGlobalSettings(settings: {'url': 'x'});
      final global = await client.getGlobalSettings().timeout(_timeout);
      final secrets = await client.getSecrets().timeout(_timeout);

      expect(settings.payload.settings, {'count': 7});
      expect(global.settings, {'url': 'x'});
      expect(secrets.secrets, isEmpty);
      expect(simulator.warnings, isEmpty);
    });

    test('tiles from setImage and setFeedback are stored', () async {
      final client = realClient();
      await client.connect();
      await _settled(() => simulator.status == PluginStatus.registered);
      final key = simulator.slotById('key-0-0');
      final dial = simulator.slotById('encoder-0');
      simulator
        ..place(key, _both)
        ..place(dial, _both);
      await client.actions.firstWhere((a) => a.length == 2).timeout(_timeout);
      final bytes = UriData.parse(_png).contentAsBytes();

      client.forAction(key.context!).setImage(data: bytes);
      client.forAction(dial.context!).setFeedback(data: bytes);
      await _settled(() => key.image != null && dial.image != null);

      expect(key.image, bytes);
      expect(dial.image, bytes);
      expect(key.frames, 1);
      expect(simulator.warnings, isEmpty);
    });
  });

  group('event shapes follow Elgato\'s SDK types', () {
    Future<Map<String, dynamic>> capture(
      StreamController<Map<String, dynamic>> messages,
      String event,
      void Function() action,
    ) {
      final next = messages.stream.firstWhere((message) => message['event'] == event).timeout(_timeout);
      action();
      return next;
    }

    test('an action event names the action, context and device', () async {
      final (_, messages) = await connectRaw();
      final key = simulator.slotById('key-1-0');

      final message = await capture(messages, 'willAppear', () => simulator.place(key, _both));

      expect(message['action'], _both);
      expect(message['context'], key.context);
      expect(message['device'], Simulator.deviceId);
      expect(message['payload'], {
        'controller': 'Keypad',
        'coordinates': {'column': 1, 'row': 0},
        'isInMultiAction': false,
        'resources': <String, dynamic>{},
        'settings': <String, dynamic>{},
        'state': 0,
      });
    });

    test('dialRotate has ticks and pressed', () async {
      final (_, messages) = await connectRaw();
      final dial = simulator.slotById('encoder-2');
      simulator.place(dial, _both);

      final message = await capture(messages, 'dialRotate', () => simulator.dialRotate(dial, 2));

      expect(message['payload'], {
        'controller': 'Encoder',
        'coordinates': {'column': 2, 'row': 0},
        'resources': <String, dynamic>{},
        'settings': <String, dynamic>{},
        'ticks': 2,
        'pressed': false,
      });
    });

    test('touchTap has tapPos and hold', () async {
      final (_, messages) = await connectRaw();
      final dial = simulator.slotById('encoder-0');
      simulator.place(dial, _both);

      final message = await capture(messages, 'touchTap', () => simulator.touchTap(dial, 3, 4));

      expect((message['payload'] as Map)['tapPos'], [3, 4]);
      expect((message['payload'] as Map)['hold'], isFalse);
    });

    test('deviceDidConnect is sent on registration', () async {
      final socket = await WebSocket.connect('ws://localhost:${simulator.port}');
      addTearDown(socket.close);
      final first = socket.first;
      socket.add(jsonEncode({'event': Simulator.registerEvent, 'uuid': simulator.pluginUuid}));

      final message = jsonDecode(await first.timeout(_timeout) as String) as Map<String, dynamic>;

      expect(message['event'], 'deviceDidConnect');
      expect((message['deviceInfo'] as Map)['type'], 7);
    });

    test('placed actions reappear when a plugin registers', () async {
      simulator.place(simulator.slotById('key-0-0'), _both);
      final socket = await WebSocket.connect('ws://localhost:${simulator.port}');
      addTearDown(socket.close);
      final events = socket.map((raw) => (jsonDecode(raw as String) as Map<String, dynamic>)['event']);
      final appeared = events.firstWhere((event) => event == 'willAppear');

      socket.add(jsonEncode({'event': Simulator.registerEvent, 'uuid': simulator.pluginUuid}));

      expect(await appeared.timeout(_timeout), 'willAppear');
    });
  });

  group('it warns about what the real app might treat differently', () {
    Future<void> sendAndExpectWarning(WebSocket socket, Map<String, Object?> command, String warning) async {
      socket.add(jsonEncode(command));
      await _settled(() => simulator.warnings.isNotEmpty);
      expect(simulator.warnings.single, contains(warning));
    }

    test('a global command with an action context', () async {
      final (socket, _) = await connectRaw();

      await sendAndExpectWarning(socket, {'event': 'getGlobalSettings', 'context': 'action'}, 'plugin UUID');
    });

    test('a command for an action that is not visible', () async {
      final (socket, _) = await connectRaw();

      await sendAndExpectWarning(socket, {'event': 'showOk', 'context': 'gone'}, 'not a visible action');
    });

    test('an unknown command', () async {
      final (socket, _) = await connectRaw();

      await sendAndExpectWarning(socket, {'event': 'setBanana'}, 'Unknown command');
    });

    test('an image that is not a data URI', () async {
      final (socket, _) = await connectRaw();
      final key = simulator.slotById('key-0-0');
      simulator.place(key, _both);

      await sendAndExpectWarning(socket, {
        'event': 'setImage',
        'context': key.context,
        'payload': {'image': 'file.png'},
      }, 'not an image data URI');
    });

    test('a data URI with broken contents', () async {
      final (socket, _) = await connectRaw();
      final key = simulator.slotById('key-0-0');
      simulator.place(key, _both);

      await sendAndExpectWarning(socket, {
        'event': 'setImage',
        'context': key.context,
        'payload': {'image': 'data:image/png;base64,@@@'},
      }, 'invalid image data');
    });

    group('a tile that is not the size of its display', () {
      String pngDataUri(int width, int height) {
        final bytes = _PngHeader(width, height);
        return 'data:image/png;base64,${base64Encode(bytes.toBytes())}';
      }

      test('a key image warns once, however many frames repeat it', () async {
        final (socket, _) = await connectRaw();
        final key = simulator.slotById('key-0-0');
        simulator.place(key, _both);

        for (var i = 0; i < 3; i++) {
          socket.add(
            jsonEncode({
              'event': 'setImage',
              'context': key.context,
              'payload': {'image': pngDataUri(114, 114)},
            }),
          );
        }
        await _settled(() => key.frames == 3);

        expect(key.imageSize, (114, 114));
        expect(simulator.warnings.single, allOf(contains('114x114'), contains('120x120')));
      });

      test('a dial image of the wrong size warns', () async {
        final (socket, _) = await connectRaw();
        final dial = simulator.slotById('encoder-0');
        simulator.place(dial, _both);

        socket.add(
          jsonEncode({
            'event': 'setFeedback',
            'context': dial.context,
            'payload': {'canvas': pngDataUri(196, 96)},
          }),
        );
        await _settled(() => dial.frames == 1);

        expect(simulator.warnings.single, allOf(contains('196x96'), contains('200x100')));
      });

      test('images of the right size do not warn', () async {
        final (socket, _) = await connectRaw();
        final key = simulator.slotById('key-0-0');
        final dial = simulator.slotById('encoder-0');
        simulator
          ..place(key, _both)
          ..place(dial, _both);

        socket
          ..add(
            jsonEncode({
              'event': 'setImage',
              'context': key.context,
              'payload': {'image': pngDataUri(120, 120)},
            }),
          )
          ..add(
            jsonEncode({
              'event': 'setFeedback',
              'context': dial.context,
              'payload': {'canvas': pngDataUri(200, 100)},
            }),
          );
        await _settled(() => key.frames == 1 && dial.frames == 1);

        expect(simulator.warnings, isEmpty);
      });

      test('an image that is not a PNG is not size checked', () async {
        final (socket, _) = await connectRaw();
        final key = simulator.slotById('key-0-0');
        simulator.place(key, _both);

        socket.add(
          jsonEncode({
            'event': 'setImage',
            'context': key.context,
            'payload': {'image': _png},
          }),
        );
        await _settled(() => key.frames == 1);

        expect(key.imageSize, isNull);
        expect(simulator.warnings, isEmpty);
      });
    });

    test('setFeedback on a key', () async {
      final (socket, _) = await connectRaw();
      final key = simulator.slotById('key-0-0');
      simulator.place(key, _both);

      await sendAndExpectWarning(socket, {
        'event': 'setFeedback',
        'context': key.context,
        'payload': {'canvas': _png},
      }, 'which is a key');
    });

    test('invalid JSON', () async {
      final (socket, _) = await connectRaw();
      socket.add('not json');

      await _settled(() => simulator.warnings.isNotEmpty);
      expect(simulator.warnings.single, contains('invalid JSON'));
    });

    test('a first message that is not a valid registration closes the socket', () async {
      final socket = await WebSocket.connect('ws://localhost:${simulator.port}');
      final closed = socket.drain<void>();

      socket.add(jsonEncode({'event': Simulator.registerEvent, 'uuid': 'wrong'}));

      await closed.timeout(_timeout);
      expect(simulator.status, isNot(PluginStatus.registered));
      expect(simulator.warnings.single, contains('valid registration'));
    });
  });

  group('placing actions', () {
    test('an action that does not fit the control is refused', () {
      expect(() => simulator.place(simulator.slotById('encoder-0'), _keyOnly), throwsArgumentError);
    });

    test('an action the manifest does not list is refused', () {
      expect(() => simulator.place(simulator.slotById('key-0-0'), 'no.such'), throwsArgumentError);
    });

    test('an unknown slot is refused', () {
      expect(() => simulator.slotById('key-9-9'), throwsArgumentError);
    });

    test('replacing an action tells the plugin the old one disappeared', () async {
      final (_, messages) = await connectRaw();
      final key = simulator.slotById('key-0-0');
      simulator.place(key, _both);
      final oldContext = key.context;
      final gone = messages.stream.firstWhere((message) => message['event'] == 'willDisappear').timeout(_timeout);

      simulator.place(key, _keyOnly);

      expect((await gone)['context'], oldContext);
      expect(key.context, isNot(oldContext));
    });

    test('showAlert shows and then clears', () async {
      final (socket, _) = await connectRaw();
      final key = simulator.slotById('key-0-0');
      simulator.place(key, _both);

      socket.add(jsonEncode({'event': 'showAlert', 'context': key.context}));
      await _settled(() => key.flash == 'alert');

      await _settled(() => key.flash == null);
    }, timeout: const Timeout(Duration(seconds: 5)));
  });

  group('saved state', () {
    test('placements and settings survive a new simulator on the same bundle', () async {
      final (socket, _) = await connectRaw();
      final key = simulator.slotById('key-3-1');
      simulator.place(key, _both);
      socket.add(
        jsonEncode({
          'event': 'setSettings',
          'context': key.context,
          'payload': {'count': 9},
        }),
      );
      await _settled(() => key.settings['count'] == 9);

      final reopened = Simulator(simulator.bundle);
      final restored = reopened.slotById('key-3-1');

      expect(restored.action, _both);
      expect(restored.context, key.context);
      expect(restored.settings, {'count': 9});
    });

    test('a placement whose action left the manifest is removed on registration', () async {
      final key = simulator.slotById('key-0-0');
      simulator.place(key, _both);
      final manifest = File('${simulator.bundle.directory.path}/manifest.json');
      final json = jsonDecode(manifest.readAsStringSync()) as Map<String, dynamic>;
      manifest.writeAsStringSync(jsonEncode({...json, 'Actions': <Object>[]}));

      await connectRaw();

      expect(key.isPlaced, isFalse);
      expect(simulator.warnings.single, contains('no longer has'));
    });
  });

  group('the plugin process', () {
    test('it gets the same arguments the Stream Deck app passes', () async {
      final dir = _bundleDir(script: '#!/bin/sh\nprintf "%s\\n" "\$@" > "\$(dirname "\$0")/args.txt"\nexit 0\n');
      final launched = Simulator(PluginBundle(dir.path));
      await launched.listen();
      addTearDown(launched.stop);

      await launched.launchPlugin();
      await _settled(() => launched.status == PluginStatus.exited);

      final args = File('${dir.path}/args.txt').readAsLinesSync();
      expect(args.sublist(0, 6), [
        '-port',
        '${launched.port}',
        '-pluginUUID',
        launched.pluginUuid,
        '-registerEvent',
        Simulator.registerEvent,
      ]);
      expect(args[6], '-info');
      final info = jsonDecode(args[7]) as Map<String, dynamic>;
      expect((info['plugin'] as Map)['uuid'], 'com.test');
    });

    test('its output reaches the log and its exit is reported', () async {
      final dir = _bundleDir(script: '#!/bin/sh\necho hello from plugin\nexit 3\n');
      final launched = Simulator(PluginBundle(dir.path));
      await launched.listen();
      addTearDown(launched.stop);

      await launched.launchPlugin();
      await _settled(() => launched.status == PluginStatus.exited);
      await _settled(() => launched.log.any((line) => line.contains('hello from plugin')));

      expect(launched.log.any((line) => line.contains('exited with code 3')), isTrue);
    });

    test('a missing binary fails with a clear error', () {
      expect(simulator.launchPlugin, throwsA(isA<FileSystemException>()));
    });

    test('restart replaces a running plugin without reporting it as exited', () async {
      final dir = _bundleDir(script: '#!/bin/sh\nexec sleep 30\n');
      final launched = Simulator(PluginBundle(dir.path));
      await launched.listen();
      addTearDown(launched.stop);
      await launched.launchPlugin();

      await launched.restartPlugin();

      expect(launched.status, PluginStatus.waiting);
    });

    test('restart forgets the previous run\'s warnings', () async {
      final dir = _bundleDir(script: '#!/bin/sh\nexec sleep 30\n');
      final launched = Simulator(PluginBundle(dir.path));
      await launched.listen();
      addTearDown(launched.stop);
      await launched.launchPlugin();
      launched.warnings.add('from the previous build');

      await launched.restartPlugin();

      expect(launched.warnings, isEmpty);
    });

    test('tiles clear when the plugin disconnects', () async {
      final (socket, _) = await connectRaw();
      final key = simulator.slotById('key-0-0');
      simulator.place(key, _both);
      socket.add(
        jsonEncode({
          'event': 'setImage',
          'context': key.context,
          'payload': {'image': _png},
        }),
      );
      await _settled(() => key.image != null);

      await socket.close();

      await _settled(() => simulator.status == PluginStatus.disconnected);
      expect(key.image, isNull);
      expect(key.isPlaced, isTrue);
    });
  });

  group('PluginBundle', () {
    test('a directory with no manifest gives a clear error', () {
      final empty = Directory.systemTemp.createTempSync('simulator_empty');
      addTearDown(() => empty.deleteSync(recursive: true));

      expect(() => PluginBundle(empty.path).readManifest(), throwsA(isA<FormatException>()));
    });

    test('a manifest with no code path gives a clear error', () {
      final dir = _bundleDir();
      File('${dir.path}/manifest.json').writeAsStringSync('{"UUID": "x"}');

      expect(() => PluginBundle(dir.path).binary, throwsA(isA<FormatException>()));
    });

    test('CodePathMac wins over CodePath', () {
      final dir = _bundleDir();
      File('${dir.path}/manifest.json').writeAsStringSync('{"CodePath": "a", "CodePathMac": "b"}');

      expect(PluginBundle(dir.path).binary.path, endsWith('/b'));
    });

    test('an action with no Controllers defaults to Keypad', () {
      final action = PluginBundle(_bundleDir().path).actions.firstWhere((action) => action.uuid == _keyOnly);

      expect(action.fits('Keypad'), isTrue);
      expect(action.fits('Encoder'), isFalse);
    });
  });
}

/// Just enough of a PNG for its header to give a size.
class _PngHeader {
  _PngHeader(this.width, this.height);

  final int width;
  final int height;

  Uint8List toBytes() {
    final data = ByteData(24);
    const signature = [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A];
    for (var i = 0; i < signature.length; i++) {
      data.setUint8(i, signature[i]);
    }
    data
      ..setUint32(16, width)
      ..setUint32(20, height);
    return data.buffer.asUint8List();
  }
}

extension on Stream<StreamDeckEvent> {
  Stream<T> whereType<T>() => where((event) => event is T).cast<T>();
}
