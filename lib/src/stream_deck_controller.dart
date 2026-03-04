import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/src/frame_capture_service.dart';
import 'package:flutter_remote_display/src/models.dart';
import 'package:flutter_remote_display/src/stream_deck_client.dart';
import 'package:logging/logging.dart';

final _log = Logger('StreamDeckController');

/// Manages the connection to Stream Deck and tile routing.
/// Widgets self-register their tiles via [FrameCaptureService].
class StreamDeckController {
  StreamDeckController({required this.client, required this.capture});

  /// Creates a controller that owns both the [StreamDeckClient] and
  /// [FrameCaptureService], wiring disconnect/reconnect handling
  /// automatically.
  factory StreamDeckController.fromArgs(
    List<String> args, {
    FrameCaptureService? capture,
  }) {
    final captureService = capture ?? FrameCaptureService();
    late final StreamDeckController controller;
    final parsed = StreamDeckClient.parseArgs(args);
    final client = StreamDeckClient(
      port: parsed.port,
      pluginUUID: parsed.pluginUUID,
      registerEvent: parsed.registerEvent,
      info: parsed.info,
      onDisconnect: () => controller._handleDisconnect(),
      onReconnect: () => controller._handleReconnect(),
    );
    controller = StreamDeckController(
      client: client,
      capture: captureService,
    );
    return controller;
  }

  final StreamDeckClient client;
  final FrameCaptureService capture;

  bool _disposed = false;
  StreamSubscription<TileFrame>? _tileSub;

  /// Native GCD timer channel. On macOS, Flutter's Dart timers get
  /// throttled when the window is hidden. A native DispatchSourceTimer
  /// fires every 100ms regardless and pokes the capture loop via this
  /// channel to keep frames flowing.
  static const _tickChannel = MethodChannel('eu.long1.flutter/tick');

  Future<void> connect() async {
    _log.info('Connecting...');

    // Listen for native ticks to keep capture alive on hidden windows.
    // On offscreen macOS windows, vsync never fires so Flutter's engine
    // never runs build/layout/paint. We manually pump the frame pipeline
    // so widgets actually re-render before we capture tiles.
    _tickChannel.setMethodCallHandler((call) async {
      if (call.method == 'tick') {
        _pumpFrameIfNeeded();
        capture.tick();
      }
    });

    try {
      await client.connect();
    } on Exception catch (error, stackTrace) {
      _log.severe('Connection failed: ', error, stackTrace);
      return;
    }
    _log.info('Connected');

    _tileSub = capture.frames.listen(_handleFrame);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _log.info('Starting frame capture');
      capture.start();
    });
  }

  void _handleDisconnect() {
    _log.warning('Stream Deck disconnected, stopping capture');
    capture.stop();
  }

  void _handleReconnect() {
    _log.info('Stream Deck reconnected, restarting capture');
    capture.start();
  }

  void _handleFrame(TileFrame frame) {
    final ac = client.activeContexts[frame.contextId];
    if (ac == null) {
      _log.fine('_handleFrame: no context for ${frame.contextId}');
      return;
    }
    _log.fine('_handleFrame: sending ${ac.payload.type.name} tile for ${frame.contextId}');

    if (ac.payload.type == ActionType.keypad) {
      client.setImage(context: frame.contextId, base64Png: frame.base64Png);
    } else if (ac.payload.type == ActionType.encoder) {
      client.setFeedback(context: frame.contextId, base64Png: frame.base64Png);
    }
  }

  /// Manually pumps Flutter's build/layout/paint pipeline.
  /// On offscreen windows vsync never fires, so the engine never
  /// processes dirty elements. This forces a full frame so
  /// toImage() captures up-to-date pixels.
  void _pumpFrameIfNeeded() {
    final scheduler = SchedulerBinding.instance;
    if (scheduler.schedulerPhase != SchedulerPhase.idle) return;
    final now = DateTime.now();
    scheduler.handleBeginFrame(
      Duration(microseconds: now.microsecondsSinceEpoch),
    );
    scheduler.handleDrawFrame();
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _tickChannel.setMethodCallHandler(null);
    _tileSub?.cancel();
    capture.dispose();
    client.dispose();
  }
}
