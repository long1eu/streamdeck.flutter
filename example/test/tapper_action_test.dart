import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/widgets/tapper.dart';
import 'package:streamdeck_flutter_example/widgets/tapper_settings.dart';

class MockStreamDeckClient extends Mock implements StreamDeckClient {}

class MockFrameCaptureService extends Mock implements FrameCaptureService {}

class MockHttpClient extends Mock implements http.Client {}

class FakeUri extends Fake implements Uri {}

void stubDefaults(
  MockStreamDeckClient client,
  MockFrameCaptureService capture,
) {
  when(() => client.setSettings(
        context: any(named: 'context'),
        settings: any(named: 'settings'),
      )).thenReturn(null);
  when(() => client.showAlert(context: any(named: 'context')))
      .thenReturn(null);
  when(() => client.contextEvents(any()))
      .thenAnswer((_) => const Stream.empty());

  when(() => capture.registerTile(any(), any())).thenReturn(null);
  when(() => capture.unregisterTile(any())).thenReturn(null);
  when(() => capture.startContinuousCapture(any())).thenReturn(null);
  when(() => capture.stopContinuousCapture(any())).thenReturn(null);
  when(() => capture.markDirty(any())).thenReturn(null);
}

Widget harness({
  required ActionContext action,
  required MockStreamDeckClient client,
  required MockFrameCaptureService capture,
  http.Client? httpClient,
}) {
  return MaterialApp(
    home: StreamDeckScope(
      client: client,
      captureService: capture,
      child: SizedBox(
        width: 800,
        height: 480,
        child: Stack(
          children: [
            TapperAction(action: action, httpClient: httpClient),
          ],
        ),
      ),
    ),
  );
}

ActionContext keypadAction({
  String contextId = 'key_0_0',
  int col = 0,
  int row = 0,
  Map<String, dynamic> settings = const {},
}) {
  return ActionContext.willAppear(
    action: 'eu.long1.flutter.tapper',
    context: contextId,
    device: 'FAKE',
    event: 'willAppear',
    payload: ActionPayload(
      type: ActionType.keypad,
      coordinates: ActionCoordinates(column: col, row: row),
      settings: settings,
    ),
  );
}

ActionContext encoderAction({
  String contextId = 'enc_0',
  int col = 0,
  Map<String, dynamic> settings = const {},
}) {
  return ActionContext.willAppear(
    action: 'eu.long1.flutter.tapper',
    context: contextId,
    device: 'FAKE',
    event: 'willAppear',
    payload: ActionPayload(
      type: ActionType.encoder,
      coordinates: ActionCoordinates(column: col),
      settings: settings,
    ),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeUri());
    registerFallbackValue(GlobalKey());
  });

  group('TapperAction keypad', () {
    late MockStreamDeckClient client;
    late MockFrameCaptureService capture;
    late MockHttpClient httpClient;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockFrameCaptureService();
      httpClient = MockHttpClient();
      stubDefaults(client, capture);

      // Default: fetch returns {remaining: 100, usedToday: 5}
      when(() => httpClient.get(any(), headers: any(named: 'headers')))
          .thenAnswer((_) async => http.Response(
                jsonEncode({'remaining': 100, 'usedToday': 5}),
                200,
              ));
    });

    testWidgets('updates display after successful fetch', (tester) async {
      final action = keypadAction();
      await tester.pumpWidget(harness(
        action: action,
        client: client,
        capture: capture,
        httpClient: httpClient,
      ));
      // Process the immediate fetch from startWith(null)
      await tester.pump();
      await tester.pump();
      await tester.pump();

      // Fetch returns remaining=100, displayed with units
      expect(find.text('100 mg'), findsOneWidget);
      verify(() => client.setSettings(
            context: 'key_0_0',
            settings: any(named: 'settings'),
          )).called(1);
    });

    testWidgets('persists fetched data via setSettings', (tester) async {
      when(() => httpClient.get(any(), headers: any(named: 'headers')))
          .thenAnswer((_) async => http.Response(
                jsonEncode({'remaining': 77, 'usedToday': 12}),
                200,
              ));

      final action = keypadAction();
      await tester.pumpWidget(harness(
        action: action,
        client: client,
        capture: capture,
        httpClient: httpClient,
      ));
      await tester.pump();
      await tester.pump();
      await tester.pump();

      final captured = verify(() => client.setSettings(
            context: 'key_0_0',
            settings: captureAny(named: 'settings'),
          )).captured;
      final saved =
          TapperSettings.fromJson(captured.last as Map<String, dynamic>);
      expect(saved.remaining, 77);
      expect(saved.usedToday, 12);
    });

    testWidgets('shows default on fetch error', (tester) async {
      when(() => httpClient.get(any(), headers: any(named: 'headers')))
          .thenAnswer((_) async => http.Response('server error', 500));

      final action = keypadAction();
      await tester.pumpWidget(harness(
        action: action,
        client: client,
        capture: capture,
        httpClient: httpClient,
      ));
      await tester.pump();
      await tester.pump();
      await tester.pump();

      // Default remaining=0 should still be displayed with units
      expect(find.text('0 mg'), findsOneWidget);
      verifyNever(() => client.setSettings(
            context: any(named: 'context'),
            settings: any(named: 'settings'),
          ));
    });
  });

  group('TapperAction encoder', () {
    late MockStreamDeckClient client;
    late MockFrameCaptureService capture;
    late MockHttpClient httpClient;
    late PublishSubject<Map<String, dynamic>> contextStream;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockFrameCaptureService();
      httpClient = MockHttpClient();
      contextStream = PublishSubject<Map<String, dynamic>>();
      stubDefaults(client, capture);

      when(() => client.contextEvents('enc_0'))
          .thenAnswer((_) => contextStream.stream);

      when(() => httpClient.get(any(), headers: any(named: 'headers')))
          .thenAnswer((_) async => http.Response(
                jsonEncode({'remaining': 100, 'usedToday': 5}),
                200,
              ));
    });

    tearDown(() {
      contextStream.close();
    });

    Future<void> pumpEncoder(
      WidgetTester tester, {
      Map<String, dynamic> settings = const {},
    }) async {
      final action = encoderAction(settings: settings);
      await tester.pumpWidget(harness(
        action: action,
        client: client,
        capture: capture,
        httpClient: httpClient,
      ));
      // Let the initial fetch settle
      await tester.pump();
      await tester.pump();
      await tester.pump();
    }

    testWidgets('renders display value from fetch', (tester) async {
      await pumpEncoder(tester);

      expect(find.text('100 mg'), findsOneWidget);
    });

    testWidgets('shows loading indicator during POST', (tester) async {
      final postCompleter = Completer<http.Response>();
      when(() => httpClient.post(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
            encoding: any(named: 'encoding'),
          )).thenAnswer((_) => postCompleter.future);

      await pumpEncoder(tester, settings: {'lastDose': 5});

      // Trigger dialDown (queues the dose)
      contextStream.add({
        'event': 'dialDown',
        'payload': {
          'coordinates': {'column': 0, 'row': 0}
        },
      });
      await tester.pump();
      // Advance past the 2s queue timer to trigger POST
      await tester.pump(const Duration(seconds: 3));
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Complete POST and verify loading clears
      postCompleter.complete(http.Response('ok', 200));
      await tester.pump();
      await tester.pump();
      // Advance past the 3s dial reset timer
      await tester.pump(const Duration(seconds: 4));

      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('POST success calls setSettings', (tester) async {
      when(() => httpClient.post(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
            encoding: any(named: 'encoding'),
          )).thenAnswer((_) async => http.Response('ok', 200));

      await pumpEncoder(tester, settings: {'lastDose': 5});
      clearInteractions(client);
      // Re-stub after clearing
      when(() => client.setSettings(
            context: any(named: 'context'),
            settings: any(named: 'settings'),
          )).thenReturn(null);

      contextStream.add({
        'event': 'dialDown',
        'payload': {
          'coordinates': {'column': 0, 'row': 0}
        },
      });
      await tester.pump();
      // Advance past the 2s queue timer to trigger POST
      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      await tester.pump();
      // Advance past the 3s dial reset timer
      await tester.pump(const Duration(seconds: 4));

      verify(() => client.setSettings(
            context: 'enc_0',
            settings: any(named: 'settings'),
          )).called(greaterThanOrEqualTo(1));
      verifyNever(() => client.showAlert(context: any(named: 'context')));
    });

    testWidgets('POST failure calls showAlert', (tester) async {
      when(() => httpClient.post(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
            encoding: any(named: 'encoding'),
          )).thenAnswer((_) async => http.Response('error', 500));

      await pumpEncoder(tester, settings: {'lastDose': 5});

      contextStream.add({
        'event': 'dialDown',
        'payload': {
          'coordinates': {'column': 0, 'row': 0}
        },
      });
      await tester.pump();
      // Advance past the 2s queue timer to trigger POST
      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      await tester.pump();
      // Advance past the 3s dial reset timer
      await tester.pump(const Duration(seconds: 4));

      verify(() => client.showAlert(context: 'enc_0')).called(1);
    });

    testWidgets('dial rotate adjusts lastDose', (tester) async {
      await pumpEncoder(tester, settings: {'lastDose': 25});
      clearInteractions(client);
      when(() => client.setSettings(
            context: any(named: 'context'),
            settings: any(named: 'settings'),
          )).thenReturn(null);

      contextStream.add({
        'event': 'dialRotate',
        'payload': {
          'coordinates': {'column': 0, 'row': 0},
          'ticks': 5,
        },
      });
      await tester.pump();
      // Advance past the 150ms debounce timer
      await tester.pump(const Duration(milliseconds: 200));
      // Advance past the 3s dial reset timer
      await tester.pump(const Duration(seconds: 4));

      final captured = verify(() => client.setSettings(
            context: 'enc_0',
            settings: captureAny(named: 'settings'),
          )).captured;
      // First call is from dial rotate (lastDose=30), second from reset timer
      final rotateSettings =
          TapperSettings.fromJson(captured.first as Map<String, dynamic>);
      expect(rotateSettings.lastDose, 30); // 25 + 5
    });

    testWidgets('dial rotate clamps lastDose to 0', (tester) async {
      await pumpEncoder(tester, settings: {'lastDose': 2});
      clearInteractions(client);
      when(() => client.setSettings(
            context: any(named: 'context'),
            settings: any(named: 'settings'),
          )).thenReturn(null);

      contextStream.add({
        'event': 'dialRotate',
        'payload': {
          'coordinates': {'column': 0, 'row': 0},
          'ticks': -10,
        },
      });
      await tester.pump();
      // Advance past the 150ms debounce timer
      await tester.pump(const Duration(milliseconds: 200));
      // Advance past the 3s dial reset timer
      await tester.pump(const Duration(seconds: 4));

      final captured = verify(() => client.setSettings(
            context: 'enc_0',
            settings: captureAny(named: 'settings'),
          )).captured;
      final rotateSettings =
          TapperSettings.fromJson(captured.first as Map<String, dynamic>);
      expect(rotateSettings.lastDose, 0);
    });
  });
}
