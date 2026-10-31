import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

import 'helpers.dart';

final _registration = RegistrationParameters.fromArgs([
  '-port',
  '1',
  '-pluginUUID',
  'launch-uuid',
  '-registerEvent',
  'reg',
  '-info',
  '{"application":{"font":"Arial","language":"en","platform":"mac","platformVersion":"14.0","version":"6.9"},'
      '"colors":{},"devicePixelRatio":1,"devices":[],"plugin":{"uuid":"com.example","version":"1.0"}}',
]);

final _manifest = Manifest(
  uuid: 'com.example',
  name: 'Test',
  description: 'desc',
  icon: 'icon',
  version: '1.0.0.0',
  codePath: 'x',
  actions: const [],
  os: const [ManifestOS(platform: 'mac', minimumVersion: '12')],
  software: const ManifestSoftware(minimumVersion: '6.9'),
);

void main() {
  late MockClient client;
  late BehaviorSubject<ClientState> state;
  late List<int> exitCodes;

  setUp(() {
    client = MockClient();
    state = BehaviorSubject.seeded(ClientState.disconnected);
    exitCodes = [];
    when(() => client.state).thenAnswer((_) => state.stream);
    when(() => client.registration).thenReturn(_registration);
    when(() => client.isConnected).thenReturn(false);
    when(() => client.devices).thenAnswer((_) => BehaviorSubject.seeded(const <String, DeviceInfo>{}).stream);
    when(() => client.actions).thenAnswer((_) => BehaviorSubject.seeded(const <String, ActionInfo>{}).stream);
    when(() => client.dispose()).thenAnswer((_) async {});
    when(() => client.connect()).thenAnswer((_) async {
      state.add(ClientState.connected);
    });
  });

  tearDown(() => state.close());

  Future<void> pumpPlugin(WidgetTester tester) async {
    await tester.pumpWidget(StreamDeckPlugin(client: client, manifest: _manifest, exitProcess: exitCodes.add));
    await tester.pump();
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  }

  testWidgets('connects on start and stays running while connected', (tester) async {
    await pumpPlugin(tester);

    verify(() => client.connect()).called(1);
    expect(exitCodes, isEmpty);
    await unmount(tester);
  });

  testWidgets('the state before connecting does not end the process', (tester) async {
    when(() => client.connect()).thenAnswer((_) async {});

    await pumpPlugin(tester);

    expect(state.value, ClientState.disconnected);
    expect(exitCodes, isEmpty);
    await unmount(tester);
  });

  testWidgets('exits when an established connection is lost', (tester) async {
    await pumpPlugin(tester);

    state.add(ClientState.disconnected);
    await tester.pump();

    expect(exitCodes, [1]);
    await unmount(tester);
  });

  testWidgets('exits when the first connection attempt fails', (tester) async {
    when(() => client.connect()).thenThrow(const SocketException('refused'));

    await pumpPlugin(tester);

    expect(exitCodes, [1]);
    await unmount(tester);
  });

  testWidgets('disposes the client when unmounted', (tester) async {
    await pumpPlugin(tester);

    await unmount(tester);

    verify(() => client.dispose()).called(1);
  });
}
