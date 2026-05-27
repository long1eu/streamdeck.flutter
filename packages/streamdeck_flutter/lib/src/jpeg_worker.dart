import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// Off-loads JPEG encoding to a background isolate so the heavy pure-Dart
/// DCT/quantization work doesn't block the UI isolate's render pipeline.
///
/// A single long-lived isolate is spawned lazily on the first [encode] and
/// reuses one [img.JpegEncoder]. Requests are correlated by id; the worker
/// processes them sequentially.
class JpegWorker {
  JpegWorker(this.quality);

  final int quality;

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
    _isolate = await Isolate.spawn(_entry, (receive.sendPort, quality));
    _send = await ready.future;
  }

  /// Encodes [rgba] (width×height, RGBA) to JPEG on the worker isolate.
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

  static void _entry((SendPort, int) init) {
    final (mainPort, quality) = init;
    final encoder = img.JpegEncoder(quality: quality);
    final receive = ReceivePort();
    mainPort.send(receive.sendPort);
    receive.listen((message) {
      final (int id, TransferableTypedData data, int width, int height) =
          message as (int, TransferableTypedData, int, int);
      try {
        final image = img.Image.fromBytes(
          width: width,
          height: height,
          bytes: data.materialize(),
          numChannels: 4,
          order: img.ChannelOrder.rgba,
        );
        mainPort.send((id, encoder.encode(image)));
      } on Object {
        mainPort.send((id, null));
      }
    });
  }
}
