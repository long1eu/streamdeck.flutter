import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/binding.dart';
import 'package:streamdeck_flutter/src/boundary.dart';
import 'package:streamdeck_flutter/src/png_worker.dart';
import 'package:streamdeck_flutter/src/tile.dart';
import 'package:streamdeck_flutter/src/timing.dart';

final _logRaster = Logger('Raster');

class Raster {
  Raster({this.pixelRatio = 1.0});

  /// Capture resolution multiplier. Should match the device's reported
  /// `devicePixelRatio`; capturing above it just inflates payload size with
  /// no visible gain since the panel can't display beyond its native res.
  final double pixelRatio;

  /// MIME type of the bytes produced for each tile.
  String get mimeType => 'image/png';

  /// Encodes tiles off the UI isolate so encoding doesn't block rendering.
  final _worker = PngWorker();

  final _tiles = <String, Tile>{};

  /// What each tile's layers looked like at the last check. See [_markRepaintedTiles].
  final _layerSignatures = <String, int>{};
  final _framesSubject = PublishSubject<Tile>();

  bool _disposed = false;

  // Periodic summary counters.
  int _frameCount = 0;
  int _totalFrameUs = 0;
  int _totalBytes = 0;
  DateTime _lastSummary = .now();

  /// Each tile whose pixels changed, right after it is captured. A tile always
  /// belongs to a registered action, since actions register and unregister
  /// themselves on init and dispose.
  Stream<Tile> get frames => _framesSubject.stream;

  void registerAction(ActionInfo action, GlobalKey boundary) {
    _tiles[action.context] = Tile(action: action, boundary: boundary);
    _logRaster.fine('registerAction: ${action.context} (${_tiles.length} total)');
  }

  void unregisterAction(String context) {
    _tiles.remove(context);
    _layerSignatures.remove(context);
    _logRaster.fine('unregisterAction: $context');
  }

  void markDirty(String context) {
    if (!_tiles.containsKey(context)) return;
    _tiles.update(context, (tile) => tile.copyWith(dirty: true));
  }

  StreamSubscription<void>? _captureSub;

  void start() {
    if (_captureSub != null) {
      _logRaster.info('start() called but already capturing');
      return;
    }
    _logRaster.fine('Starting capture loop: ${HeadlessBinding.frameRate} fps');
    final interval = Duration(milliseconds: 1000 ~/ HeadlessBinding.frameRate);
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
    if (_tiles.containsKey(context)) {
      _tiles.update(context, (tile) => tile.copyWith(animating: true));
    }
  }

  void stopAnimating(String context) {
    if (_tiles.containsKey(context)) {
      _tiles.update(context, (tile) => tile.copyWith(animating: false));
    }
  }

  void dispose() {
    stop();
    _disposed = true;
    _worker.dispose();
    _framesSubject.close();
  }

  Future<void> _captureFrame() async {
    if (_captureSub == null) return;
    final timeout = Duration(milliseconds: 1000 ~/ HeadlessBinding.frameRate * 3);
    await _doCaptureFrame().timeout(
      timeout,
      onTimeout: () {
        _logRaster.warning('capture timed out after ${timeout.inMilliseconds}ms');
      },
    );
  }

  Future<void> _doCaptureFrame() async {
    _markRepaintedTiles();

    // Mark animating actions as dirty so they're always captured.
    for (final entry in _tiles.entries) {
      if (entry.value.animating) {
        _tiles[entry.key] = entry.value.copyWith(dirty: true);
      }
    }

    final dirtyTiles = _tiles.values.where((tile) => tile.dirty).toList();
    if (dirtyTiles.isEmpty) {
      return;
    }

    final now = DateTime.now();
    final sw = Stopwatch()..start();

    // Clear dirty flag before capture.
    for (final tile in dirtyTiles) {
      _tiles.update(tile.action.context, (tile) => tile.copyWith(dirty: false));
    }

    await Future.wait(dirtyTiles.map(_captureTile));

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

  /// Marks tiles that have something inside them repainted.
  ///
  /// [CaptureBoundary] only sees the tile itself repaint. A nested [RepaintBoundary] paints into its own
  /// layer without the tile repainting.
  void _markRepaintedTiles() {
    for (final MapEntry(key: context, value: tile) in _tiles.entries) {
      final boundary = _findBoundary(tile.boundary);
      final signature = boundary is RenderCaptureBoundary ? boundary.layerSignature : null;
      if (signature != null && _layerSignatures[context] != signature) {
        _layerSignatures[context] = signature;
        _tiles[context] = tile.copyWith(dirty: true);
      }
    }
  }

  Future<FrameTiming?> _captureTile(Tile dirtyTile) async {
    final context = dirtyTile.action.context;
    final tile = _tiles[context];
    if (tile == null) {
      return null;
    }

    final boundary = _findBoundary(tile.boundary);
    if (boundary == null) {
      return null;
    }

    final sw = Stopwatch()..start();
    final image = await boundary.toImage(pixelRatio: pixelRatio);
    final capture$ = sw.elapsedMicroseconds;

    // Hash raw RGBA to detect changes cheaply.
    sw.reset();
    final rawData = await image.toByteData(format: .rawRgba);
    if (rawData == null) {
      image.dispose();
      return null;
    }

    final rawBytes = rawData.buffer.asUint8List();
    final hash = hashBytes(rawBytes);
    final hash$ = sw.elapsedMicroseconds;

    if (_tiles[context]?.hash == hash) {
      image.dispose();
      return null;
    }

    _tiles.update(context, (tile) => tile.copyWith(hash: hash));

    // Encode from the raw RGBA we already read (avoids a second GPU readback).
    // Only changed actions reach here.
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
      _tiles.update(context, (tile) => tile.copyWith(bytes: asUint8List));
      _frameCount++;
      _totalBytes += asUint8List.length;
      _framesSubject.add(_tiles[context]!);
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
