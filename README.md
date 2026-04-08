# Stream Deck Flutter

A Dart/Flutter monorepo for building Elgato Stream Deck plugins with Flutter. Renders Flutter UI offscreen, slices frames into key-sized tiles and touchscreen strips, and pushes them as base64 PNG via the Stream Deck WebSocket protocol. Input events from the Stream Deck are injected back into Flutter's gesture system.

**Platform:** macOS only. The Flutter plugin runs as a headless macOS app — no other platforms are supported.

**macOS App Sandbox must be disabled** (or the network client entitlement added). The plugin connects to the Stream Deck app via a local WebSocket. See the [streamdeck_flutter README](packages/streamdeck_flutter/README.md#requirements) for details.

Target device: **Stream Deck +** (4x2 keys at 144x144px @2x, 4 encoder slots with 200x100px touchscreen strips at 400x200px @2x).

## Packages

| Package | Description |
|---------|-------------|
| [`streamdeck_client`](packages/streamdeck_client/) | Pure Dart client for the Stream Deck WebSocket protocol. Handles connection, reconnection, typed events, commands, manifest models, and device layout constants. No Flutter dependency. |
| [`streamdeck_flutter`](packages/streamdeck_flutter/) | Flutter framework for building SD plugins. Offscreen rendering, tile slicing with change detection, gesture injection, and CLI tooling for build/scaffold/docs. |

```
streamdeck_flutter → streamdeck_client (path dependency)
```

## Architecture

```
Stream Deck App (WS Server)
    ↕ WebSocket JSON
Flutter macOS App (WS Client / Plugin)
    ├── streamdeck_client      → connects, registers, sends commands
    ├── streamdeck_flutter     → offscreen render, tile slicing, gesture injection
    └── example/               → demo plugin with 4 actions
```

## Quick Start

### 1. Add the dependency

```yaml
dependencies:
  streamdeck_flutter: ^0.3.0
```

### 2. Create your plugin

```dart
import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const _binary = 'my_plugin';
const _uuid = 'com.example.my-plugin';

void main(List<String> args) {
  HeadlessBinding.ensureInitialized();
  runApp(MyPlugin(connection: ConnectionInfo.fromArgs(args)));
}

class MyPlugin extends StatelessWidget {
  const MyPlugin({super.key, required this.connection});

  final ConnectionInfo connection;

  @override
  Widget build(BuildContext context) {
    return StreamDeckPlugin(
      connection: connection,
      actionBuilder: (context) {
        final action = StreamDeck.actionOf(context)!;
        return switch (action.action) {
          '$_uuid.counter' => const CounterAction(),
          _ => const Placeholder(),
        };
      },
      manifest: Manifest(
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
        final isEncoder = StreamDeck.actionOf(context)?.payload.controller == ActionType.encoder;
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

## CLI Tools

```bash
# Build and install (profile mode)
flutter pub run streamdeck_flutter build -i com.example.my-plugin

# Build in release mode
flutter pub run streamdeck_flutter build -i com.example.my-plugin -m release

# Build and attach for development (debug + hot reload)
flutter pub run streamdeck_flutter run -i com.example.my-plugin

# Unlink before building (clean install)
flutter pub run streamdeck_flutter run -i com.example.my-plugin -u

# Generate README from manifest
flutter pub run streamdeck_flutter:docs
```

## Development

```bash
# Run tests
cd packages/streamdeck_client && dart test
cd packages/streamdeck_flutter && flutter test

# Analyze
cd packages/streamdeck_client && dart analyze
cd packages/streamdeck_flutter && flutter analyze

# Code generation (freezed / json_serializable)
cd packages/streamdeck_client && dart run build_runner build --delete-conflicting-outputs
cd packages/streamdeck_flutter && dart run build_runner build --delete-conflicting-outputs
```

## Example Plugin

The [`example/`](packages/streamdeck_flutter/example/) directory contains a demo plugin with four actions:

| Action | Type | Features |
|--------|------|----------|
| **Tapper** | Keypad + Encoder | REST API polling, settings persistence, dose logging |
| **Animation** | Keypad + Encoder | 8 animation styles, dial speed control, tap to cycle |
| **Dial Driven** | Keypad + Encoder | Dial-scrubbed animation, auto-play toggle |
| **Hello World** | Keypad + Encoder | Simple tap counter, dial adjust, reset on press |

## How It Works

1. The Stream Deck app launches the plugin with CLI args (`-port`, `-pluginUUID`, `-registerEvent`, `-info`).
2. `streamdeck_client` connects via WebSocket and registers with the SD app.
3. `streamdeck_flutter` runs a headless macOS window (always hidden) and renders your action widgets offscreen at 2.0x pixel ratio.
4. The raster service captures the full frame, slices it into per-action tiles (keys at 144x144px, encoder strips at 200x100px), and sends only changed tiles (FNV hash comparison) as base64 PNG over the WebSocket.
5. SD input events (`keyDown`, `dialRotate`, `touchTap`, etc.) are translated into Flutter pointer/scroll events and injected into the gesture system, so your widgets respond naturally.

## License

See [LICENSE](LICENSE) for details.
