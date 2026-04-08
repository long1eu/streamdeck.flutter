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
      name: "com.example.flutter/streamdeck.size",
      binaryMessenger: flutterViewController.engine.binaryMessenger
    )
    sizeChannel.setMethodCallHandler { [weak self] call, result in
      NSLog("[StreamDeck] Size channel received: \(call.method) args=\(String(describing: call.arguments))")
      guard call.method == "resize",
            let args = call.arguments as? [String: Any],
            let w = args["width"] as? Int,
            let h = args["height"] as? Int
      else {
        NSLog("[StreamDeck] Size channel: unhandled method \(call.method)")
        result(FlutterMethodNotImplemented)
        return
      }
      NSLog("[StreamDeck] Resizing window to \(w)x\(h)")
      DispatchQueue.main.async {
        let size = NSSize(width: w, height: h)
        self?.contentMinSize = size
        self?.setContentSize(size)
        NSLog("[StreamDeck] Window resized to \(self?.frame.size ?? .zero)")
      }
      result(nil)
    }

    super.awakeFromNib()

    // Keep the window "visible" to the rendering pipeline (orderOut
    // kills it) but invisible to the user. alphaValue=0 makes it
    // transparent, and the offscreen position is a fallback.
    // LSUIElement=true in Info.plist hides from Dock and Cmd+Tab.
    self.isOpaque = false
    self.alphaValue = 0
    self.setFrameOrigin(NSPoint(x: -32000, y: -32000))
  }

  // Prevent macOS from constraining the window back on-screen.
  override func constrainFrameRect(_ frameRect: NSRect, to screen: NSScreen?) -> NSRect {
    return frameRect
  }
}
