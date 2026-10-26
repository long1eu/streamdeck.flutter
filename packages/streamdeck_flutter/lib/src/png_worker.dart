import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// Off-loads PNG encoding to a background isolate so it doesn't block the UI
/// isolate's render pipeline.
///
/// Tiles are encoded losslessly as RGB (the panel is opaque, so alpha is
/// dropped) at zlib level 1: ~9× cheaper than JPEG q85 in `package:image`, at
/// ~5× the bytes, which only cross localhost to the Stream Deck app.
///
/// A single long-lived isolate is spawned lazily on the first [encode] and
/// reuses one [img.PngEncoder]. Requests are correlated by id; the worker
/// processes them sequentially.
class PngWorker {
  Isolate? _isolate;
  SendPort? _send;
  Future<void>? _starting;
  final _pending = <int, Completer<Uint8List?>>{};
  var _nextId = 0;
  var _disposed = false;

  Future<void> _ensureStarted() => _starting ??= _spawn();

  Future<void> _spawn() async {
    final receive = ReceivePort();
    final ready = Completer<SendPort>();
    receive.listen((message) {
      if (message is SendPort) {
        ready.complete(message);
        return;
      }
      final (int id, Uint8List? bytes) = message as (int, Uint8List?);
      _pending.remove(id)?.complete(bytes);
    });
    _isolate = await Isolate.spawn(_entry, receive.sendPort);
    _send = await ready.future;
  }

  /// Encodes [rgba] (width×height, RGBA) to PNG on the worker isolate.
  /// Returns null if the worker failed or was disposed.
  Future<Uint8List?> encode(Uint8List rgba, int width, int height) async {
    if (_disposed) return null;
    await _ensureStarted();
    if (_disposed) return null;
    final id = _nextId++;
    final completer = Completer<Uint8List?>();
    _pending[id] = completer;
    _send!.send((id, TransferableTypedData.fromList([rgba]), width, height));
    return completer.future;
  }

  void dispose() {
    _disposed = true;
    _isolate?.kill(priority: Isolate.immediate);
    _isolate = null;
    for (final completer in _pending.values) {
      if (!completer.isCompleted) completer.complete(null);
    }
    _pending.clear();
  }

  /// Drops the alpha byte of every RGBA pixel. A plain loop is ~2× faster
  /// than `img.Image.convert(numChannels: 3)`.
  static Uint8List _stripAlpha(Uint8List rgba) {
    final rgb = Uint8List(rgba.length ~/ 4 * 3);
    for (var i = 0, j = 0; i < rgba.length; i += 4, j += 3) {
      rgb[j] = rgba[i];
      rgb[j + 1] = rgba[i + 1];
      rgb[j + 2] = rgba[i + 2];
    }
    return rgb;
  }

  static void _entry(SendPort mainPort) {
    final encoder = img.PngEncoder(level: 1);
    final receive = ReceivePort();
    mainPort.send(receive.sendPort);
    receive.listen((message) {
      final (int id, TransferableTypedData data, int width, int height) =
          message as (int, TransferableTypedData, int, int);
      try {
        final image = img.Image.fromBytes(
          width: width,
          height: height,
          bytes: _stripAlpha(data.materialize().asUint8List()).buffer,
          numChannels: 3,
        );
        mainPort.send((id, encoder.encode(image)));
      } on Object {
        mainPort.send((id, null));
      }
    });
  }
}
