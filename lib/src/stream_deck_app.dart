import 'package:flutter/material.dart';
import 'package:flutter_remote_display/src/stream_deck_client.dart';
import 'package:flutter_remote_display/src/stream_deck_controller.dart';
import 'package:flutter_remote_display/src/stream_deck_handler.dart';
import 'package:flutter_remote_display/src/stream_deck_layout.dart';

/// Builder callback that receives active action contexts and returns
/// the page widget tree (typically a [Stack] of [StreamDeckKey] and
/// [StreamDeckDial] widgets).
typedef StreamDeckPageBuilder =
    Widget Function(
      BuildContext context,
      Map<String, ActionContext> activeContexts,
    );

/// Root widget for a Stream Deck plugin app.
///
/// Wraps the canvas in the correct [SizedBox], provides
/// [StreamDeckScope] to descendants, and rebuilds whenever the
/// active contexts change.
class StreamDeckApp extends StatelessWidget {
  const StreamDeckApp({
    super.key,
    required this.controller,
    required this.builder,
  });

  final StreamDeckController controller;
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
          home: _StreamDeckPage(
            client: controller.client,
            builder: builder,
          ),
        ),
      ),
    );
  }
}

class _StreamDeckPage extends StatelessWidget {
  const _StreamDeckPage({
    required this.client,
    required this.builder,
  });

  final StreamDeckClient client;
  final StreamDeckPageBuilder builder;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SizedBox(
        width: StreamDeckLayout.canvasWidth,
        height: StreamDeckLayout.canvasHeight,
        child: ListenableBuilder(
          listenable: client,
          builder: (context, _) => builder(context, client.activeContexts),
        ),
      ),
    );
  }
}
