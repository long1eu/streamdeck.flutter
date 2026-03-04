import 'dart:async';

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

  Future<void> connect() async {
    _log.info('Connecting...');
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

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _tileSub?.cancel();
    capture.dispose();
    client.dispose();
  }
}
