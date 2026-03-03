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

    // Always hide window — this is a headless SD plugin
    self.orderOut(nil)
  }
}
