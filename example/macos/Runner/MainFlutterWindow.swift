import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let project = FlutterDartProject()
    project.dartEntrypointArguments = Array(CommandLine.arguments.dropFirst())

    let flutterViewController = FlutterViewController(project: project)
    self.contentViewController = flutterViewController

    // Lock window to SD+ physical layout: 800x480
    let canvasSize = NSSize(width: 800, height: 480)
    self.setContentSize(canvasSize)
    self.contentMinSize = canvasSize
    self.contentMaxSize = canvasSize
    self.styleMask.remove(.resizable)

    RegisterGeneratedPlugins(registry: flutterViewController)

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
