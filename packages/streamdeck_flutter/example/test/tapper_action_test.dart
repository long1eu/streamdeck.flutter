import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/widgets/tapper.dart';
import 'package:streamdeck_flutter_example/widgets/tapper_settings.dart';

import '../../test/helpers.dart';

class MockHttpClient extends Mock implements http.Client {}

class FakeUri extends Fake implements Uri {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeUri());
    registerFallbackValue(GlobalKey());
    registerFallbackValue(fallbackActionInfo);
  });

  group('TapperAction keypad', () {
    late MockClient client;
    late MockActionClient actionClient;
    late MockRaster capture;
    late MockHttpClient httpClient;

    setUp(() {
      client = MockClient();
      capture = MockRaster();
      httpClient = MockHttpClient();
      actionClient = stubStreamDeckDefaults(client, capture);

      when(
        () => httpClient.get(any(), headers: any(named: 'headers')),
      ).thenAnswer((_) async => http.Response(jsonEncode({'remaining': 100, 'usedToday': 5}), 200));
    });

    testWidgets('updates display after successful fetch', (tester) async {
      final action = keypadActionInfo(actionUuid: 'com.example.flutter.tapper');
      await tester.pumpWidget(
        streamDeckHarness(
          action: action,
          client: client,
          raster: capture,
          child: TapperAction(httpClient: httpClient),
        ),
      );
      await tester.pump();
      await tester.pump();
      await tester.pump();

      expect(find.text('100'), findsOneWidget);
      verify(() => actionClient.setSettings(settings: any(named: 'settings'))).called(1);
    });

    testWidgets('persists fetched data via setSettings', (tester) async {
      when(
        () => httpClient.get(any(), headers: any(named: 'headers')),
      ).thenAnswer((_) async => http.Response(jsonEncode({'remaining': 77, 'usedToday': 12}), 200));

      final action = keypadActionInfo(actionUuid: 'com.example.flutter.tapper');
      await tester.pumpWidget(
        streamDeckHarness(
          action: action,
          client: client,
          raster: capture,
          child: TapperAction(httpClient: httpClient),
        ),
      );
      await tester.pump();
      await tester.pump();
      await tester.pump();

      final captured = verify(() => actionClient.setSettings(settings: captureAny(named: 'settings'))).captured;
      final saved = TapperSettings.fromJson(captured.last as Map<String, dynamic>);
      expect(saved.remaining, 77);
      expect(saved.usedToday, 12);
    });

    testWidgets('shows default on fetch error', (tester) async {
      when(
        () => httpClient.get(any(), headers: any(named: 'headers')),
      ).thenAnswer((_) async => http.Response('server error', 500));

      final action = keypadActionInfo(actionUuid: 'com.example.flutter.tapper');
      await tester.pumpWidget(
        streamDeckHarness(
          action: action,
          client: client,
          raster: capture,
          child: TapperAction(httpClient: httpClient),
        ),
      );
      await tester.pump();
      await tester.pump();
      await tester.pump();

      expect(find.text('0'), findsWidgets);
      verifyNever(() => actionClient.setSettings(settings: any(named: 'settings')));
    });
  });

  group('TapperAction encoder', () {
    late MockClient client;
    late MockActionClient actionClient;
    late MockRaster capture;
    late MockHttpClient httpClient;
    late PublishSubject<StreamDeckEvent> eventSubject;

    setUp(() {
      client = MockClient();
      capture = MockRaster();
      httpClient = MockHttpClient();
      eventSubject = PublishSubject<StreamDeckEvent>();
      actionClient = stubStreamDeckDefaults(client, capture);

      when(() => client.events).thenAnswer((_) => eventSubject.stream);
      when(() => client.eventsFor(any())).thenAnswer(
        (inv) => eventSubject.stream.whereType<ActionEvent>().where((e) => e.context == inv.positionalArguments[0]),
      );

      when(
        () => httpClient.get(any(), headers: any(named: 'headers')),
      ).thenAnswer((_) async => http.Response(jsonEncode({'remaining': 100, 'usedToday': 5}), 200));
    });

    tearDown(() {
      eventSubject.close();
    });

    Future<void> pumpEncoder(WidgetTester tester, {Map<String, dynamic> settings = const {}}) async {
      final action = encoderActionInfo(actionUuid: 'com.example.flutter.tapper', settings: settings);
      await tester.pumpWidget(
        streamDeckHarness(
          action: action,
          client: client,
          raster: capture,
          child: TapperAction(httpClient: httpClient),
        ),
      );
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
        DialDownEvent(
          action: 'com.example.flutter.tapper',
          context: 'enc_0',
          device: 'FAKE',
          payload: DialPressPayload(settings: {}, coordinates: Coordinates(column: 0, row: 0), pressed: true),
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
      clearInteractions(actionClient);
      when(() => actionClient.setSettings(settings: any(named: 'settings'))).thenReturn(null);
      when(() => actionClient.showAlert()).thenReturn(null);

      eventSubject.add(
        DialDownEvent(
          action: 'com.example.flutter.tapper',
          context: 'enc_0',
          device: 'FAKE',
          payload: DialPressPayload(settings: {}, coordinates: Coordinates(column: 0, row: 0), pressed: true),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));

      verify(() => actionClient.setSettings(settings: any(named: 'settings'))).called(greaterThanOrEqualTo(1));
      verifyNever(() => actionClient.showAlert());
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
        DialDownEvent(
          action: 'com.example.flutter.tapper',
          context: 'enc_0',
          device: 'FAKE',
          payload: DialPressPayload(settings: {}, coordinates: Coordinates(column: 0, row: 0), pressed: true),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));

      verify(() => actionClient.showAlert()).called(1);
    });

    testWidgets('dial rotate adjusts lastDose', (tester) async {
      await pumpEncoder(tester, settings: {'lastDose': 25});
      clearInteractions(actionClient);
      when(() => actionClient.setSettings(settings: any(named: 'settings'))).thenReturn(null);
      when(() => actionClient.showAlert()).thenReturn(null);

      eventSubject.add(
        DialRotateEvent(
          action: 'com.example.flutter.tapper',
          context: 'enc_0',
          device: 'FAKE',
          payload: DialRotatePayload(
            settings: {},
            coordinates: Coordinates(column: 0, row: 0),
            ticks: 5,
            pressed: false,
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(seconds: 4));

      final captured = verify(() => actionClient.setSettings(settings: captureAny(named: 'settings'))).captured;
      final rotateSettings = TapperSettings.fromJson(captured.first as Map<String, dynamic>);
      expect(rotateSettings.lastDose, 30);
    });

    testWidgets('dial rotate clamps lastDose to 0', (tester) async {
      await pumpEncoder(tester, settings: {'lastDose': 2});
      clearInteractions(actionClient);
      when(() => actionClient.setSettings(settings: any(named: 'settings'))).thenReturn(null);
      when(() => actionClient.showAlert()).thenReturn(null);

      eventSubject.add(
        DialRotateEvent(
          action: 'com.example.flutter.tapper',
          context: 'enc_0',
          device: 'FAKE',
          payload: DialRotatePayload(
            settings: {},
            coordinates: Coordinates(column: 0, row: 0),
            ticks: -10,
            pressed: false,
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(seconds: 4));

      final captured = verify(() => actionClient.setSettings(settings: captureAny(named: 'settings'))).captured;
      final rotateSettings = TapperSettings.fromJson(captured.first as Map<String, dynamic>);
      expect(rotateSettings.lastDose, 0);
    });
  });
}
