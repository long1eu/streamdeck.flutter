import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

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
class HeadlessFlutterBinding extends WidgetsFlutterBinding {
  HeadlessFlutterBinding._();

  static const _tickChannel = MethodChannel('eu.long1.flutter/tick');

  static HeadlessFlutterBinding? _instance;

  static HeadlessFlutterBinding ensureInitialized() {
    if (_instance != null) return _instance!;
    _instance = HeadlessFlutterBinding._();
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

    final now = Duration(
      microseconds: DateTime.now().microsecondsSinceEpoch,
    );
    handleBeginFrame(now);
    handleDrawFrame();
  }
}
