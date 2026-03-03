import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_remote_display/services/frame_capture_service.dart';
import 'package:flutter_remote_display/services/input_injection_service.dart';
import 'package:flutter_remote_display/services/logger.dart';
import 'package:flutter_remote_display/services/stream_deck_client.dart';
import 'package:flutter_remote_display/ui/sample_page.dart';


class StreamDeckApp extends StatefulWidget {
  const StreamDeckApp({super.key, required this.client});

  final StreamDeckClient client;

  @override
  State<StreamDeckApp> createState() => _StreamDeckAppState();
}

class _StreamDeckAppState extends State<StreamDeckApp> {
  final _boundaryKey = GlobalKey();
  final _pageKey = GlobalKey<SamplePageState>();
  late final FrameCaptureService _captureService;
  late final InputInjectionService _inputService;
  StreamSubscription<TileFrame>? _tileSub;
  StreamSubscription<Map<String, dynamic>>? _eventSub;

  @override
  void initState() {
    super.initState();
    _captureService = FrameCaptureService(
      boundaryKey: _boundaryKey,
    );
    _inputService = InputInjectionService();
    _startServices();
  }

  Future<void> _startServices() async {
    sdLog('_startServices: connecting...');
    await widget.client.connect();
    sdLog('_startServices: connected, setting up listeners');

    _tileSub = _captureService.tiles.listen(_handleTile);

    _eventSub = widget.client.events.listen((msg) {
      final event = msg['event'] as String?;
      sdLog('App event: $event');

      switch (event) {
        case 'willAppear':
          _onWillAppear(msg);
          _rebuildRegions();
        case 'willDisappear':
          _rebuildRegions();
        case 'keyUp':
          _handleKeyUp(msg);
        case 'dialRotate':
          _handleDialRotate(msg);
        case 'touchTap':
        case 'dialDown':
        case 'dialUp':
          _inputService.handleStreamDeckEvent(msg);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      sdLog('Starting frame capture');
      _captureService.start();
    });
  }

  void _onWillAppear(Map<String, dynamic> msg) {
    final context = msg['context'] as String?;
    final payload =
        msg['payload'] as Map<String, dynamic>? ?? {};
    final controller = payload['controller'] as String? ?? '';
    if (context != null && controller == 'Encoder') {
      widget.client.setFeedbackLayout(
        context: context,
        layout: 'assets/layouts/canvas.json',
      );
    }
  }

  void _rebuildRegions() {
    final contexts = widget.client.activeContexts;
    sdLog('_rebuildRegions: ${contexts.length} active contexts');
    final regions = <String, TileRegion>{};

    for (final entry in contexts.entries) {
      final ac = entry.value;
      if (ac.isKeypad) {
        regions[entry.key] = TileRegion(
          contextId: entry.key,
          controller: 'Keypad',
          rect: ui.Rect.fromLTWH(
            ac.column * StreamDeckLayout.keySize,
            ac.row * StreamDeckLayout.keySize,
            StreamDeckLayout.keySize,
            StreamDeckLayout.keySize,
          ),
        );
      } else if (ac.isEncoder) {
        regions[entry.key] = TileRegion(
          contextId: entry.key,
          controller: 'Encoder',
          rect: ui.Rect.fromLTWH(
            ac.column * StreamDeckLayout.encoderWidth,
            StreamDeckLayout.encoderTop,
            StreamDeckLayout.encoderWidth,
            StreamDeckLayout.encoderHeight,
          ),
        );
      }
    }

    _captureService.setRegions(regions);
    _captureService.requestFrame();
  }

  void _handleDialRotate(Map<String, dynamic> msg) {
    final payload =
        msg['payload'] as Map<String, dynamic>? ?? {};
    final coords =
        payload['coordinates'] as Map<String, dynamic>? ?? {};
    final col = (coords['column'] as num?)?.toInt() ?? 0;
    final ticks = (payload['ticks'] as num?)?.toInt() ?? 0;
    sdLog('_handleDialRotate: col=$col ticks=$ticks');
    _pageKey.currentState?.handleDialRotate(col, ticks);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _captureService.requestFrame();
    });
  }

  void _handleKeyUp(Map<String, dynamic> msg) {
    final payload =
        msg['payload'] as Map<String, dynamic>? ?? {};
    final coords =
        payload['coordinates'] as Map<String, dynamic>? ?? {};
    final col = (coords['column'] as num?)?.toInt() ?? 0;
    final row = (coords['row'] as num?)?.toInt() ?? 0;
    sdLog('_handleKeyUp: ($col, $row)');
    _pageKey.currentState?.handleKeyPress(col, row);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _captureService.requestFrame();
    });
  }

  void _handleTile(TileFrame tile) {
    final ac = widget.client.activeContexts[tile.contextId];
    if (ac == null) {
      sdLog('_handleTile: no context for ${tile.contextId}');
      return;
    }
    sdLog('_handleTile: sending ${ac.controller} tile '
        'for ${tile.contextId}');

    if (ac.isKeypad) {
      widget.client.setImage(
        context: tile.contextId,
        base64Png: tile.base64Png,
      );
    } else if (ac.isEncoder) {
      widget.client.setFeedback(
        context: tile.contextId,
        key: 'canvas',
        base64Png: tile.base64Png,
      );
    }
  }

  @override
  void dispose() {
    _tileSub?.cancel();
    _eventSub?.cancel();
    _captureService.dispose();
    widget.client.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const keyWidth =
        StreamDeckLayout.keyCols * StreamDeckLayout.keySize;
    const encWidth =
        StreamDeckLayout.keyCols * StreamDeckLayout.encoderWidth;
    const totalWidth = keyWidth > encWidth ? keyWidth : encWidth;
    const totalHeight = StreamDeckLayout.encoderTop +
        StreamDeckLayout.encoderHeight;

    return RepaintBoundary(
      key: _boundaryKey,
      child: SizedBox(
        width: totalWidth,
        height: totalHeight,
        child: MaterialApp(
          title: 'SD Flutter Display',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
            ),
          ),
          home: SamplePage(key: _pageKey),
        ),
      ),
    );
  }
}
