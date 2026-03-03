import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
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
    final captureMs = sw.elapsedMilliseconds;

    // Get raw RGBA once — used to hash tile regions cheaply.
    sw.reset();
    final rawData = await image.toByteData(
      format: ui.ImageByteFormat.rawRgba,
    );
    final rawMs = sw.elapsedMilliseconds;

    if (rawData == null) {
      image.dispose();
      return;
    }

    final rawBytes = rawData.buffer.asUint8List();
    final stride = image.width * 4; // bytes per row (RGBA)

    // Check which tiles changed, PNG-encode only those.
    sw.reset();
    var sent = 0;
    for (final entry in _regions.entries) {
      final changed = await _sliceTile(
        image,
        rawBytes,
        stride,
        entry.key,
        entry.value,
      );
      if (changed) sent++;
    }
    final sliceMs = sw.elapsedMilliseconds;

    image.dispose();
    _log.fine(
      'frame: capture=${captureMs}ms raw=${rawMs}ms '
      'slice=${sliceMs}ms sent=$sent/${_regions.length}',
    );
  }

  /// Returns true if the tile was sent (i.e., it changed).
  Future<bool> _sliceTile(
    ui.Image fullImage,
    Uint8List rawBytes,
    int stride,
    String contextId,
    TileRegion region,
  ) async {
    final rect = region.rect;
    final left = (rect.left * 2.0).toInt().clamp(0, fullImage.width);
    final top = (rect.top * 2.0).toInt().clamp(0, fullImage.height);
    final w = (rect.width * 2.0).toInt().clamp(
          0,
          fullImage.width - left,
        );
    final h = (rect.height * 2.0).toInt().clamp(
          0,
          fullImage.height - top,
        );

    if (w <= 0 || h <= 0) return false;

    // Hash raw RGBA pixels for this region (fast, no encoding).
    final hash = _hashRegion(rawBytes, stride, left, top, w, h);
    if (_tileHashes[contextId] == hash) return false;
    _tileHashes[contextId] = hash;

    // Only PNG-encode tiles that actually changed.
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(
      recorder,
      Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()),
    );
    canvas.drawImageRect(
      fullImage,
      Rect.fromLTWH(
        left.toDouble(),
        top.toDouble(),
        w.toDouble(),
        h.toDouble(),
      ),
      Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()),
      Paint(),
    );

    final picture = recorder.endRecording();
    final tileImage = await picture.toImage(w, h);
    picture.dispose();

    final pngData = await tileImage.toByteData(
      format: ui.ImageByteFormat.png,
    );
    tileImage.dispose();

    if (pngData == null) return false;

    final pngBytes = pngData.buffer.asUint8List();
    _tileController.add(
      TileFrame(
        contextId: contextId,
        base64Png: base64Encode(pngBytes),
      ),
    );
    return true;
  }

  /// FNV-1a hash over the raw RGBA pixels of a sub-rect.
  static int _hashRegion(
    Uint8List rawBytes,
    int stride,
    int left,
    int top,
    int w,
    int h,
  ) {
    const fnvOffset = 0x811c9dc5;
    const fnvPrime = 0x01000193;
    var hash = fnvOffset;
    final rowBytes = w * 4;
    for (var row = 0; row < h; row++) {
      final rowStart = (top + row) * stride + left * 4;
      for (var i = 0; i < rowBytes; i++) {
        hash ^= rawBytes[rowStart + i];
        hash = (hash * fnvPrime) & 0xFFFFFFFF;
      }
    }
    return hash;
  }

  RenderRepaintBoundary? _findBoundary() {
    final context = boundaryKey.currentContext;
    if (context == null) return null;
    return context.findRenderObject() as RenderRepaintBoundary?;
  }
}
