import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/frame.dart';
import 'package:streamdeck_flutter/src/timing.dart';

final _logRaster = Logger('Raster');

class Raster {
  Raster({this.maxFps = 10});

  final int maxFps;

  final _frames = <String, ActionFrame>{};
  final _framesSubject = PublishSubject<ActionFrame>();

  bool _capturing = false;
  bool _disposed = false;

  // Periodic summary counters.
  int _frameCount = 0;
  int _totalSent = 0;
  int _totalFrameUs = 0;
  DateTime _lastSummary = DateTime.now();

  // frames are always for the right context since the action registers/unregisters itself on init/dispose.
  Stream<ActionFrame> get frames => _framesSubject.stream;

  void registerAction(ActionInfo action, GlobalKey boundary) {
    _frames[action.context] = ActionFrame(action: action, boundary: boundary);
    _logRaster.fine('registerAction: ${action.context} (${_frames.length} total)');
  }

  void unregisterAction(String context) {
    _frames.remove(context);
    _logRaster.fine('unregisterAction: $context');
  }

  void markDirty(String context) {
    final ActionFrame? task = _frames[context];
    if (task == null) {
      return;
    }

    _frames.update(context, (frame) => frame.copyWith(dirty: true));
  }

  void markAllDirty() {
    _frames.updateAll((_, frame) => frame.copyWith(dirty: true));
  }

  void start() {
    if (_capturing) {
      _logRaster.info('start() called but already capturing');
      return;
    }
    _capturing = true;
    _logRaster.fine('Starting capture loop: maxFps=$maxFps');
    _runCaptureLoop();
  }

  void stop() {
    _capturing = false;
  }

  Future<void> _runCaptureLoop() async {
    final interval = Duration(milliseconds: 1000 ~/ maxFps);
    while (_capturing && !_disposed) {
      await _captureFrame();
      await Future<void>.delayed(interval);
    }
  }

  void startAnimating(String context) {
    if (_frames.containsKey(context)) {
      _frames.update(context, (value) => value.copyWith(animating: true));
    }
  }

  void stopAnimating(String context) {
    if (_frames.containsKey(context)) {
      _frames.update(context, (value) => value.copyWith(animating: false));
    }
  }

  void dispose() {
    stop();
    _disposed = true;
    _framesSubject.close();
  }

  Future<void> _captureFrame() async {
    if (!_capturing) return;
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
    for (final entry in _frames.entries) {
      if (entry.value.animating) {
        _frames[entry.key] = entry.value.copyWith(dirty: true);
      }
    }

    final frames = _frames.values.where((task) => task.dirty).toList();
    if (frames.isEmpty) {
      return;
    }

    final now = DateTime.now();
    final sw = Stopwatch()..start();
    _frameCount++;

    // Clear dirty flag before capture.
    for (final frame in frames) {
      _frames.update(frame.action.context, (frame) => frame.copyWith(dirty: false));
    }

    await Future.wait(frames.map(_captureAction));

    final totalMs = sw.elapsedMilliseconds;
    _totalFrameUs += totalMs * 1000;

    if (now.difference(_lastSummary).inSeconds >= 60) {
      final avgMs = _frameCount > 0 ? (_totalFrameUs / _frameCount / 1000).toStringAsFixed(1) : '0.0';
      _logRaster.config('capture summary: $_frameCount frames: $_totalSent actions sent, avg=${avgMs}ms/frame');
      _frameCount = 0;
      _totalSent = 0;
      _totalFrameUs = 0;
      _lastSummary = now;
    }
  }

  Future<FrameTiming?> _captureAction(ActionFrame frame) async {
    final task = _frames[frame.action.context];
    if (task == null) {
      return null;
    }

    final boundary = _findBoundary(task.boundary);
    if (boundary == null) {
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

    if (_frames[frame.action.context]?.hash == hash) {
      image.dispose();
      return null;
    }

    _frames.update(frame.action.context, (frame) => frame.copyWith(hash: hash));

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
      _frames.update(frame.action.context, (frame) => frame.copyWith(bytes: asUint8List));
      _totalSent++;
      _framesSubject.add(_frames[frame.action.context]!);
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
