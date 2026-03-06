import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';

final _log = Logger('FrameCapture');

class FrameCaptureService {
  FrameCaptureService({this.maxFps = 10});

  final int maxFps;

  final _frames = PublishSubject<TileFrame>();
  bool _capturing = false;
  bool _disposed = false;
  bool _captureInProgress = false;
  bool _callbackRegistered = false;
  late final Duration _interval = Duration(milliseconds: 1000 ~/ maxFps);
  DateTime _lastCapture = DateTime.fromMillisecondsSinceEpoch(0);

  final _boundaries = <String, GlobalKey>{};
  final _frameHashes = <String, int>{};
  final _dirty = <String>{};
  final _continuousTiles = <String>{};

  // Periodic summary counters.
  int _frameCount = 0;
  int _totalSent = 0;
  int _totalFrameUs = 0;
  DateTime _lastSummary = DateTime.now();

  Stream<TileFrame> get frames => _frames.stream;

  void registerTile(String context, GlobalKey boundaryKey) {
    _boundaries[context] = boundaryKey;
    _frameHashes.remove(context);
    _dirty.add(context);
    _log.fine('registerTile: $context');
  }

  void unregisterTile(String context) {
    _boundaries.remove(context);
    _frameHashes.remove(context);
    _dirty.remove(context);
    _continuousTiles.remove(context);
    _log.fine('unregisterTile: $context');
  }

  void markDirty(String context) {
    if (!_boundaries.containsKey(context)) {
      return;
    }
    _dirty.add(context);
  }

  void markAllDirty() {
    _dirty.addAll(_boundaries.keys);
  }

  void start() {
    if (_capturing) return;
    _capturing = true;
    if (!_callbackRegistered) {
      _callbackRegistered = true;
      SchedulerBinding.instance.addPersistentFrameCallback(_onFrame);
    }
  }

  void stop() {
    _capturing = false;
  }

  void _onFrame(Duration timestamp) {
    if (!_capturing) return;
    final now = DateTime.now();
    if (now.difference(_lastCapture) < _interval) return;
    _lastCapture = now;
    _captureFrame();
  }

  void startContinuousCapture(String context) {
    _continuousTiles.add(context);
  }

  void stopContinuousCapture(String context) {
    _continuousTiles.remove(context);
  }

  void dispose() {
    stop();
    _disposed = true;
    _frames.close();
  }

  Future<void> _captureFrame() async {
    if (_captureInProgress || !_capturing) return;
    _captureInProgress = true;
    try {
      // Timeout prevents a stuck toImage/toByteData from blocking
      // the capture loop permanently on hidden macOS windows.
      final timeout = Duration(milliseconds: 1000 ~/ maxFps * 3);
      await _doCaptureFrame().timeout(
        timeout,
        onTimeout: () {
          _log.warning('capture timed out after ${timeout.inMilliseconds}ms');
        },
      );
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
        captureUs += t.capture;
        hashUs += t.hash;
        pngUs += t.png;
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

  Future<_FrameTiming?> _captureTile(String context) async {
    final key = _boundaries[context];
    if (key == null) {
      return null;
    }

    final boundary = _findBoundary(key);
    if (boundary == null) {
      _frameHashes.remove(context);
      return null;
    }

    final sw = Stopwatch()..start();
    final image = await boundary.toImage(pixelRatio: 2.0);
    final capture = sw.elapsedMicroseconds;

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

    if (_frameHashes[context] == hash) {
      image.dispose();
      return null;
    }
    _frameHashes[context] = hash;

    // Only PNG-encode tiles that actually changed.
    sw.reset();
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    final png = sw.elapsedMicroseconds;

    if (data == null) {
      return null;
    }

    if (!_disposed) {
      final asUint8List = data.buffer.asUint8List();
      _frames.add(TileFrame(context: context, bytes: asUint8List));
    }
    return _FrameTiming(capture: capture, hash: hashUs, png: png);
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

class TileFrame {
  const TileFrame({required this.context, required this.bytes});

  final String context;
  final Uint8List bytes;
}

class _FrameTiming {
  const _FrameTiming({required this.capture, required this.hash, required this.png});

  final int capture;
  final int hash;
  final int png;
}
