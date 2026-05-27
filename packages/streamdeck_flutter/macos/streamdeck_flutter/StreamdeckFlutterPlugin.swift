import Cocoa
import FlutterMacOS

public class StreamdeckFlutterPlugin: NSObject, FlutterPlugin {
  private var activity: NSObjectProtocol?
  private var tickTimer: DispatchSourceTimer?
  private var tickChannel: FlutterMethodChannel?
  private var sizeChannel: FlutterMethodChannel?
  private weak var registrar: FlutterPluginRegistrar?

  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = StreamdeckFlutterPlugin()
    instance.registrar = registrar

    // Native GCD timer drives frame pumping (see startTick).
    let tickChannel = FlutterMethodChannel(
      name: "com.example.flutter/streamdeck.tick",
      binaryMessenger: registrar.messenger
    )
    instance.tickChannel = tickChannel
    registrar.addMethodCallDelegate(instance, channel: tickChannel)

    // Dynamic window resize requested from Dart to fit the device grid.
    let sizeChannel = FlutterMethodChannel(
      name: "com.example.flutter/streamdeck.size",
      binaryMessenger: registrar.messenger
    )
    instance.sizeChannel = sizeChannel
    sizeChannel.setMethodCallHandler { [weak instance] call, result in
      instance?.handleResize(call, result: result)
    }

    instance.startTick()
  }

  private func handleResize(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "resize",
      let args = call.arguments as? [String: Any],
      let w = args["width"] as? Int,
      let h = args["height"] as? Int
    else {
      result(FlutterMethodNotImplemented)
      return
    }
    DispatchQueue.main.async { [weak self] in
      guard let window = self?.registrar?.view?.window else { return }
      let size = NSSize(width: w, height: h)
      window.contentMinSize = size
      window.setContentSize(size)
    }
    result(nil)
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
