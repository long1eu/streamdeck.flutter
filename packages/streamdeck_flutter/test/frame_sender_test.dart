import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:streamdeck_flutter/src/frame_sender.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

import 'helpers.dart';

const _probeInterval = Duration(milliseconds: 250);
const _probeTimeout = Duration(seconds: 3);
const _reply = DidReceiveGlobalSettingsEvent(payload: {});

Tile _frame(ActionInfo action, int marker) {
  return Tile(action: action, boundary: GlobalKey(), bytes: [marker]);
}

void main() {
  late MockClient client;
  late MockActionClient keypadClient;
  late MockActionClient encoderClient;
  late FrameSender sender;
  final keypad = keypadActionInfo(instanceId: 'key');
  final encoder = encoderActionInfo(instanceId: 'enc');

  setUpAll(() {
    registerFallbackValue(Uint8List(0));
  });

  void stubSends() {
    when(() => client.forAction('key')).thenReturn(keypadClient);
    when(() => client.forAction('enc')).thenReturn(encoderClient);
    when(
      () => keypadClient.setImage(
        data: any(named: 'data'),
        mimeType: any(named: 'mimeType'),
      ),
    ).thenReturn(null);
    when(
      () => encoderClient.setFeedback(
        data: any(named: 'data'),
        mimeType: any(named: 'mimeType'),
      ),
    ).thenReturn(null);
  }

  List<List<int>> sentImages() {
    final result = verify(
      () => keypadClient.setImage(
        data: captureAny(named: 'data'),
        mimeType: any(named: 'mimeType'),
      ),
    );
    return result.captured.cast<Uint8List>().map((bytes) => bytes.toList()).toList();
  }

  setUp(() {
    client = MockClient();
    keypadClient = MockActionClient();
    encoderClient = MockActionClient();
    when(() => client.isConnected).thenReturn(true);
    when(() => client.getGlobalSettings()).thenAnswer((_) async => _reply);
    stubSends();
    sender = FrameSender(client, mimeType: 'image/png');
  });

  testWidgets('an idle deck never pings the app', (tester) async {
    await tester.pump(const Duration(seconds: 5));

    verifyNever(() => client.getGlobalSettings());
  });

  testWidgets('a keypad frame is sent immediately as an image', (tester) async {
    sender.add(_frame(keypad, 1));

    expect(sentImages(), [
      [1],
    ]);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('an encoder frame is sent immediately as feedback', (tester) async {
    sender.add(_frame(encoder, 1));

    verify(
      () => encoderClient.setFeedback(
        data: any(named: 'data'),
        mimeType: 'image/png',
      ),
    ).called(1);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('pings stop once the deck has been quiet for a second', (tester) async {
    sender.add(_frame(keypad, 1));

    await tester.pump(_probeInterval * 4);
    await tester.pump();
    verify(() => client.getGlobalSettings()).called(greaterThan(0));

    clearInteractions(client);
    await tester.pump(const Duration(seconds: 5));

    verifyNever(() => client.getGlobalSettings());
  });

  testWidgets('a new frame restarts pinging after the deck went quiet', (tester) async {
    sender.add(_frame(keypad, 1));
    await tester.pump(const Duration(seconds: 2));
    clearInteractions(client);

    sender.add(_frame(keypad, 2));
    await tester.pump(_probeInterval);
    await tester.pump();

    verify(() => client.getGlobalSettings()).called(1);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('a disconnected client is not pinged', (tester) async {
    when(() => client.isConnected).thenReturn(false);

    sender.add(_frame(keypad, 1));
    await tester.pump(const Duration(seconds: 2));

    verifyNever(() => client.getGlobalSettings());
  });

  group('while the app is falling behind', () {
    Future<void> makeCongested(WidgetTester tester) async {
      var probes = 0;
      when(() => client.getGlobalSettings()).thenAnswer((_) {
        probes++;
        return probes == 1 ? Completer<DidReceiveGlobalSettingsEvent>().future : Future.value(_reply);
      });
      sender.add(_frame(keypad, 1));
      await tester.pump(_probeInterval);
      await tester.pump(_probeTimeout);
      await tester.pump();
      clearInteractions(client);
      clearInteractions(keypadClient);
      stubSends();
    }

    testWidgets('frames are held and only the newest is sent on recovery', (tester) async {
      await makeCongested(tester);

      sender.add(_frame(keypad, 2));
      sender.add(_frame(keypad, 3));
      verifyNever(
        () => keypadClient.setImage(
          data: any(named: 'data'),
          mimeType: any(named: 'mimeType'),
        ),
      );

      await tester.pump(_probeInterval);
      await tester.pump();

      expect(sentImages(), [
        [3],
      ]);
      await tester.pump(const Duration(seconds: 2));
    });

    testWidgets('clear drops held frames', (tester) async {
      await makeCongested(tester);

      sender.add(_frame(keypad, 2));
      sender.clear();
      await tester.pump(const Duration(seconds: 2));

      verifyNever(
        () => keypadClient.setImage(
          data: any(named: 'data'),
          mimeType: any(named: 'mimeType'),
        ),
      );
    });

    testWidgets('a quiet deck forgets the congestion', (tester) async {
      when(() => client.getGlobalSettings()).thenAnswer((_) => Completer<DidReceiveGlobalSettingsEvent>().future);
      sender.add(_frame(keypad, 1));
      await tester.pump((_probeInterval + _probeTimeout) * 4);
      await tester.pump();
      clearInteractions(client);
      clearInteractions(keypadClient);
      stubSends();
      when(() => client.getGlobalSettings()).thenAnswer((_) async => _reply);

      sender.add(_frame(keypad, 2));

      expect(sentImages(), [
        [2],
      ]);
      await tester.pump(const Duration(seconds: 2));
    });
  });

  testWidgets('dispose stops pinging', (tester) async {
    sender.add(_frame(keypad, 1));
    sender.dispose();

    await tester.pump(const Duration(seconds: 2));

    verifyNever(() => client.getGlobalSettings());
  });
}
