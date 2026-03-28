import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck/streamdeck.dart' as sd;
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/widgets/tapper.dart';
import 'package:streamdeck_flutter_example/widgets/tapper_settings.dart';

class MockStreamDeckClient extends Mock implements StreamDeckClient {}

class MockRasterService extends Mock implements RasterService {}

class MockHttpClient extends Mock implements http.Client {}

class FakeUri extends Fake implements Uri {}

void stubDefaults(MockStreamDeckClient client, MockRasterService capture) {
  when(
    () => client.setSettings(
      context: any(named: 'context'),
      settings: any(named: 'settings'),
    ),
  ).thenReturn(null);
  when(() => client.showAlert(context: any(named: 'context'))).thenReturn(null);
  when(
    () => client.setFeedbackLayout(
      context: any(named: 'context'),
      layout: any(named: 'layout'),
    ),
  ).thenReturn(null);
  when(() => client.events).thenAnswer((_) => const Stream.empty());

  when(() => capture.registerAction(any(), any())).thenReturn(null);
  when(() => capture.unregisterAction(any())).thenReturn(null);
  when(() => capture.startAnimating(any())).thenReturn(null);
  when(() => capture.stopAnimating(any())).thenReturn(null);
  when(() => capture.markDirty(any())).thenReturn(null);
  when(() => capture.frames).thenAnswer((_) => const Stream.empty());
}

Widget harness({
  required ActionInfo action,
  required MockStreamDeckClient client,
  required MockRasterService capture,
  http.Client? httpClient,
}) {
  return MaterialApp(
    home: StreamDeckScope(
      client: client,
      raster: capture,
      layout: const StreamDeckLayout.sdPlus(),
      child: StreamDesk(
        info: action,
        raster: capture,
        layout: const StreamDeckLayout.sdPlus(),
        client: client,
        child: SizedBox(
          width: 800,
          height: 480,
          child: Stack(
            children: [TapperAction(action: action, httpClient: httpClient)],
          ),
        ),
      ),
    ),
  );
}

ActionInfo keypadAction({
  String instanceId = 'key_0_0',
  int col = 0,
  int row = 0,
  Map<String, dynamic> settings = const {},
}) {
  return ActionInfo(
    action: 'eu.long1.flutter.tapper',
    context: instanceId,
    device: 'FAKE',
    payload: sd.ContextPayload(
      settings: settings,
      coordinates: sd.Coordinates(column: col, row: row),
      isInMultiAction: false,
    ),
    type: ActionType.keypad,
  );
}

ActionInfo encoderAction({String instanceId = 'enc_0', int col = 0, Map<String, dynamic> settings = const {}}) {
  return ActionInfo(
    action: 'eu.long1.flutter.tapper',
    context: instanceId,
    device: 'FAKE',
    payload: sd.ContextPayload(
      settings: settings,
      coordinates: sd.Coordinates(column: col, row: 0),
      isInMultiAction: false,
    ),
    type: ActionType.encoder,
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeUri());
    registerFallbackValue(GlobalKey());
    registerFallbackValue(
      ActionInfo(
        action: '',
        context: '',
        device: '',
        payload: sd.ContextPayload(
          settings: {},
          coordinates: sd.Coordinates(column: 0, row: 0),
          isInMultiAction: false,
        ),
        type: ActionType.keypad,
      ),
    );
  });

  group('TapperAction keypad', () {
    late MockStreamDeckClient client;
    late MockRasterService capture;
    late MockHttpClient httpClient;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockRasterService();
      httpClient = MockHttpClient();
      stubDefaults(client, capture);

      when(
        () => httpClient.get(any(), headers: any(named: 'headers')),
      ).thenAnswer((_) async => http.Response(jsonEncode({'remaining': 100, 'usedToday': 5}), 200));
    });

    testWidgets('updates display after successful fetch', (tester) async {
      final action = keypadAction();
      await tester.pumpWidget(harness(action: action, client: client, capture: capture, httpClient: httpClient));
      await tester.pump();
      await tester.pump();
      await tester.pump();

      expect(find.text('100'), findsOneWidget);
      verify(
        () => client.setSettings(
          context: 'key_0_0',
          settings: any(named: 'settings'),
        ),
      ).called(1);
    });

    testWidgets('persists fetched data via setSettings', (tester) async {
      when(
        () => httpClient.get(any(), headers: any(named: 'headers')),
      ).thenAnswer((_) async => http.Response(jsonEncode({'remaining': 77, 'usedToday': 12}), 200));

      final action = keypadAction();
      await tester.pumpWidget(harness(action: action, client: client, capture: capture, httpClient: httpClient));
      await tester.pump();
      await tester.pump();
      await tester.pump();

      final captured = verify(
        () => client.setSettings(
          context: 'key_0_0',
          settings: captureAny(named: 'settings'),
        ),
      ).captured;
      final saved = TapperSettings.fromJson(captured.last as Map<String, dynamic>);
      expect(saved.remaining, 77);
      expect(saved.usedToday, 12);
    });

    testWidgets('shows default on fetch error', (tester) async {
      when(
        () => httpClient.get(any(), headers: any(named: 'headers')),
      ).thenAnswer((_) async => http.Response('server error', 500));

      final action = keypadAction();
      await tester.pumpWidget(harness(action: action, client: client, capture: capture, httpClient: httpClient));
      await tester.pump();
      await tester.pump();
      await tester.pump();

      expect(find.text('0'), findsWidgets);
      verifyNever(
        () => client.setSettings(
          context: any(named: 'context'),
          settings: any(named: 'settings'),
        ),
      );
    });
  });

  group('TapperAction encoder', () {
    late MockStreamDeckClient client;
    late MockRasterService capture;
    late MockHttpClient httpClient;
    late PublishSubject<sd.Event> eventSubject;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockRasterService();
      httpClient = MockHttpClient();
      eventSubject = PublishSubject<sd.Event>();
      stubDefaults(client, capture);

      when(() => client.events).thenAnswer((_) => eventSubject.stream);

      when(
        () => httpClient.get(any(), headers: any(named: 'headers')),
      ).thenAnswer((_) async => http.Response(jsonEncode({'remaining': 100, 'usedToday': 5}), 200));
    });

    tearDown(() {
      eventSubject.close();
    });

    Future<void> pumpEncoder(WidgetTester tester, {Map<String, dynamic> settings = const {}}) async {
      final action = encoderAction(settings: settings);
      await tester.pumpWidget(harness(action: action, client: client, capture: capture, httpClient: httpClient));
      await tester.pump();
      await tester.pump();
      await tester.pump();
    }

    testWidgets('renders display value from fetch', (tester) async {
      await pumpEncoder(tester);

      expect(find.text('100'), findsOneWidget);
    });

    testWidgets('shows loading indicator during POST', (tester) async {
      final postCompleter = Completer<http.Response>();
      when(
        () => httpClient.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
          encoding: any(named: 'encoding'),
        ),
      ).thenAnswer((_) => postCompleter.future);

      await pumpEncoder(tester, settings: {'lastDose': 5});

      // Trigger dialDown via SD event
      eventSubject.add(
        sd.DialPressEvent(
          action: 'eu.long1.flutter.tapper',
          context: 'enc_0',
          device: 'FAKE',
          payload: sd.DialPressPayload(settings: {}, coordinates: sd.Coordinates(column: 0, row: 0), pressed: true),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      postCompleter.complete(http.Response('ok', 200));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));

      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('POST success calls setSettings', (tester) async {
      when(
        () => httpClient.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
          encoding: any(named: 'encoding'),
        ),
      ).thenAnswer((_) async => http.Response('ok', 200));

      await pumpEncoder(tester, settings: {'lastDose': 5});
      clearInteractions(client);
      when(
        () => client.setSettings(
          context: any(named: 'context'),
          settings: any(named: 'settings'),
        ),
      ).thenReturn(null);
      when(() => client.showAlert(context: any(named: 'context'))).thenReturn(null);

      eventSubject.add(
        sd.DialPressEvent(
          action: 'eu.long1.flutter.tapper',
          context: 'enc_0',
          device: 'FAKE',
          payload: sd.DialPressPayload(settings: {}, coordinates: sd.Coordinates(column: 0, row: 0), pressed: true),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));

      verify(
        () => client.setSettings(
          context: 'enc_0',
          settings: any(named: 'settings'),
        ),
      ).called(greaterThanOrEqualTo(1));
      verifyNever(() => client.showAlert(context: any(named: 'context')));
    });

    testWidgets('POST failure calls showAlert', (tester) async {
      when(
        () => httpClient.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
          encoding: any(named: 'encoding'),
        ),
      ).thenAnswer((_) async => http.Response('error', 500));

      await pumpEncoder(tester, settings: {'lastDose': 5});

      eventSubject.add(
        sd.DialPressEvent(
          action: 'eu.long1.flutter.tapper',
          context: 'enc_0',
          device: 'FAKE',
          payload: sd.DialPressPayload(settings: {}, coordinates: sd.Coordinates(column: 0, row: 0), pressed: true),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));

      verify(() => client.showAlert(context: 'enc_0')).called(1);
    });

    testWidgets('dial rotate adjusts lastDose', (tester) async {
      await pumpEncoder(tester, settings: {'lastDose': 25});
      clearInteractions(client);
      when(
        () => client.setSettings(
          context: any(named: 'context'),
          settings: any(named: 'settings'),
        ),
      ).thenReturn(null);
      when(() => client.showAlert(context: any(named: 'context'))).thenReturn(null);

      eventSubject.add(
        sd.DialRotateEvent(
          action: 'eu.long1.flutter.tapper',
          context: 'enc_0',
          device: 'FAKE',
          payload: sd.DialRotatePayload(
            settings: {},
            coordinates: sd.Coordinates(column: 0, row: 0),
            ticks: 5,
            pressed: false,
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(seconds: 4));

      final captured = verify(
        () => client.setSettings(
          context: 'enc_0',
          settings: captureAny(named: 'settings'),
        ),
      ).captured;
      final rotateSettings = TapperSettings.fromJson(captured.first as Map<String, dynamic>);
      expect(rotateSettings.lastDose, 30);
    });

    testWidgets('dial rotate clamps lastDose to 0', (tester) async {
      await pumpEncoder(tester, settings: {'lastDose': 2});
      clearInteractions(client);
      when(
        () => client.setSettings(
          context: any(named: 'context'),
          settings: any(named: 'settings'),
        ),
      ).thenReturn(null);
      when(() => client.showAlert(context: any(named: 'context'))).thenReturn(null);

      eventSubject.add(
        sd.DialRotateEvent(
          action: 'eu.long1.flutter.tapper',
          context: 'enc_0',
          device: 'FAKE',
          payload: sd.DialRotatePayload(
            settings: {},
            coordinates: sd.Coordinates(column: 0, row: 0),
            ticks: -10,
            pressed: false,
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(seconds: 4));

      final captured = verify(
        () => client.setSettings(
          context: 'enc_0',
          settings: captureAny(named: 'settings'),
        ),
      ).captured;
      final rotateSettings = TapperSettings.fromJson(captured.first as Map<String, dynamic>);
      expect(rotateSettings.lastDose, 0);
    });
  });
}
