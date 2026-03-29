/// Test utilities for Stream Deck Flutter actions.
///
/// Import this in your test files:
/// ```dart
/// import 'package:streamdeck_flutter/streamdeck_flutter_test.dart';
/// ```
library;

import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:streamdeck/streamdeck.dart' as sd;
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

/// Mock [StreamDeckClient] for testing.
class MockStreamDeckClient extends Mock implements StreamDeckClient {}

/// Mock [RasterService] for testing.
class MockRasterService extends Mock implements RasterService {}

/// Stubs common methods on [MockStreamDeckClient] and
/// [MockRasterService] so they don't throw on unexpected calls.
void stubStreamDeckDefaults(
  MockStreamDeckClient client,
  MockRasterService raster,
) {
  when(
    () => client.setSettings(
      context: any(named: 'context'),
      settings: any(named: 'settings'),
    ),
  ).thenReturn(null);
  when(
    () => client.showAlert(context: any(named: 'context')),
  ).thenReturn(null);
  when(
    () => client.setFeedbackLayout(
      context: any(named: 'context'),
      layout: any(named: 'layout'),
    ),
  ).thenReturn(null);
  when(() => client.events).thenAnswer((_) => const Stream.empty());

  when(() => raster.registerAction(any(), any())).thenReturn(null);
  when(() => raster.unregisterAction(any())).thenReturn(null);
  when(() => raster.startAnimating(any())).thenReturn(null);
  when(() => raster.stopAnimating(any())).thenReturn(null);
  when(() => raster.markDirty(any())).thenReturn(null);
  when(() => raster.frames).thenAnswer((_) => const Stream.empty());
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
    payload: sd.ContextPayload(
      settings: settings,
      coordinates: sd.Coordinates(column: col, row: row),
      isInMultiAction: false,
    ),
    type: ActionType.keypad,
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
    payload: sd.ContextPayload(
      settings: settings,
      coordinates: sd.Coordinates(column: col, row: 0),
      isInMultiAction: false,
    ),
    type: ActionType.encoder,
  );
}

/// A fallback [ActionInfo] for use with [registerFallbackValue].
final fallbackActionInfo = ActionInfo(
  action: '',
  context: '',
  device: '',
  payload: sd.ContextPayload(
    settings: {},
    coordinates: sd.Coordinates(column: 0, row: 0),
    isInMultiAction: false,
  ),
  type: ActionType.keypad,
);

/// Wraps an action widget with the required [StreamDeckScope] and
/// [StreamDesk] ancestors for testing.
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
  MockStreamDeckClient? client,
  MockRasterService? raster,
  StreamDeckLayout layout = const StreamDeckLayout.sdPlus(),
}) {
  final c = client ?? MockStreamDeckClient();
  final r = raster ?? MockRasterService();

  if (client == null || raster == null) {
    stubStreamDeckDefaults(c, r);
  }

  return MaterialApp(
    home: StreamDeckScope(
      client: c,
      raster: r,
      layout: layout,
      child: StreamDesk(
        info: action,
        raster: r,
        layout: layout,
        client: c,
        child: SizedBox(
          width: 800,
          height: 480,
          child: Stack(children: [child]),
        ),
      ),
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
    MockStreamDeckClient? client,
    MockRasterService? raster,
  }) async {
    await pumpWidget(
      streamDeckHarness(
        action: action,
        child: child,
        client: client,
        raster: raster,
      ),
    );
    await pump();
    await pump();
    await pump();
  }
}
