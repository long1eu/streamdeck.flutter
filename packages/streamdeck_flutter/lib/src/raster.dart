import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/binding.dart';
import 'package:streamdeck_flutter/src/jpeg_worker.dart';
import 'package:streamdeck_flutter/src/task.dart';
import 'package:streamdeck_flutter/src/timing.dart';

final _logRaster = Logger('Raster');

class Raster {
  Raster({this.maxFps = HeadlessBinding.frameRate, this.pixelRatio = 1.0, this.jpegQuality = 85});

  /// Capture rate, matching the native frame tick (which paces the throttled
  /// event loop on the hidden window). Defaults to [HeadlessBinding.frameRate],
  /// the fixed framework rate; the tick is what actually gates capture/send.
  final int maxFps;

  /// Capture resolution multiplier. Should match the device's reported
  /// `devicePixelRatio`; capturing above it just inflates payload size with
  /// no visible gain since the panel can't display beyond its native res.
  final double pixelRatio;

  /// JPEG quality (0–100) for the tiles sent to the device.
  final int jpegQuality;

  /// MIME type of the bytes produced for each tile.
  String get mimeType => 'image/jpeg';

  /// Encodes tiles off the UI isolate so JPEG work doesn't block rendering.
  late final JpegWorker _worker = JpegWorker(jpegQuality);

  final _tasks = <String, RenderTask>{};
  final _tasksSubject = PublishSubject<RenderTask>();

  bool _disposed = false;

  // Periodic summary counters.
  int _frameCount = 0;
  int _totalFrameUs = 0;
  int _totalBytes = 0;
  DateTime _lastSummary = DateTime.now();

  // frames are always for the right context since the action registers/unregisters itself on init/dispose.
  Stream<RenderTask> get tasks => _tasksSubject.stream;

  void registerAction(ActionInfo action, GlobalKey boundary) {
    _tasks[action.context] = RenderTask(action: action, boundary: boundary);
    _logRaster.fine('registerAction: ${action.context} (${_tasks.length} total)');
  }

  void unregisterAction(String context) {
    _tasks.remove(context);
    _logRaster.fine('unregisterAction: $context');
  }

  void markDirty(String context) {
    final RenderTask? task = _tasks[context];
    if (task == null) {
      return;
    }

    _tasks.update(context, (frame) => frame.copyWith(dirty: true));
  }

  StreamSubscription<void>? _captureSub;

  void start() {
    if (_captureSub != null) {
      _logRaster.info('start() called but already capturing');
      return;
    }
    _logRaster.fine('Starting capture loop: maxFps=$maxFps');
    final interval = Duration(milliseconds: 1000 ~/ maxFps);
    _captureSub =
        Stream.periodic(interval) //
            .exhaustMap((_) => Stream.fromFuture(_captureFrame()))
            .listen(null);
  }

  void stop() {
    _captureSub?.cancel();
    _captureSub = null;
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
    _worker.dispose();
    _tasksSubject.close();
  }

  Future<void> _captureFrame() async {
    if (_captureSub == null) return;
    final timeout = Duration(milliseconds: 1000 ~/ maxFps * 3);
    await _doCaptureFrame().timeout(
      timeout,
      onTimeout: () {
        _logRaster.warning('capture timed out after ${timeout.inMilliseconds}ms');
      },
    );
  }

  Future<void> _doCaptureFrame() async {
    // Mark animating actions as dirty so they're always captured.
    for (final entry in _tasks.entries) {
      if (entry.value.animating) {
        _tasks[entry.key] = entry.value.copyWith(dirty: true);
      }
    }

    final frames = _tasks.values.where((task) => task.dirty).toList();
    if (frames.isEmpty) {
      return;
    }

    final now = DateTime.now();
    final sw = Stopwatch()..start();

    // Clear dirty flag before capture.
    for (final frame in frames) {
      _tasks.update(frame.action.context, (frame) => frame.copyWith(dirty: false));
    }

    await Future.wait(frames.map(_captureAction));

    final totalMs = sw.elapsedMilliseconds;
    _totalFrameUs += totalMs * 1000;

    if (now.difference(_lastSummary).inSeconds >= 60) {
      final avgMs = _frameCount > 0 ? (_totalFrameUs / _frameCount / 1000).toStringAsFixed(1) : '0.0';
      final avgKb = _frameCount > 0 ? (_totalBytes / _frameCount / 1024).toStringAsFixed(1) : '0.0';
      _logRaster.config('capture summary: $_frameCount actions sent, avg=${avgMs}ms/frame, avg=${avgKb}KB/image');
      _frameCount = 0;
      _totalFrameUs = 0;
      _totalBytes = 0;
      _lastSummary = now;
    }
  }

  Future<FrameTiming?> _captureAction(RenderTask frame) async {
    final task = _tasks[frame.action.context];
    if (task == null) {
      return null;
    }

    final boundary = _findBoundary(task.boundary);
    if (boundary == null) {
      return null;
    }

    final sw = Stopwatch()..start();
    final image = await boundary.toImage(pixelRatio: pixelRatio);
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

    if (_tasks[frame.action.context]?.hash == hash) {
      image.dispose();
      return null;
    }

    _tasks.update(frame.action.context, (frame) => frame.copyWith(hash: hash));

    // Encode from the raw RGBA we already read (avoids a second GPU readback).
    // JPEG is much smaller than PNG for gradient-heavy tiles. Only changed
    // actions reach here.
    final width = image.width;
    final height = image.height;
    image.dispose();

    sw.reset();
    final asUint8List = await _worker.encode(rawBytes, width, height);
    final png$ = sw.elapsedMicroseconds;

    if (asUint8List == null) {
      return null;
    }

    if (!_disposed) {
      _tasks.update(frame.action.context, (frame) => frame.copyWith(bytes: asUint8List));
      _frameCount++;
      _totalBytes += asUint8List.length;
      _tasksSubject.add(_tasks[frame.action.context]!);
    }
    return FrameTiming(capture: capture$, hash: hash$, png: png$);
  }

  /// FNV-1a–style hash for change detection. Folds 4 bytes per step (the
  /// pixel data is RGBA, always a multiple of 4) for ~4× fewer iterations
  /// than a byte-wise loop; trailing bytes are folded one at a time.
  @visibleForTesting
  static int hashBytes(Uint8List bytes) {
    const fnvOffset = 0x811c9dc5;
    const fnvPrime = 0x01000193;
    var hash = fnvOffset;

    final wordCount = bytes.length >> 2;
    final words = bytes.buffer.asUint32List(bytes.offsetInBytes, wordCount);
    for (var i = 0; i < wordCount; i++) {
      hash = (hash ^ words[i]) & 0xFFFFFFFF;
      hash = (hash * fnvPrime) & 0xFFFFFFFF;
    }

    for (var i = wordCount << 2; i < bytes.length; i++) {
      hash = (hash ^ bytes[i]) & 0xFFFFFFFF;
      hash = (hash * fnvPrime) & 0xFFFFFFFF;
    }
    return hash;
  }

  static RenderRepaintBoundary? _findBoundary(GlobalKey key) {
    final renderObject = key.currentContext?.findRenderObject();
    return renderObject is RenderRepaintBoundary ? renderObject : null;
  }
}
