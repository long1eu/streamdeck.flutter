import Cocoa
import FlutterMacOS

public class StreamdeckFlutterPlugin: NSObject, FlutterPlugin {
  private var activity: NSObjectProtocol?
  private var tickTimer: DispatchSourceTimer?
  private var tickChannel: FlutterMethodChannel?

  // Frame-tick interval in milliseconds. Drives the effective capture/send
  // fps; Dart sets it from `HeadlessBinding.frameRate` via the "setInterval" method. Default
  // ~10 Hz until the plugin configures it.
  private var intervalMs: Int = 100

  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = StreamdeckFlutterPlugin()

    // Native GCD timer drives frame pumping (see scheduleTimer).
    let tickChannel = FlutterMethodChannel(
      name: "eu.long1.streamdeck/tick",
      binaryMessenger: registrar.messenger
    )
    instance.tickChannel = tickChannel
    registrar.addMethodCallDelegate(instance, channel: tickChannel)

    instance.startTick()
  }

  private func startTick() {
    // Disable App Nap so the plugin keeps running on hidden windows.
    activity = ProcessInfo.processInfo.beginActivity(
      options: [.userInitiated, .latencyCritical],
      reason: "Stream Deck plugin requires continuous frame capture"
    )
    scheduleTimer()
  }

  // (Re)starts the GCD timer at the current intervalMs. Native GCD timer keeps
  // the Dart event loop alive on hidden macOS windows where the engine
  // throttles Dart timers — so this interval is the real frame-rate cap.
  private func scheduleTimer() {
    tickTimer?.cancel()
    let timer = DispatchSource.makeTimerSource(queue: .main)
    timer.schedule(deadline: .now(), repeating: .milliseconds(intervalMs))
    timer.setEventHandler { [weak self] in
      self?.tickChannel?.invokeMethod("tick", arguments: nil)
    }
    timer.resume()
    tickTimer = timer
  }

  public func handle(
    _ call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    switch call.method {
    case "setInterval":
      guard let ms = call.arguments as? Int, ms > 0 else {
        result(FlutterError(code: "bad_args", message: "setInterval expects a positive int (ms)", details: nil))
        return
      }
      intervalMs = ms
      scheduleTimer()
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
