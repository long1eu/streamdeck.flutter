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

  static const _tickChannel = MethodChannel('com.example.flutter/streamdeck.tick');

  static HeadlessBinding? _instance;
  final _stopwatch = Stopwatch()..start();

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

    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase != SchedulerPhase.idle) return;

    // Only pump if there's pending work. scheduleFrame() is a no-op
    // if a frame is already scheduled by the engine.
    if (SchedulerBinding.instance.hasScheduledFrame) return;

    handleBeginFrame(_stopwatch.elapsed);
    handleDrawFrame();
  }
}
