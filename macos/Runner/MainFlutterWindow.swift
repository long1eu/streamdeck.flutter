import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let project = FlutterDartProject()
    project.dartEntrypointArguments = Array(CommandLine.arguments.dropFirst())

    let flutterViewController = FlutterViewController(project: project)
    self.contentViewController = flutterViewController

    // Lock window to canvas size: max(4*144, 4*200) x (2*144 + 100)
    let canvasSize = NSSize(width: 800, height: 388)
    self.setContentSize(canvasSize)
    self.contentMinSize = canvasSize
    self.contentMaxSize = canvasSize
    self.styleMask.remove(.resizable)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()

    // Always hide window — this is a headless SD plugin
    self.orderOut(nil)
  }
}
