import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  private var activity: NSObjectProtocol?
  private var tickTimer: DispatchSourceTimer?

  override func applicationDidFinishLaunching(_ notification: Notification) {
    super.applicationDidFinishLaunching(notification)

    // Disable App Nap — this headless plugin must keep its timers
    // and event loop running even though the window is hidden.
    activity = ProcessInfo.processInfo.beginActivity(
      options: [.userInitiated, .latencyCritical],
      reason: "Stream Deck plugin requires continuous frame capture"
    )

    // Native GCD timer that pokes the Flutter engine to keep
    // the Dart event loop alive when the window is hidden.
    // Flutter's Dart timers get starved on hidden macOS windows
    // because the engine stops pumping vsync-driven callbacks.
    guard let controller = mainFlutterWindow?.contentViewController
            as? FlutterViewController else { return }
    let channel = FlutterMethodChannel(
      name: "eu.long1.flutter/tick",
      binaryMessenger: controller.engine.binaryMessenger
    )
    let timer = DispatchSource.makeTimerSource(queue: .main)
    timer.schedule(deadline: .now(), repeating: .milliseconds(100))
    timer.setEventHandler { [weak channel] in
      channel?.invokeMethod("tick", arguments: nil)
    }
    timer.resume()
    tickTimer = timer
  }

  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return true
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }
}
