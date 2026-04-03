import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let project = FlutterDartProject()
    project.dartEntrypointArguments = Array(CommandLine.arguments.dropFirst())

    let flutterViewController = FlutterViewController(project: project)
    self.contentViewController = flutterViewController

    RegisterGeneratedPlugins(registry: flutterViewController)

    // Listen for dynamic resize from Flutter.
    let sizeChannel = FlutterMethodChannel(
      name: "com.example.flutter/size",
      binaryMessenger: flutterViewController.engine.binaryMessenger
    )
    sizeChannel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "resize",
            let args = call.arguments as? [String: Any],
            let w = args["width"] as? Int,
            let h = args["height"] as? Int
      else {
        result(FlutterMethodNotImplemented)
        return
      }
      DispatchQueue.main.async {
        self?.setContentSize(NSSize(width: w, height: h))
      }
      result(nil)
    }

    super.awakeFromNib()

    // Keep the window "visible" to the rendering pipeline (orderOut
    // kills it) but invisible to the user. alphaValue=0 makes it
    // transparent, and the offscreen position is a fallback.
    // LSUIElement=true in Info.plist hides from Dock and Cmd+Tab.
    self.contentMinSize = NSSize(width: 800, height: 400)
    self.isOpaque = false
    self.alphaValue = 1
    self.setFrameOrigin(NSPoint(x: 0, y: 0))
  }

  // Prevent macOS from constraining the window back on-screen.
  override func constrainFrameRect(_ frameRect: NSRect, to screen: NSScreen?) -> NSRect {
    return frameRect
  }
}
