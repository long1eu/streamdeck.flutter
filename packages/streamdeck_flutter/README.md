# streamdeck_flutter

A Flutter framework for building Elgato Stream Deck plugins. Renders Flutter UI headless (no on-screen window),
captures each action's region as a key-sized tile or touchscreen strip, and pushes them as base64 PNG via the Stream
Deck WebSocket protocol. Input events from the Stream Deck arrive as a typed event stream, surfaced through
`StreamDeckAction` callbacks.

Animated examples, with the code behind them, are in the
[repository README](../../README.md#flutter-animations-on-the-deck).

**Platform:** macOS only.

## Requirements

**macOS 12 or later.** A new Flutter app targets macOS 10.15, so raise `MACOSX_DEPLOYMENT_TARGET` to `12.0` in
`macos/Runner.xcodeproj/project.pbxproj` (or set Minimum Deployments to 12.0 in Xcode), or the build fails.

**macOS App Sandbox must be disabled.** The plugin connects to the Stream Deck app via a local WebSocket, which is
blocked by the default sandbox. Disable it in your entitlements:

```xml
<key>com.apple.security.app-sandbox</key>
<false/>
```

Or add the network client entitlement:

```xml
<key>com.apple.security.network.client</key>
<true/>
```

## Quick Start

### 1. Add the dependency

```yaml
dependencies:
  streamdeck_flutter: ^0.5.0
```

### 2. Create your plugin

```dart
import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const _binary = 'my_plugin';
const _uuid = 'com.example.my-plugin';

void main(List<String> args) {
  runStreamDeckPlugin(args, manifest: _manifest);
}

final _manifest = Manifest(
  uuid: _uuid,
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
      builder: (context) => const CounterAction(),
    ),
  ],
  os: const [ManifestOS(platform: 'mac', minimumVersion: '12')],
  software: const ManifestSoftware(minimumVersion: '6.9'),
);
```

To put widgets around the whole plugin, such as a theme or shared state, pass `wrap`:

```dart
runStreamDeckPlugin(
  args,
  manifest: _manifest,
  wrap: (child) => Theme(data: ThemeData.dark(), child: child),
);
```

### 3. Create an action widget

Each `ManifestAction.builder` is the `WidgetBuilder` for that action — the Stream Deck event for an action context is
dispatched to its `builder`. Inside, the action info is available via `StreamDeck.actionOf(context)`. Use
`StreamDeckAction` to wrap your UI — it handles routing to `Keypad` or `Dial` based on the controller type.

```dart
class CounterAction extends StatefulWidget {
  const CounterAction({super.key});

  @override
  State<CounterAction> createState() => _CounterActionState();
}

class _CounterActionState extends State<CounterAction> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      onKeyDown: () => setState(() => _count++),
      onDialRotate: (ticks) => setState(() => _count += ticks),
      onDialDown: () => setState(() => _count = 0),
      builder: (context) {
        final isEncoder = StreamDeck.actionOf(context)?.payload.controller == Controller.encoder;
        return Container(
          color: Colors.black,
          child: Center(
            child: Text(
              isEncoder ? '$_count taps' : '$_count',
              style: TextStyle(color: Colors.white, fontSize: isEncoder ? 20 : 32),
            ),
          ),
        );
      },
    );
  }
}
```

### 4. Build and install

```bash
flutter pub run streamdeck_flutter build -i com.example.my-plugin
```

Builds the app, bundles the plugin, links it, and restarts the Stream Deck app.

## Action Types

### Keypad + Encoder (default)

```dart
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
)
```

### Keypad only

```dart
ManifestAction.keypad(
  id: 'key-action',
  name: 'Key Action',
  states: const [ManifestState(image: 'assets/imgs/icon')],
)
```

### Encoder only

```dart
ManifestAction.encoder(
  id: 'dial-action',
  name: 'Dial Action',
  states: const [ManifestState(image: 'assets/imgs/icon')],
)
```

## StreamDeckAction Widget

Wrap your action UI in `StreamDeckAction`. It provides a single `builder` that renders for both keypad and encoder —
check `StreamDeck.actionOf(context)?.payload.controller` to differentiate:

```dart
StreamDeckAction(
  onKeyDown: () { /* key pressed */ },
  onKeyUp: () { /* key released */ },
  onDialRotate: (ticks) { /* dial rotated */ },
  onDialDown: () { /* dial pressed */ },
  onDialUp: () { /* dial released */ },
  onTouchTap: (position) { /* touchscreen tapped */ },
  onSettings: (json) { /* settings changed */ },
  builder: (context) => MyWidget(),
)
```

A tile is captured only after something inside it repaints, nested `RepaintBoundary`s included, so an idle deck does
no GPU work. Set `animating: true` if pixels change without anything repainting: a `FadeTransition` or an `Opacity`
only updates its layer's opacity, so the tile would never be marked dirty. Animations that repaint, such as
`TweenAnimationBuilder` or a `CustomPainter`, don't need it.

## Settings

Access action settings:

```dart
final action = StreamDeck.actionOf(context)!;
final color = action.payload.setting<String>('color') ?? '#FFFFFF';
```

Persist settings:

```dart
final client = StreamDeck.clientOf(context);
client.setSettings(settings: {'color': '#FF0000'});
```

`StreamDeck.clientOf`, and `client` from `StreamDeckMixin`, return an `ActionClient` for the current action. Plugin-wide
calls are on `client.plugin`, for example `client.plugin.getGlobalSettings()`.

## CLI Commands

```bash
# Build and install (profile mode)
flutter pub run streamdeck_flutter build -i com.example.my-plugin

# Build in release mode
flutter pub run streamdeck_flutter build -i com.example.my-plugin -m release

# Build and attach for development (debug mode + hot reload)
flutter pub run streamdeck_flutter run -i com.example.my-plugin

# Unlink before building (clean install)
flutter pub run streamdeck_flutter run -i com.example.my-plugin -u

# Assemble the bundle only, leaving the Stream Deck app alone
flutter pub run streamdeck_flutter build -i com.example.my-plugin -m release --no-link
```

To test a plugin without hardware, run that last bundle in [`streamdeck_simulator`](../streamdeck_simulator/).

## Architecture

```
Stream Deck App (WS Server)
    |  WebSocket JSON
Flutter macOS App (WS Client / Plugin)
    |-- StreamDeckPlugin      -> top-level widget, manifest, per-action builder dispatch
    |-- Client / ActionClient -> connects, registers, sends setImage/setFeedback
    |-- Raster                -> captures each repainted tile, change detection, PNG encode
    |-- FrameSender           -> sends frames, holds them back while the app falls behind
    '-- StreamDeckAction      -> maps the SD event stream to Flutter callbacks
```

`runStreamDeckPlugin` mounts the plugin in a detached render tree (its own `RenderView`/`PipelineOwner`) flushed every frame,
so the macOS window is never shown. Each action's `RepaintBoundary` is captured independently at the device's reported
pixel ratio (the Stream Deck + reports `1.0`). Only changed tiles are sent (FNV hash comparison) to minimize WebSocket
traffic, and PNG encoding runs on a background isolate to keep it off the render thread.

The plugin exits when its connection is lost, and the Stream Deck app relaunches it with a fresh port.

The `manifest.json` is generated automatically by the plugin on startup from the `Manifest` Dart object. Action UUIDs
use short IDs (e.g. `'counter'`) that are auto-prefixed with the plugin UUID (e.g. `com.example.my-plugin.counter`).

## Encoder Layout (canvas.json)

The framework renders encoder touchscreen strips as pixel data using a `canvas.json` layout file bundled as a package
asset. The manifest encoder block is generated automatically with the correct path, and the Stream Deck app reads the
layout from the manifest.

Assets (icons, layouts, UI files) are discovered automatically from the built app's `AssetManifest.bin` and symlinked
into the plugin bundle. No manual asset copying is needed.
