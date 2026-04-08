import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  private var activity: NSObjectProtocol?
  private var tickTimer: DispatchSourceTimer?

  override func applicationDidFinishLaunching(_ notification: Notification) {
    super.applicationDidFinishLaunching(notification)

    // Disable App Nap so the plugin keeps running on hidden windows.
    activity = ProcessInfo.processInfo.beginActivity(
      options: [.userInitiated, .latencyCritical],
      reason: "Stream Deck plugin requires continuous frame capture"
    )

    // Native GCD timer keeps the Dart event loop alive on hidden
    // macOS windows where the engine throttles Dart timers.
    // HeadlessFlutterBinding handles frame pumping from the Dart side.
    guard let controller = mainFlutterWindow?.contentViewController
            as? FlutterViewController else { return }
    let channel = FlutterMethodChannel(
      name: "com.example.flutter/streamdeck.tick",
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
