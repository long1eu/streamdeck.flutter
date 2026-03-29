# streamdeck_flutter

A Flutter framework for building Elgato Stream Deck plugins. Renders Flutter UI offscreen, slices frames into key-sized tiles and touchscreen strips, and pushes them as base64 PNG via the Stream Deck WebSocket protocol. Input events from the Stream Deck are injected back into Flutter's gesture system.

Target device: **Stream Deck +** (4x2 keys at 144x144px, 4 encoder slots with 200x100px touchscreen strips).

## Quick Start

### 1. Add the dependency

```yaml
dependencies:
  streamdeck_flutter:
    git:
      url: https://github.com/long1eu/streamdeck.flutter.git
```

### 2. Create your plugin

```dart
import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const _binary = 'my_plugin';

void main(List<String> args) {
  HeadlessFlutterBinding.ensureInitialized();
  runApp(MyPlugin(setup: PluginSetup.fromArgs(args)));
}

class MyPlugin extends StatelessWidget {
  const MyPlugin({super.key, required this.setup});
  final PluginSetup setup;

  @override
  Widget build(BuildContext context) {
    return StreamDeckPlugin(
      setup: setup,
      manifest: PluginManifest(
        uuid: 'com.example.my-plugin',
        name: 'My Plugin',
        author: 'Your Name',
        description: 'A Stream Deck plugin built with Flutter.',
        icon: 'assets/imgs/plugin-icon',
        version: '1.0.0.0',
        codePath: '$_binary.app/Contents/MacOS/$_binary',
        actions: [
          ManifestAction(
            id: 'counter',
            name: 'Counter',
            tooltip: 'A simple tap counter.',
            icon: 'assets/imgs/action-icon',
            states: const [ManifestState(image: 'assets/imgs/action-icon')],
            builder: (context, action) => CounterAction(action: action),
          ),
        ],
        os: const [ManifestOS(platform: 'mac', minimumVersion: '10.15')],
        software: const ManifestSoftware(minimumVersion: '6.9'),
      ),
    );
  }
}
```

### 3. Create an action widget

```dart
class CounterAction extends StatefulWidget {
  const CounterAction({super.key, required this.action});
  final ActionInfo action;

  @override
  State<CounterAction> createState() => _CounterActionState();
}

class _CounterActionState extends State<CounterAction> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      onKeyDown: () => setState(() => _count++),
      keypadChild: Container(
        color: Colors.black,
        child: Center(
          child: Text(
            '$_count',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
            ),
          ),
        ),
      ),
    );
  }
}
```

### 4. Build and install

```bash
flutter pub run streamdeck_flutter:build
```

This builds the app, generates `manifest.json`, bundles the plugin, links it to the Stream Deck app, and restarts. DevTools URL is printed automatically (profile mode by default).

## Action Types

```dart
// Keypad + Encoder (default)
ManifestAction(
  id: 'my-action',
  name: 'My Action',
  states: const [ManifestState(image: 'assets/imgs/icon')],
  encoder: const ManifestEncoder(
    triggerDescription: ManifestTriggerDescription(
      rotate: 'Adjust value',
      push: 'Confirm',
      touch: 'Toggle',
    ),
  ),
  builder: (ctx, action) => MyActionWidget(action: action),
)

// Keypad only
ManifestAction.keypad(
  id: 'key-action',
  name: 'Key Action',
  states: const [ManifestState(image: 'assets/imgs/icon')],
  builder: (ctx, action) => MyKeyWidget(action: action),
)

// Encoder only
ManifestAction.encoder(
  id: 'dial-action',
  name: 'Dial Action',
  states: const [ManifestState(image: 'assets/imgs/icon')],
  builder: (ctx, action) => MyDialWidget(action: action),
)
```

## StreamDeckAction Widget

Wrap your action UI in `StreamDeckAction` to handle SD events:

```dart
StreamDeckAction(
  onKeyDown: () { /* key pressed */ },
  onKeyUp: () { /* key released */ },
  onDialRotate: (ticks) { /* dial rotated */ },
  onDialDown: () { /* dial pressed */ },
  onDialUp: () { /* dial released */ },
  onTouchTap: (position) { /* touchscreen tapped */ },
  onSettings: (json) { /* settings changed */ },
  keypadChild: MyKeyWidget(),    // rendered on keys
  encoderChild: MyDialWidget(),  // rendered on touchscreen strip
)
```

## Settings

Access action settings with typed helpers:

```dart
final color = action.setting<String>('color') ?? '#FFFFFF';
final speed = action.setting<double>('speed', 1.0);
```

Persist settings via the controller:

```dart
StreamDeckAction(
  onCreated: (controller) {
    controller.setSettings({'color': '#FF0000', 'speed': 2.0});
  },
  // ...
)
```

## Connection State

Monitor the WebSocket connection in your action widgets:

```dart
ValueListenableBuilder<SdConnectionState>(
  valueListenable: StreamDeckScope.connectionOf(context),
  builder: (context, state, child) {
    return switch (state) {
      SdConnectionState.connected => child!,
      SdConnectionState.reconnecting => const Text('Reconnecting...'),
      SdConnectionState.failed => const Text('Disconnected'),
      _ => const CircularProgressIndicator(),
    };
  },
  child: MyActionContent(),
)
```

## CLI Commands

```bash
# Build, install, and start DevTools (profile mode)
flutter pub run streamdeck_flutter:build

# Build in release mode (no DevTools, smaller binary)
flutter pub run streamdeck_flutter:build -m release

# Build in debug mode
flutter pub run streamdeck_flutter:build -m debug

# Scaffold a new action
flutter pub run streamdeck_flutter:create my_action
flutter pub run streamdeck_flutter:create my_dial --encoder-only

# Generate README from manifest
flutter pub run streamdeck_flutter:docs
```

## Testing

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_flutter/streamdeck_flutter_test.dart';

void main() {
  testWidgets('counter increments on tap', (tester) async {
    final action = keypadActionInfo(actionUuid: 'com.example.counter');
    await tester.pumpAction(
      action: action,
      child: CounterAction(action: action),
    );

    expect(find.text('0'), findsOneWidget);
  });
}
```

## Project Structure

```
lib/
  main.dart              # Plugin entry point with manifest + actions
  widgets/               # Action widget implementations
assets/
  imgs/                  # Plugin and action icons
  layouts/               # Encoder touchscreen layouts (auto-provided)
  ui/                    # Property inspector HTML files
```

## Architecture

```
Stream Deck App (WS Server)
    |  WebSocket JSON
Flutter macOS App (WS Client / Plugin)
    |-- StreamDeckClient      -> connects, registers, sends setImage/setFeedback
    |-- RasterService         -> captures UI, slices into tiles, change detection
    '-- StreamDeckAction      -> maps SD events to Flutter callbacks
```

The app runs headless (hidden macOS window). Full frames are captured once, sliced per action context, and only changed tiles are sent (hash comparison) to minimize WebSocket traffic. Always captures at 2.0x for Retina Stream Deck displays.
