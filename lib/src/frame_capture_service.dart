import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/src/models.dart';

final _log = Logger('FrameCapture');

class FrameCaptureService {
  FrameCaptureService({this.maxFps = 10});

  final int maxFps;

  final _frames = PublishSubject<ActionFrame>();
  bool _capturing = false;
  bool _disposed = false;
  bool _captureInProgress = false;
  Timer? _captureTimer;

  final _boundaries = <String, GlobalKey>{};
  final _actionContexts = <String, ActionContext>{};
  final _frameHashes = <String, int>{};
  final _dirty = <String>{};
  final _animating = <String>{};

  // Periodic summary counters.
  int _frameCount = 0;
  int _totalSent = 0;
  int _totalFrameUs = 0;
  DateTime _lastSummary = DateTime.now();

  Stream<ActionFrame> get frames => _frames.stream;

  void registerAction(ActionContext actionContext, GlobalKey boundaryKey) {
    final id = actionContext.context;
    _boundaries[id] = boundaryKey;
    _actionContexts[id] = actionContext;
    _frameHashes.remove(id);
    _dirty.add(id);
    _log.fine('registerAction: $id (type=${actionContext.payload.type})');
  }

  void unregisterAction(String context) {
    _boundaries.remove(context);
    _actionContexts.remove(context);
    _frameHashes.remove(context);
    _dirty.remove(context);
    _animating.remove(context);
    _log.fine('unregisterAction: $context');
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
    final interval = Duration(milliseconds: 1000 ~/ maxFps);
    _captureTimer = Timer.periodic(interval, (_) => _captureFrame());
  }

  void stop() {
    _capturing = false;
    _captureTimer?.cancel();
    _captureTimer = null;
  }

  void startAnimating(String context) {
    _animating.add(context);
  }

  void stopAnimating(String context) {
    _animating.remove(context);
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
    // Determine which actions to capture: dirty + animating.
    final targets = Set.of(_dirty);
    for (final id in _animating) {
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
    final results = await Future.wait(targets.map(_captureAction));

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
      'actions=${_boundaries.length}',
    );

    _frameCount++;
    _totalSent += sent;
    _totalFrameUs += totalMs * 1000;
    if (now.difference(_lastSummary).inSeconds >= 10) {
      final avgMs = _frameCount > 0 ? (_totalFrameUs / _frameCount / 1000).toStringAsFixed(1) : '0.0';
      _log.info('capture summary: $_frameCount frames, $_totalSent actions sent, avg=${avgMs}ms/frame');
      _frameCount = 0;
      _totalSent = 0;
      _totalFrameUs = 0;
      _lastSummary = now;
    }
  }

  Future<_FrameTiming?> _captureAction(String context) async {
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

    // Only PNG-encode actions that actually changed.
    sw.reset();
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    final png = sw.elapsedMicroseconds;

    if (data == null) {
      return null;
    }

    if (!_disposed) {
      final asUint8List = data.buffer.asUint8List();
      _frames.add(ActionFrame(context: context, bytes: asUint8List));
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

class ActionFrame {
  const ActionFrame({required this.context, required this.bytes});

  final String context;
  final Uint8List bytes;
}

class _FrameTiming {
  const _FrameTiming({required this.capture, required this.hash, required this.png});

  final int capture;
  final int hash;
  final int png;
}
