import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';

final _log = Logger('FrameCapture');

class TileFrame {
  const TileFrame({required this.contextId, required this.base64Png});

  final String contextId;
  final String base64Png;
}

class FrameCaptureService {
  FrameCaptureService({this.maxFps = 10});

  final int maxFps;

  final _tileController = PublishSubject<TileFrame>();
  bool _capturing = false;
  bool _disposed = false;
  bool _captureInProgress = false;
  Timer? _captureTimer;

  final Map<String, GlobalKey> _boundaries = {};
  final Map<String, int> _tileHashes = {};
  final Set<String> _dirty = {};
  final Set<String> _continuousTiles = {};

  // Periodic summary counters.
  int _frameCount = 0;
  int _totalSent = 0;
  int _totalFrameUs = 0;
  DateTime _lastSummary = DateTime.now();

  Stream<TileFrame> get frames => _tileController.stream;

  void registerTile(String contextId, GlobalKey boundaryKey) {
    _boundaries[contextId] = boundaryKey;
    _tileHashes.remove(contextId);
    _dirty.add(contextId);
    _log.fine('registerTile: $contextId');
  }

  void unregisterTile(String contextId) {
    _boundaries.remove(contextId);
    _tileHashes.remove(contextId);
    _dirty.remove(contextId);
    _continuousTiles.remove(contextId);
    _log.fine('unregisterTile: $contextId');
  }

  void markDirty(String contextId) {
    if (!_boundaries.containsKey(contextId)) {
      return;
    }
    _dirty.add(contextId);
  }

  void markAllDirty() {
    _dirty.addAll(_boundaries.keys);
  }

  void start() {
    if (_capturing) {
      return;
    }
    _capturing = true;
    final interval = Duration(milliseconds: 1000 ~/ maxFps);
    _captureTimer = Timer.periodic(interval, (_) => _captureFrame());
  }

  void stop() {
    _capturing = false;
    _captureTimer?.cancel();
    _captureTimer = null;
  }

  /// External tick entry point. Called by the native GCD timer via
  /// MethodChannel to keep captures running even when Flutter's
  /// engine throttles Dart timers on hidden macOS windows.
  void tick() {
    if (!_capturing) return;
    _captureFrame();
  }

  void startContinuousCapture(String contextId) {
    _continuousTiles.add(contextId);
  }

  void stopContinuousCapture(String contextId) {
    _continuousTiles.remove(contextId);
  }

  void dispose() {
    stop();
    _disposed = true;
    _tileController.close();
  }

  Future<void> _captureFrame() async {
    if (_captureInProgress || !_capturing) return;
    _captureInProgress = true;
    try {
      // Timeout prevents a stuck toImage/toByteData from blocking
      // the capture loop permanently on hidden macOS windows.
      final timeout = Duration(milliseconds: 1000 ~/ maxFps * 3);
      await _doCaptureFrame().timeout(timeout, onTimeout: () {
        _log.warning('capture timed out after ${timeout.inMilliseconds}ms');
      });
    } finally {
      _captureInProgress = false;
    }
  }

  Future<void> _doCaptureFrame() async {
    // Determine which tiles to capture: dirty + continuous.
    final targets = Set.of(_dirty);
    for (final id in _continuousTiles) {
      if (_boundaries.containsKey(id)) {
        targets.add(id);
      }
    }
    if (targets.isEmpty) {
      return;
    }
    _dirty.removeAll(targets);

    final now = DateTime.now();
    final sw = Stopwatch()..start();
    final results = await Future.wait(targets.map(_captureTile));

    var sent = 0;
    var captureUs = 0;
    var hashUs = 0;
    var pngUs = 0;
    for (final t in results) {
      if (t != null) {
        sent++;
        captureUs += t.captureUs;
        hashUs += t.hashUs;
        pngUs += t.pngUs;
      }
    }
    final totalMs = sw.elapsedMilliseconds;
    _log.fine(
      'frame: ${totalMs}ms '
      'capture=${(captureUs / 1000).toStringAsFixed(1)}ms '
      'hash=${(hashUs / 1000).toStringAsFixed(1)}ms '
      'png=${(pngUs / 1000).toStringAsFixed(1)}ms '
      'sent=$sent/${targets.length} '
      'tiles=${_boundaries.length}',
    );

    _frameCount++;
    _totalSent += sent;
    _totalFrameUs += totalMs * 1000;
    if (now.difference(_lastSummary).inSeconds >= 10) {
      final avgMs = _frameCount > 0 ? (_totalFrameUs / _frameCount / 1000).toStringAsFixed(1) : '0.0';
      _log.info('capture summary: $_frameCount frames, $_totalSent tiles sent, avg=${avgMs}ms/frame');
      _frameCount = 0;
      _totalSent = 0;
      _totalFrameUs = 0;
      _lastSummary = now;
    }
  }

  Future<_TileTiming?> _captureTile(String contextId) async {
    final key = _boundaries[contextId];
    if (key == null) {
      return null;
    }

    final boundary = _findBoundary(key);
    if (boundary == null) {
      _tileHashes.remove(contextId);
      return null;
    }

    final sw = Stopwatch()..start();
    final image = await boundary.toImage(pixelRatio: 2.0);
    final captureUs = sw.elapsedMicroseconds;

    // Hash raw RGBA to detect changes cheaply.
    sw.reset();
    final rawData = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    if (rawData == null) {
      image.dispose();
      return null;
    }

    final rawBytes = rawData.buffer.asUint8List();
    final hash = hashBytes(rawBytes);
    final hashUs = sw.elapsedMicroseconds;

    if (_tileHashes[contextId] == hash) {
      image.dispose();
      return null;
    }
    _tileHashes[contextId] = hash;

    // Only PNG-encode tiles that actually changed.
    sw.reset();
    final pngData = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    final pngUs = sw.elapsedMicroseconds;

    if (pngData == null) return null;

    if (!_disposed) {
      _tileController.add(TileFrame(contextId: contextId, base64Png: base64Encode(pngData.buffer.asUint8List())));
    }
    return _TileTiming(captureUs: captureUs, hashUs: hashUs, pngUs: pngUs);
  }

  /// FNV-1a hash for change detection.
  @visibleForTesting
  static int hashBytes(Uint8List bytes) {
    const fnvOffset = 0x811c9dc5;
    const fnvPrime = 0x01000193;
    var hash = fnvOffset;
    for (var i = 0; i < bytes.length; i++) {
      hash ^= bytes[i];
      hash = (hash * fnvPrime) & 0xFFFFFFFF;
    }
    return hash;
  }

  static RenderRepaintBoundary? _findBoundary(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return null;
    return context.findRenderObject() as RenderRepaintBoundary?;
  }
}

class _TileTiming {
  const _TileTiming({required this.captureUs, required this.hashUs, required this.pngUs});

  final int captureUs;
  final int hashUs;
  final int pngUs;
}
