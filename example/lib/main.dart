import 'package:flutter/material.dart';
import 'package:macos_window_utils/macos/ns_app_presentation_option.dart';
import 'package:macos_window_utils/macos/ns_window_delegate.dart';
import 'package:macos_window_utils/window_manipulator.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/logger.dart';
import 'package:streamdeck_flutter_example/widgets/animation_key.dart';
import 'package:streamdeck_flutter_example/widgets/dial_driven_animation.dart';
import 'package:streamdeck_flutter_example/widgets/hello_world.dart';
import 'package:streamdeck_flutter_example/widgets/tapper.dart';

const _binaryName = 'streamdeck_flutter_example';

const _defaultColors = [
  Color(0xFFE53935),
  Color(0xFF8E24AA),
  Color(0xFF1E88E5),
  Color(0xFF43A047),
  Color(0xFFFB8C00),
  Color(0xFF00ACC1),
  Color(0xFF7CB342),
  Color(0xFFD81B60),
];

Future<void> main(List<String> args) async {
  HeadlessBinding.ensureInitialized();
  initLogging();

  await WindowManipulator.initialize(enableWindowDelegate: true);

  runApp(ExampleApp(setup: DeviceConnection.fromArgs(args)));
}

class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key, required this.setup});

  final DeviceConnection setup;

  static Color _colorFor(BuildContext context) {
    final ac = StreamDeck.actionOf(context)!;
    final hex = ac.setting<String>('color');
    if (hex != null && hex.length == 6) {
      final value = int.tryParse(hex, radix: 16);
      if (value != null) return Color(0x000000 | value);
    }
    return _defaultColors[ac.context.hashCode.abs() % _defaultColors.length];
  }

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class WindowDelegate extends NSWindowDelegate {
  @override
  void windowDidEnterFullScreen() {
    // TODO: implement windowDidEnterFullScreen
    super.windowDidEnterFullScreen();
    print('windowDidEnterFullScreen');
  }

  @override
  void windowWillEnterFullScreen() {
    // TODO: implement windowWillEnterFullScreen
    super.windowWillEnterFullScreen();
    print('windowWillEnterFullScreen');
  }

  @override
  void windowDidExitFullScreen() {
    // TODO: implement windowDidExitFullScreen
    super.windowDidExitFullScreen();
    print('windowDidExitFullScreen');
  }

  @override
  void windowWillExitFullScreen() {
    // TODO: implement windowWillExitFullScreen
    super.windowWillExitFullScreen();
    print('windowWillExitFullScreen');
  }
}

class _ExampleAppState extends State<ExampleApp> {
  @override
  void initState() {
    super.initState();

    _setup();
  }

  Future<void> _setup() async {
    WindowManipulator.addNSWindowDelegate(WindowDelegate());
    await WindowManipulator.addFullScreenPresentationOption(NSAppPresentationOption.fullScreen);
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckPlugin(
      device: widget.setup,
      maxFps: 10,
      manifest: PluginManifest(
        uuid: 'eu.long1.flutter',
        author: 'long1eu',
        name: 'long1eu flutter',
        description: 'Flutter-powered Stream Deck plugin with live keys and encoder dials',
        category: 'long1eu flutter',
        categoryIcon: 'assets/imgs/plugin-icon',
        icon: 'assets/imgs/marketplace',
        version: '0.4.0.0',
        codePath: '$_binaryName.app/Contents/MacOS/$_binaryName',
        codePathMac: '$_binaryName.app/Contents/MacOS/$_binaryName',
        actions: [
          ManifestAction(
            id: 'tapper',
            name: 'Tapper',
            tooltip: 'Tracks daily intake from a REST endpoint with remaining/used display and dose logging.',
            icon: 'assets/imgs/tapper-image',
            propertyInspectorPath: 'assets/ui/tapper.html',
            encoder: const ManifestEncoder(
              triggerDescription: ManifestTriggerDescription(
                rotate: 'Adjust dose',
                push: 'Log dose',
                touch: 'Toggle display',
              ),
            ),
            states: const [ManifestState(image: 'assets/imgs/tapper-image')],
            builder: (context) => TapperAction(),
          ),
          ManifestAction(
            id: 'animation',
            name: 'Animation',
            tooltip: 'Animated key/dial with 8 styles. Press or tap to cycle. Dial rotate adjusts speed.',
            icon: 'assets/imgs/animation',
            encoder: const ManifestEncoder(
              triggerDescription: ManifestTriggerDescription(
                rotate: 'Adjust speed',
                push: 'Next animation',
                touch: 'Next animation',
              ),
            ),
            states: [ManifestState(image: 'assets/imgs/bounce', title: 'Bounce')],
            builder: (context) => AnimationKey(defaultColor: ExampleApp._colorFor(context)),
          ),
          ManifestAction(
            id: 'dial-driven',
            name: 'Dial Driven',
            tooltip: 'Animation driven by dial rotation. Rotate to scrub, press to toggle auto-play.',
            icon: 'assets/imgs/dial_rotate',
            encoder: const ManifestEncoder(
              triggerDescription: ManifestTriggerDescription(
                rotate: 'Scrub animation',
                push: 'Play / Pause',
                touch: 'Play / Pause',
              ),
            ),
            states: const [ManifestState(title: 'Dial', image: 'assets/imgs/dial_rotate')],
            builder: (context) => DialDrivenAnimation(color: ExampleApp._colorFor(context)),
          ),
          ManifestAction(
            id: 'hello-world',
            name: 'Hello World',
            tooltip: 'A simple tap counter. Press key or rotate dial to count, press dial or touch to reset.',
            icon: 'assets/imgs/hello_world',
            states: const [ManifestState(image: 'assets/imgs/hello_world')],
            builder: (context) => HelloWorldAction(),
          ),
        ],
        os: const [ManifestOS(platform: 'mac', minimumVersion: '10.15')],
        software: const ManifestSoftware(minimumVersion: '6.9'),
      ),
    );
  }
}
