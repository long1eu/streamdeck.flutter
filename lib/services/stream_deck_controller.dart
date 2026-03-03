import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/services/frame_capture_service.dart';
import 'package:flutter_remote_display/services/stream_deck_client.dart';
import 'package:logging/logging.dart';

final _log = Logger('StreamDeckController');

/// Manages the connection to Stream Deck and tile routing.
/// Widgets self-register their tiles via [FrameCaptureService].
class StreamDeckController {
  StreamDeckController({
    required this.client,
    required this.capture,
  });

  final StreamDeckClient client;
  final FrameCaptureService capture;

  StreamSubscription<TileFrame>? _tileSub;

  Future<void> connect() async {
    _log.info('Connecting...');
    client.onDisconnect = _handleDisconnect;
    await client.connect();
    _log.info('Connected');

    _tileSub = capture.tiles.listen(_handleTile);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _log.info('Starting frame capture');
      capture.start();
    });
  }

  void _handleDisconnect() {
    _log.warning('Stream Deck disconnected, stopping capture');
    capture.stop();
  }

  void _handleTile(TileFrame tile) {
    final ac = client.activeContexts[tile.contextId];
    if (ac == null) {
      _log.fine(
        '_handleTile: no context for ${tile.contextId}',
      );
      return;
    }
    _log.fine(
      '_handleTile: sending ${ac.controller} '
      'tile for ${tile.contextId}',
    );

    if (ac.isKeypad) {
      client.setImage(
        context: tile.contextId,
        base64Png: tile.base64Png,
      );
    } else if (ac.isEncoder) {
      client.setFeedback(
        context: tile.contextId,
        base64Png: tile.base64Png,
      );
    }
  }

  void dispose() {
    _tileSub?.cancel();
    capture.dispose();
    client.dispose();
  }
}
