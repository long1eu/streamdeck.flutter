import 'dart:async';

import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

final _log = Logger('StreamDeckPlugin');

typedef ActionWidgetBuilder = Widget Function(BuildContext context, ActionContext action);

class StreamDeckPlugin extends StatefulWidget {
  const StreamDeckPlugin({
    super.key,
    required this.setup,
    this.layout = const StreamDeckLayout.sdPlus(),
    this.maxReconnectAttempts = 5,
    this.maxFps = 10,
    this.deviceId,
    this.encoderLayout = 'assets/layouts/canvas.json',
    required this.builder,
  });

  final PluginSetup setup;
  final StreamDeckLayout layout;
  final int maxReconnectAttempts;
  final int maxFps;
  final String? deviceId;
  final String? encoderLayout;
  final Map<String, ActionWidgetBuilder> builder;

  @override
  State<StreamDeckPlugin> createState() => _StreamDeckPluginState();
}

class _StreamDeckPluginState extends State<StreamDeckPlugin> {
  late final _capture = FrameCaptureService(maxFps: widget.maxFps);

  late final _client = StreamDeckClient(
    widget.setup,
    maxReconnectAttempts: widget.maxReconnectAttempts,
    onDisconnect: _handleDisconnect,
    onReconnect: _handleReconnect,
  );
  StreamSubscription<TileFrame>? _frameSub;

  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    _setup();
  }

  Future<void> _setup() async {
    _log.info('Setting up StreamDeckPlugin...');

    try {
      await _client.connect();
    } on Exception catch (error, stackTrace) {
      _log.severe('Connection failed: ', error, stackTrace);
      return;
    }
    _log.info('Connected');
    _frameSub = _capture.frames.listen(_onFrame);

    _log.info('Starting frame capture');
    _capture.start();
  }

  void _onFrame(TileFrame event) {
    final ac = _client.activeContexts[event.context];
    if (ac == null) {
      _log.fine('_onFrame: no context for ${event.context}');
      return;
    }
    _log.fine('Sending frame(${ac.payload.type.name}) for context ${event.context}');

    if (ac.payload.type == ActionType.keypad) {
      _client.setImage(context: event.context, data: event.bytes);
    } else if (ac.payload.type == ActionType.encoder) {
      _client.setFeedback(context: event.context, data: event.bytes);
    }
  }

  void _handleDisconnect() {
    _log.warning('Stream Deck disconnected, stopping capture');
    _capture.stop();
  }

  void _handleReconnect() {
    _log.info('Stream Deck reconnected, restarting capture');
    _capture.start();
  }

  @override
  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _frameSub?.cancel();
    _capture.dispose();
    _client.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final layout = widget.layout;
    return StreamDeckScope(
      client: _client,
      captureService: _capture,
      layout: layout,
      encoderLayout: widget.encoderLayout,
      child: SizedBox(
        width: layout.canvasWidth,
        height: layout.canvasHeight,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark(),
          home: Scaffold(
            backgroundColor: Colors.black,
            body: StreamBuilder<Map<String, ActionContext>>(
              stream: _client.activeContexts$,
              initialData: _client.activeContexts,
              builder: (context, snapshot) {
                var contexts = snapshot.data!;

                if (widget.deviceId != null) {
                  contexts = Map.fromEntries(contexts.entries.where((e) => e.value.device == widget.deviceId));
                }

                return Stack(
                  children: [
                    for (final action in contexts.values)
                      widget.builder[action.action]?.call(context, action) ??
                          SizedBox(child: Text('No builder for action: ${action.action}')),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
