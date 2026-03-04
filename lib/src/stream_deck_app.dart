import 'package:flutter/material.dart';
import 'package:flutter_remote_display/src/models.dart';
import 'package:flutter_remote_display/src/stream_deck_client.dart';
import 'package:flutter_remote_display/src/stream_deck_controller.dart';
import 'package:flutter_remote_display/src/stream_deck_handler.dart';
import 'package:flutter_remote_display/src/stream_deck_layout.dart';

/// Builder callback that receives active action contexts and returns
/// the page widget tree (typically a [Stack] of [StreamDeckKey] and
/// [StreamDeckDial] widgets).
typedef StreamDeckPageBuilder = Widget Function(BuildContext context, Map<String, ActionContext> activeContexts);

/// Root widget for a Stream Deck plugin app.
///
/// Wraps the canvas in the correct [SizedBox], provides
/// [StreamDeckScope] to descendants, and rebuilds whenever the
/// active contexts change.
class StreamDeckApp extends StatelessWidget {
  const StreamDeckApp({super.key, required this.controller, this.deviceId, required this.builder});

  final StreamDeckController controller;

  /// When set, only contexts from this device are passed to [builder].
  /// Contexts for other devices still receive tile images via the
  /// client, but are not rendered on this canvas.
  final String? deviceId;
  final StreamDeckPageBuilder builder;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: StreamDeckLayout.canvasWidth,
      height: StreamDeckLayout.canvasHeight,
      child: StreamDeckScope(
        client: controller.client,
        captureService: controller.capture,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark(),
          home: _StreamDeckPage(client: controller.client, deviceId: deviceId, builder: builder),
        ),
      ),
    );
  }
}

class _StreamDeckPage extends StatelessWidget {
  const _StreamDeckPage({required this.client, this.deviceId, required this.builder});

  final StreamDeckClient client;
  final String? deviceId;
  final StreamDeckPageBuilder builder;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: StreamBuilder<Map<String, ActionContext>>(
        stream: client.activeContexts$,
        initialData: client.activeContexts,
        builder: (context, snapshot) {
          var contexts = snapshot.data!;
          final filter = deviceId;
          if (filter != null) {
            contexts = Map.fromEntries(
              contexts.entries.where((e) => e.value.device == filter),
            );
          }
          return builder(context, contexts);
        },
      ),
    );
  }
}
