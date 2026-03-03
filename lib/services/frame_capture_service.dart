import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';

final _log = Logger('FrameCapture');

class TileFrame {
  const TileFrame({required this.contextId, required this.base64Png});

  final String contextId;
  final String base64Png;
}

class TileRegion {
  const TileRegion({required this.contextId, required this.rect, required this.controller});

  final String contextId;
  final ui.Rect rect;
  final String controller;

  bool get isKeypad => controller == 'Keypad';

  bool get isEncoder => controller == 'Encoder';
}

class FrameCaptureService {
  FrameCaptureService({required this.boundaryKey, this.maxFps = 10});

  final GlobalKey boundaryKey;
  final int maxFps;

  final _tileController = StreamController<TileFrame>.broadcast();
  bool _capturing = false;
  bool _frameScheduled = false;
  DateTime _lastFrameTime = DateTime.fromMillisecondsSinceEpoch(0);

  final Map<String, TileRegion> _regions = {};
  final Map<String, int> _tileHashes = {};
  bool _requestPending = false;
  int _continuousRequestors = 0;

  Stream<TileFrame> get tiles => _tileController.stream;

  void setRegions(Map<String, TileRegion> regions) {
    _regions
      ..clear()
      ..addAll(regions);
    _tileHashes.clear();
  }

  void start() {
    if (_capturing) return;
    _capturing = true;
    _scheduleFrameCheck();
  }

  void stop() {
    _capturing = false;
  }

  void requestFrame() {
    if (_requestPending) return;
    _requestPending = true;
    _tileHashes.clear();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _requestPending = false;
      _captureFrame();
    });
  }

  void startContinuousCapture() {
    _continuousRequestors++;
  }

  void stopContinuousCapture() {
    _continuousRequestors =
        (_continuousRequestors - 1).clamp(0, _continuousRequestors);
  }

  void dispose() {
    _capturing = false;
    _tileController.close();
  }

  void _scheduleFrameCheck() {
    if (!_capturing || _frameScheduled) return;
    _frameScheduled = true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _frameScheduled = false;
      if (!_capturing) return;
      if (_continuousRequestors > 0) {
        _tileHashes.clear();
      }
      _captureFrame();
      _scheduleFrameCheck();
    });
  }

  Future<void> _captureFrame() async {
    final now = DateTime.now();
    final minInterval = Duration(milliseconds: 1000 ~/ maxFps);
    if (now.difference(_lastFrameTime) < minInterval) return;
    if (_regions.isEmpty) return;

    final boundary = _findBoundary();
    if (boundary == null) return;

    _lastFrameTime = now;

    final sw = Stopwatch()..start();
    final image = await boundary.toImage(pixelRatio: 2.0);
    _log.info('image size: ${image.width}x${image.height}');
    final captureMs = sw.elapsedMilliseconds;

    sw.reset();
    for (final entry in _regions.entries) {
      await _sliceTile(image, entry.key, entry.value);
    }
    final sliceMs = sw.elapsedMilliseconds;

    image.dispose();
    _log.info('frame: capture=${captureMs}ms slice=${sliceMs}ms total=${captureMs + sliceMs}ms');
  }

  Future<void> _sliceTile(ui.Image fullImage, String contextId, TileRegion region) async {
    final rect = region.rect;
    final pixelRect = ui.Rect.fromLTWH(rect.left * 2.0, rect.top * 2.0, rect.width * 2.0, rect.height * 2.0);

    final srcLeft = pixelRect.left.toInt().clamp(0, fullImage.width);
    final srcTop = pixelRect.top.toInt().clamp(0, fullImage.height);
    final srcWidth = pixelRect.width.toInt().clamp(0, fullImage.width - srcLeft);
    final srcHeight = pixelRect.height.toInt().clamp(0, fullImage.height - srcTop);

    if (srcWidth <= 0 || srcHeight <= 0) {
      return;
    }

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, Rect.fromLTWH(0, 0, pixelRect.width, pixelRect.height));

    canvas.drawImageRect(
      fullImage,
      Rect.fromLTWH(srcLeft.toDouble(), srcTop.toDouble(), srcWidth.toDouble(), srcHeight.toDouble()),
      Rect.fromLTWH(0, 0, pixelRect.width, pixelRect.height),
      Paint(),
    );

    final picture = recorder.endRecording();
    final tileImage = await picture.toImage(pixelRect.width.toInt(), pixelRect.height.toInt());
    picture.dispose();

    final byteData = await tileImage.toByteData(format: ui.ImageByteFormat.png);
    tileImage.dispose();

    if (byteData == null) return;

    final bytes = byteData.buffer.asUint8List();
    final hash = bytes.fold<int>(0, (h, b) => h * 31 + b);

    if (_tileHashes[contextId] == hash) return;
    _tileHashes[contextId] = hash;

    _tileController.add(TileFrame(contextId: contextId, base64Png: base64Encode(bytes)));
  }

  RenderRepaintBoundary? _findBoundary() {
    final context = boundaryKey.currentContext;
    if (context == null) return null;
    return context.findRenderObject() as RenderRepaintBoundary?;
  }
}
