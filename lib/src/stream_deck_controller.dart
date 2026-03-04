import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/src/frame_capture_service.dart';
import 'package:flutter_remote_display/src/stream_deck_client.dart';
import 'package:logging/logging.dart';

final _log = Logger('StreamDeckController');

/// Manages the connection to Stream Deck and tile routing.
/// Widgets self-register their tiles via [FrameCaptureService].
class StreamDeckController {
  StreamDeckController({required this.client, required this.capture});

  final StreamDeckClient client;
  final FrameCaptureService capture;

  StreamSubscription<TileFrame>? _tileSub;

  Future<void> connect() async {
    _log.info('Connecting...');
    client.onDisconnect = _handleDisconnect;
    client.onReconnect = _handleReconnect;
    await client.connect();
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
      _log.fine('_handleTile: no context for ${frame.contextId}');
      return;
    }
    _log.fine('_handleTile: sending ${ac.controller.name} tile for ${frame.contextId}');

    if (ac.isKeypad) {
      client.setImage(context: frame.contextId, base64Png: frame.base64Png);
    } else if (ac.isEncoder) {
      client.setFeedback(context: frame.contextId, base64Png: frame.base64Png);
    }
  }

  void dispose() {
    _tileSub?.cancel();
    capture.dispose();
    client.dispose();
  }
}
