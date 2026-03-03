import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/services/frame_capture_service.dart';
import 'package:flutter_remote_display/services/stream_deck_layout.dart';
import 'package:flutter_remote_display/services/stream_deck_client.dart';
import 'package:logging/logging.dart';

final _log = Logger('StreamDeckController');

/// Manages the connection to Stream Deck, region tracking, and tile
/// routing. Created in [main] and passed to the widget tree.
class StreamDeckController {
  StreamDeckController({
    required this.client,
    required this.capture,
  });

  final StreamDeckClient client;
  final FrameCaptureService capture;

  StreamSubscription<Map<String, dynamic>>? _clientSub;
  StreamSubscription<TileFrame>? _tileSub;
  Timer? _rebuildDebounce;

  Future<void> connect() async {
    _log.info('Connecting...');
    client.onDisconnect = _handleDisconnect;
    await client.connect();
    _log.info('Connected');

    _clientSub = client.events.listen(_handleClientEvent);
    _tileSub = capture.tiles.listen(_handleTile);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _log.info('Starting frame capture');
      capture.start();
    });
  }

  void _handleDisconnect() {
    _log.warning('Stream Deck disconnected, stopping capture');
    capture.stop();
    _clientSub?.cancel();
    _clientSub = null;
  }

  void _handleClientEvent(Map<String, dynamic> msg) {
    final event = msg['event'] as String?;
    switch (event) {
      case 'willAppear':
      case 'willDisappear':
        _scheduleRebuild();
    }
  }

  void _scheduleRebuild() {
    _rebuildDebounce?.cancel();
    _rebuildDebounce = Timer(
      const Duration(milliseconds: 50),
      _rebuildRegions,
    );
  }

  void _handleTile(TileFrame tile) {
    final ac = client.activeContexts[tile.contextId];
    if (ac == null) {
      _log.info(
        '_handleTile: no context for ${tile.contextId}',
      );
      return;
    }
    _log.fine(
      '_handleTile: sending ${ac.controller} tile '
      'for ${tile.contextId}',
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

  void _rebuildRegions() {
    final contexts = client.activeContexts;
    _log.info(
      '_rebuildRegions: ${contexts.length} active contexts',
    );
    final regions = <String, TileRegion>{};

    for (final entry in contexts.entries) {
      final ac = entry.value;
      if (ac.isKeypad) {
        final origin =
            StreamDeckLayout.keyOrigin(ac.column, ac.row);
        regions[entry.key] = TileRegion(
          contextId: entry.key,
          controller: 'Keypad',
          rect: ui.Rect.fromLTWH(
            origin.dx,
            origin.dy,
            StreamDeckLayout.keySize,
            StreamDeckLayout.keySize,
          ),
        );
      } else if (ac.isEncoder) {
        regions[entry.key] = TileRegion(
          contextId: entry.key,
          controller: 'Encoder',
          rect: ui.Rect.fromLTWH(
            ac.column * StreamDeckLayout.touchSlotWidth,
            StreamDeckLayout.touchTop,
            StreamDeckLayout.touchSlotWidth,
            StreamDeckLayout.touchHeight,
          ),
        );
      }
    }

    for (final e in regions.entries) {
      final r = e.value.rect;
      _log.info(
        'region ${e.value.controller} '
        'col=${contexts[e.key]!.column} '
        'rect=(${r.left},${r.top},${r.width},${r.height})',
      );
    }

    capture.setRegions(regions);
    capture.requestFrame();
  }

  void dispose() {
    _rebuildDebounce?.cancel();
    _clientSub?.cancel();
    _tileSub?.cancel();
    capture.dispose();
    client.dispose();
  }
}
