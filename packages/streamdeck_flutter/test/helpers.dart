library;

import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

/// Mock [Client] for testing.
class MockClient extends Mock implements Client {}

/// Mock [ActionClient] for testing.
class MockActionClient extends Mock implements ActionClient {}

/// Mock [Raster] for testing.
class MockRaster extends Mock implements Raster {}

/// Stubs common methods on [MockClient] and
/// [MockRaster] so they don't throw on unexpected calls.
///
/// Returns the [MockActionClient] that `client.forAction` hands out, whose
/// `events` follow `client.events`.
MockActionClient stubStreamDeckDefaults(MockClient client, MockRaster raster) {
  final actionClient = MockActionClient();
  when(() => client.forAction(any())).thenReturn(actionClient);
  when(() => actionClient.plugin).thenReturn(client);
  when(() => actionClient.events).thenAnswer((_) => client.events.whereType<ActionEvent>());
  when(() => actionClient.setSettings(settings: any(named: 'settings'))).thenReturn(null);
  when(() => actionClient.showAlert()).thenReturn(null);
  when(() => client.events).thenAnswer((_) => const Stream.empty());
  when(() => client.eventsFor(any())).thenAnswer((_) => const Stream.empty());

  when(() => raster.registerAction(any(), any())).thenReturn(null);
  when(() => raster.unregisterAction(any())).thenReturn(null);
  when(() => raster.startAnimating(any())).thenReturn(null);
  when(() => raster.stopAnimating(any())).thenReturn(null);
  when(() => raster.markDirty(any())).thenReturn(null);
  when(() => raster.frames).thenAnswer((_) => const Stream.empty());
  return actionClient;
}

/// Creates an [ActionInfo] for a keypad action.
ActionInfo keypadActionInfo({
  String actionUuid = 'test.action',
  String instanceId = 'key_0_0',
  int col = 0,
  int row = 0,
  Map<String, dynamic> settings = const {},
}) {
  return ActionInfo(
    action: actionUuid,
    context: instanceId,
    device: 'FAKE',
    payload: ActionPayload(
      settings: settings,
      coordinates: Coordinates(column: col, row: row),
      controller: .keypad,
    ),
  );
}

/// Creates an [ActionInfo] for an encoder action.
ActionInfo encoderActionInfo({
  String actionUuid = 'test.action',
  String instanceId = 'enc_0',
  int col = 0,
  Map<String, dynamic> settings = const {},
}) {
  return ActionInfo(
    action: actionUuid,
    context: instanceId,
    device: 'FAKE',
    payload: ActionPayload(
      settings: settings,
      coordinates: Coordinates(column: col, row: 0),
      controller: .encoder,
    ),
  );
}

/// A fallback [ActionInfo] for use with [registerFallbackValue].
final fallbackActionInfo = ActionInfo(
  action: '',
  context: '',
  device: '',
  payload: ActionPayload(coordinates: Coordinates(column: 0, row: 0)),
);

/// Wraps an action widget with the required [StreamDeck] and
/// [StreamDeck] ancestors for testing.
///
/// ```dart
/// await tester.pumpWidget(
///   streamDeckHarness(
///     action: keypadActionInfo(),
///     child: MyAction(action: action),
///   ),
/// );
/// ```
Widget streamDeckHarness({
  required ActionInfo action,
  required Widget child,
  MockClient? client,
  MockRaster? raster,
  Layout? layout,
}) {
  final c = client ?? MockClient();
  final r = raster ?? MockRaster();
  final l = layout ?? Layout.sdPlus();

  if (client == null || raster == null) {
    stubStreamDeckDefaults(c, r);
  }

  return MaterialApp(
    home: StreamDeck(
      client: c,
      raster: r,
      layout: l,
      action: action,
      child: SizedBox(width: 800, height: 480, child: Stack(children: [child])),
    ),
  );
}

/// Convenience extension on [WidgetTester] for pumping
/// Stream Deck action widgets with minimal boilerplate.
///
/// ```dart
/// final action = keypadActionInfo();
/// await tester.pumpAction(
///   action: action,
///   child: MyWidget(action: action),
/// );
/// ```
extension StreamDeckTester on WidgetTester {
  /// Pumps a widget wrapped in the Stream Deck test harness
  /// and runs three pump cycles to settle async operations.
  Future<void> pumpAction({
    required ActionInfo action,
    required Widget child,
    MockClient? client,
    MockRaster? raster,
  }) async {
    await pumpWidget(streamDeckHarness(action: action, child: child, client: client, raster: raster));
    await pump();
    await pump();
    await pump();
  }
}
