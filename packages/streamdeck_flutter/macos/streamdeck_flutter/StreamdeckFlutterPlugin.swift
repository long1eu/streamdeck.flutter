import Cocoa
import FlutterMacOS

public class StreamdeckFlutterPlugin: NSObject, FlutterPlugin {
  private var activity: NSObjectProtocol?
  private var tickTimer: DispatchSourceTimer?
  private var tickChannel: FlutterMethodChannel?

  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = StreamdeckFlutterPlugin()

    // Native GCD timer drives frame pumping (see startTick).
    let tickChannel = FlutterMethodChannel(
      name: "com.example.flutter/streamdeck.tick",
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

    // Native GCD timer keeps the Dart event loop alive on hidden
    // macOS windows where the engine throttles Dart timers.
    let timer = DispatchSource.makeTimerSource(queue: .main)
    timer.schedule(deadline: .now(), repeating: .milliseconds(100))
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
    result(FlutterMethodNotImplemented)
  }
}
