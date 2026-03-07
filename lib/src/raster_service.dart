import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/src/models.dart';

final _log = Logger('FrameCapture');

class RasterService {
  RasterService({this.maxFps = 10});

  final int maxFps;

  final _frames = PublishSubject<RasterTask>();
  bool _capturing = false;
  bool _disposed = false;
  bool _captureInProgress = false;
  Timer? _captureTimer;

  final _tasks = <String, RasterTask>{};

  // Periodic summary counters.
  int _frameCount = 0;
  int _totalSent = 0;
  int _totalFrameUs = 0;
  DateTime _lastSummary = DateTime.now();

  Stream<RasterTask> get frames => _frames.stream;

  void registerAction(ActionContext action, GlobalKey boundary) {
    _tasks[action.context] = RasterTask(context: action.context, boundry: boundary);
    _log.fine('registerAction: ${action.context} (type=${action.payload.type})');
  }

  void unregisterAction(String context) {
    _tasks.remove(context);
    _log.fine('unregisterAction: $context');
  }

  void markDirty(String context) {
    final RasterTask? task = _tasks[context];
    if (task == null) {
      return;
    }

    _tasks.update(context, (value) => value.copyWith(dirty: true));
  }

  void markAllDirty() {
    _tasks.updateAll((_, value) => value.copyWith(dirty: true));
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

  void startAnimating(String context) {
    if (_tasks.containsKey(context)) {
      _tasks.update(context, (value) => value.copyWith(animating: true));
    }
  }

  void stopAnimating(String context) {
    if (_tasks.containsKey(context)) {
      _tasks.update(context, (value) => value.copyWith(animating: false));
    }
  }

  void dispose() {
    stop();
    _disposed = true;
    _frames.close();
  }

  Future<void> _captureFrame() async {
    if (_captureInProgress || !_capturing) {
      return;
    }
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
    // Mark animating actions as dirty so they're always captured.
    for (final entry in _tasks.entries) {
      if (entry.value.animating) {
        _tasks[entry.key] = entry.value.copyWith(dirty: true);
      }
    }

    final targets = _tasks.values.where((task) => task.dirty).toList();
    if (targets.isEmpty) {
      return;
    }

    final now = DateTime.now();
    final sw = Stopwatch()..start();
    _frameCount++;

    // Clear dirty flag before capture.
    for (final task in targets) {
      _tasks.update(task.context, (v) => v.copyWith(dirty: false));
    }

    final contextIds = targets.map((task) => task.context).toList();
    for (final id in contextIds) {
      await _captureAction(id);
    }

    final totalMs = sw.elapsedMilliseconds;
    _totalFrameUs += totalMs * 1000;

    if (now.difference(_lastSummary).inSeconds >= 10) {
      final avgMs = _frameCount > 0
          ? (_totalFrameUs / _frameCount / 1000).toStringAsFixed(1)
          : '0.0';
      _log.info(
        'capture summary: $_frameCount frames, '
        '$_totalSent actions sent, avg=${avgMs}ms/frame',
      );
      _frameCount = 0;
      _totalSent = 0;
      _totalFrameUs = 0;
      _lastSummary = now;
    }
  }

  Future<FrameTiming?> _captureAction(String context) async {
    final task = _tasks[context];
    if (task == null) {
      return null;
    }

    final boundary = _findBoundary(task.boundry);
    if (boundary == null) {
      _log.warning('_captureAction: no boundary for $context, removing');
      _tasks.remove(context);
      return null;
    }

    final sw = Stopwatch()..start();
    final image = await boundary.toImage(pixelRatio: 2.0);
    final capture$ = sw.elapsedMicroseconds;

    // Hash raw RGBA to detect changes cheaply.
    sw.reset();
    final rawData = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    if (rawData == null) {
      image.dispose();
      return null;
    }

    final rawBytes = rawData.buffer.asUint8List();
    final hash = hashBytes(rawBytes);
    final hash$ = sw.elapsedMicroseconds;

    if (_tasks[context]?.hash == hash) {
      image.dispose();
      return null;
    }

    _tasks.update(context, (value) => value.copyWith(hash: hash));

    // Only PNG-encode actions that actually changed.
    sw.reset();
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    final png$ = sw.elapsedMicroseconds;

    if (data == null) {
      return null;
    }

    if (!_disposed) {
      final asUint8List = data.buffer.asUint8List();
      _tasks.update(context, (value) => value.copyWith(bytes: asUint8List));
      _totalSent++;
      _frames.add(_tasks[context]!);
    }
    return FrameTiming(capture: capture$, hash: hash$, png: png$);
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
    if (context == null) {
      return null;
    }
    return context.findRenderObject() as RenderRepaintBoundary?;
  }
}
