import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart' hide KeyDownEvent, KeyUpEvent;
import 'package:streamdeck_flutter/src/logging.dart';

/// A custom [WidgetsFlutterBinding] that keeps the frame pipeline
/// alive on hidden macOS windows.
///
/// On hidden windows the engine's CVDisplayLink never fires, which
/// starves both frame callbacks and Dart timers. A native GCD timer
/// in AppDelegate sends periodic "tick" messages via [MethodChannel]
/// to keep the Dart event loop alive. This binding listens for those
/// ticks and pumps handleBeginFrame / handleDrawFrame so that
/// animations advance, dirty widgets rebuild, and RepaintBoundaries
/// stay fresh for frame capture.
///
/// Call [ensureInitialized] instead of
/// [WidgetsFlutterBinding.ensureInitialized] in your `main()`.
class HeadlessBinding extends WidgetsFlutterBinding {
  HeadlessBinding._();

  /// Framework capture/frame rate in Hz. Fixed and read-only — not
  /// user-configurable, like Flutter's vsync-driven frame rate. It paces both
  /// the native tick (the real frame pacer on the hidden window) and the tile
  /// capture loop; aggregate device load is ≈ [frameRate] × animating tiles.
  @internal
  static const int frameRate = 16;

  static const _tickChannel = MethodChannel('com.example.flutter/streamdeck.tick');

  static HeadlessBinding? _instance;
  final _stopwatch = Stopwatch()..start();
  bool _rateApplied = false;

  static HeadlessBinding ensureInitialized() {
    if (_instance != null) return _instance!;
    setupLogging();
    _instance = HeadlessBinding._();
    return _instance!;
  }

  @override
  void initInstances() {
    super.initInstances();
    _tickChannel.setMethodCallHandler(_onTick);
  }

  Future<void> _onTick(MethodCall call) async {
    if (call.method != 'tick') return;

    // First tick proves the channel is live both ways, so configure the native
    // tick interval from [frameRate]. (Native defaults to ~10 Hz until then.)
    if (!_rateApplied) {
      _rateApplied = true;
      final intervalMs = (1000 / frameRate).round().clamp(1, 1000);
      await _tickChannel.invokeMethod('setInterval', intervalMs);
    }

    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase != SchedulerPhase.idle) return;

    // Only pump if there's pending work. scheduleFrame() is a no-op
    // if a frame is already scheduled by the engine.
    if (SchedulerBinding.instance.hasScheduledFrame) return;

    handleBeginFrame(_stopwatch.elapsed);
    handleDrawFrame();
  }
}
