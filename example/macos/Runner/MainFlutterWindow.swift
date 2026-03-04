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

    // Move offscreen instead of orderOut — a hidden window stops
    // rendering, which breaks RepaintBoundary.toImage(). Keeping the
    // window technically visible but offscreen lets Flutter's render
    // pipeline keep producing frames. LSUIElement=true in Info.plist
    // already hides the app from Dock and Cmd+Tab.
    self.setFrameOrigin(NSPoint(x: -32000, y: -32000))
  }
}
