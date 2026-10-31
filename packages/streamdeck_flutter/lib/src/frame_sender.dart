import 'dart:async';
import 'dart:typed_data';

import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/task.dart';

/// Sends captured frames to the Stream Deck app, holding them back while the
/// app is falling behind.
///
/// Latency is measured with a `getGlobalSettings` round trip, since the reply
/// queues behind any `setImage` backlog. Each round trip costs the app a
/// keychain lookup and a log line, so it only runs while frames are moving and
/// stops once the deck has been quiet for about a second.
class FrameSender {
  FrameSender(this._client, {required this.mimeType});

  final Client _client;

  /// MIME type of the bytes in each frame.
  final String mimeType;

  static const double _congestedRttMs = 20;
  static const double _timedOutRttMs = 9999;
  static const Duration _probeInterval = Duration(milliseconds: 250);
  static const Duration _probeTimeout = Duration(seconds: 3);
  static const int _idleProbesBeforeStopping = 4;

  /// Latest frame per action context. A new frame overwrites the previous one,
  /// so under lag only the newest is sent, never a backlog of stale frames.
  final Map<String, RenderTask> _pending = {};

  double _rttMs = 0;
  bool _probing = false;
  int _idleProbes = 0;
  bool _disposed = false;

  /// Sends [frame] now if the app is keeping up, otherwise holds it until the
  /// app recovers.
  void add(RenderTask frame) {
    _pending[frame.action.context] = frame;
    _idleProbes = 0;
    _flush();
    unawaited(_probeUntilIdle());
  }

  /// Drops frames that are waiting to be sent.
  void clear() => _pending.clear();

  void dispose() {
    _disposed = true;
    _pending.clear();
  }

  void _flush() {
    if (_rttMs >= _congestedRttMs) return;
    final frames = _pending.values.toList();
    _pending.clear();
    for (final frame in frames) {
      final bytes = Uint8List.fromList(frame.bytes);
      if (frame.action.payload.controller == .keypad) {
        _client.setImage(context: frame.action.context, data: bytes, mimeType: mimeType);
      } else {
        _client.setFeedback(context: frame.action.context, data: bytes, mimeType: mimeType);
      }
    }
  }

  Future<void> _probeUntilIdle() async {
    if (_probing) return;
    _probing = true;
    while (!_disposed && _client.isConnected && _idleProbes < _idleProbesBeforeStopping) {
      await Future<void>.delayed(_probeInterval);
      if (_disposed) break;
      _rttMs = await _measureRttMs();
      _flush();
      _idleProbes = _pending.isEmpty ? _idleProbes + 1 : 0;
    }
    // Nothing has been sent for a while, so nothing can be backed up.
    _rttMs = 0;
    _idleProbes = 0;
    _probing = false;
  }

  Future<double> _measureRttMs() async {
    final stopwatch = Stopwatch()..start();
    try {
      await _client.getGlobalSettings().timeout(_probeTimeout);
      return stopwatch.elapsedMilliseconds.toDouble();
    } on TimeoutException {
      return _timedOutRttMs;
    } on StateError {
      // The client closed its event stream while the reply was outstanding.
      return _timedOutRttMs;
    }
  }
}
