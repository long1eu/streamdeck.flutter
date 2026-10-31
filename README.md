# Stream Deck Flutter

![A Stream Deck + layout with twelve Flutter animations running: eight on the keys and four on the touch strip](docs/images/deck.gif)

A Dart/Flutter monorepo for building Elgato Stream Deck plugins with Flutter. Renders Flutter UI headless (no on-screen window), captures each action's region as a key-sized tile or touchscreen strip, and pushes them as base64 PNG via the Stream Deck WebSocket protocol. Input events from the Stream Deck arrive as a typed event stream, surfaced through `StreamDeckAction` callbacks.

**Platform:** macOS only. The Flutter plugin runs as a headless macOS app — no other platforms are supported.

**macOS App Sandbox must be disabled** (or the network client entitlement added). The plugin connects to the Stream Deck app via a local WebSocket. See the [streamdeck_flutter README](packages/streamdeck_flutter/README.md#requirements) for details.

Target device: **Stream Deck +** (4x2 keys at 120px logical, 4 encoder slots with 200x100px logical touchscreen strips). Tiles are captured at the device's reported pixel ratio (the Stream Deck + reports `1.0`).

## Flutter Animations on the Deck

A tile is a Flutter widget, so the animation code you would write for an app, such as an `AnimationController` driving a `CustomPainter`, runs on a key or a dial section. The plugin captures tiles at up to 16 fps and sends only the ones that changed.

The images on this page are frames from the [example plugin](packages/streamdeck_flutter/example/) running in [`streamdeck_simulator`](packages/streamdeck_simulator/), not from a physical deck. The tile pixels are what the plugin sent. The dark body and the dials are drawn around them, and [`tool/readme_gifs/`](tool/readme_gifs/) rebuilds the images. The code uses the API on `main`, which is ahead of the published 0.4.0: see `Unreleased` in the [changelog](packages/streamdeck_flutter/CHANGELOG.md).

### One widget on a key or a dial

![Four animations, each on a key above the same animation on a section of the touch strip](docs/images/styles.gif)

Each column is one widget, on a 120x120 key and on a 200x100 dial section. The left column is this code:

```dart
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class RippleAction extends StatefulWidget {
  const RippleAction({super.key, required this.color});

  final Color color;

  @override
  State<RippleAction> createState() => _RippleActionState();
}

class _RippleActionState extends State<RippleAction> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 3))
    ..repeat();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      builder: (context) => Container(
        color: Colors.black,
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (context, _) => CustomPaint(
            painter: _RipplePainter(progress: _ctrl.value, color: widget.color),
          ),
        ),
      ),
    );
  }
}

class _RipplePainter extends CustomPainter {
  _RipplePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final maxR = size.shortestSide * 0.45;

    for (var i = 0; i < 4; i++) {
      final phase = (progress + i / 4) % 1.0;
      final ring = Paint()
        ..color = color.withValues(alpha: (1.0 - phase) * 0.6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.0 * (1.0 - phase);
      canvas.drawCircle(center, maxR * phase, ring);
    }

    final dot = Paint()
      ..shader = RadialGradient(colors: [Colors.white, color]).createShader(Rect.fromCircle(center: center, radius: 6));
    canvas.drawCircle(center, 5 + sin(progress * 2 * pi), dot);
  }

  @override
  bool shouldRepaint(_RipplePainter old) => old.progress != progress || old.color != color;
}
```

Register it in the manifest:

```dart
ManifestAction(
  id: 'ripple',
  name: 'Ripple',
  states: const [ManifestState(image: 'assets/imgs/action-icon')],
  builder: (context) => const RippleAction(color: Color(0xFF1E88E5)),
),
```

The painter repaints on every tick, so `animating` stays off. Set `animating: true` on `StreamDeckAction` only for pixels that change without a repaint, such as a `FadeTransition` or an `Opacity`. The other styles are in [`example/lib/widgets/animations/`](packages/streamdeck_flutter/example/lib/widgets/animations/).

### Driven by a dial

![Four dials turned one at a time, with the animation above each one following it](docs/images/dial-scrub.gif)

Here the frames come from `dialRotate` events and nothing else. Turning a dial moves its animation forwards or backwards, and each dial has its own state:

```dart
class _DialDrivenAnimationState extends State<DialDrivenAnimation> with SingleTickerProviderStateMixin {
  double _progress = 0.0;
  bool _autoPlay = false;

  // ...

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      onDialRotate: (ticks) => setState(() => _progress = (_progress + ticks / 20) % 1.0),
      onDialDown: _toggleAutoPlay,
      onTouchTap: (_) => _toggleAutoPlay(),
      onKeyDown: _toggleAutoPlay,
      builder: (context) => _AnimationCanvas(progress: _progress, color: widget.color, autoPlay: _autoPlay),
    );
  }
}
```

A tile that isn't changing sends nothing. In this recording the four tiles sent 82 frames for 82 dial ticks. The full widget is [`dial_driven_animation.dart`](packages/streamdeck_flutter/example/lib/widgets/dial_driven_animation.dart).

### One image across the deck

![A radar sweep crossing every key and the touch strip, with a grid and rings that line up across the gaps](docs/images/panorama.gif)

The same action sits on all twelve slots, and each one paints its slice of a shared canvas, so the sweep, grid and rings line up across the gaps. The action works out where its tile sits and passes that to the painter:

```dart
final action = StreamDeck.actionOf(context)!;
final layout = StreamDeck.layoutOf(context);
final isEncoder = action.payload.controller == Controller.encoder;
final tile = tileWorldRect(layout, isEncoder, action.payload.coordinates.column, action.payload.coordinates.row);
final world = panoramaWorld(layout);

return StreamDeckAction(
  builder: (context) => AnimatedBuilder(
    animation: _controller,
    builder: (context, _) => CustomPaint(
      painter: CalibrationPainter(tileRect: tile, worldSize: world, ms: _clock.elapsedMilliseconds.toDouble()),
    ),
  ),
);
```

The painter draws in canvas coordinates and keeps its own slice. `_clock` is one `Stopwatch` shared by every tile, which keeps them in step:

```dart
canvas.clipRect(Offset.zero & size);
canvas.scale(size.width / tileRect.width, size.height / tileRect.height);
canvas.translate(-tileRect.left, -tileRect.top);
```

`tileWorldRect` and `panoramaWorld` are helpers in the example's [`panorama.dart`](packages/streamdeck_flutter/example/lib/widgets/panorama.dart), not part of the framework. The action also has Aurora, Starfield and Pulse styles.

## Packages

| Package | Description |
|---------|-------------|
| [`streamdeck_client`](packages/streamdeck_client/) | Pure Dart client for the Stream Deck WebSocket protocol. Handles the connection, typed events, commands, and raw action/device state. No Flutter dependency. |
| [`streamdeck_flutter`](packages/streamdeck_flutter/) | Flutter framework for building SD plugins. Headless rendering, per-action tile capture with change detection and PNG encoding, manifest and layout models, and CLI tooling for build/run. |

```
streamdeck_flutter → streamdeck_client (path dependency)
```

## Architecture

```
Stream Deck App (WS Server)
    ↕ WebSocket JSON
Flutter macOS App (WS Client / Plugin)
    ├── streamdeck_client      → connects, registers, sends commands, events
    ├── streamdeck_flutter     → headless render, per-action tile capture, PNG encode
    └── example/               → demo plugin with 5 actions
```

## Quick Start

### 1. Add the dependency

```yaml
dependencies:
  streamdeck_flutter: ^0.4.0
```

This guide follows the API on `main`. The published 0.4.0 still has the older API: see `Unreleased` in the [changelog](packages/streamdeck_flutter/CHANGELOG.md).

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

The [`example/`](packages/streamdeck_flutter/example/) directory contains a demo plugin with five actions:

| Action | Type | Features |
|--------|------|----------|
| **Tapper** | Keypad + Encoder | REST API polling, settings persistence, dose logging |
| **Animation** | Keypad + Encoder | 8 animation styles, dial speed control on 4 of them, tap to cycle |
| **Dial Driven** | Keypad + Encoder | Dial-scrubbed animation, auto-play toggle |
| **Hello World** | Keypad + Encoder | Simple tap counter, dial adjust, reset on press |
| **Panorama** | Keypad + Encoder | One device-wide animation across every key and dial |

## How It Works

1. The Stream Deck app launches the plugin with CLI args (`-port`, `-pluginUUID`, `-registerEvent`, `-info`).
2. `streamdeck_client` connects via WebSocket and registers with the SD app.
3. `runStreamDeckPlugin` mounts your plugin in a detached render tree (no on-screen window) and renders at the device's reported pixel ratio.
4. The raster service captures each action's `RepaintBoundary` independently, sends only changed tiles (FNV hash comparison) as base64 PNG over the WebSocket, and encodes the PNG on a background isolate.
5. SD input events (`keyDown`, `dialRotate`, `touchTap`, etc.) arrive on the typed event stream (`client.eventsFor`) and are surfaced as `StreamDeckAction` callbacks (`onKeyDown`, `onDialRotate`, …).
6. The plugin has no reconnection: it exits when its connection is lost, and the Stream Deck app relaunches it with a fresh port.

## License

BSD 3-Clause. See the licence files in [`streamdeck_client`](packages/streamdeck_client/LICENSE) and [`streamdeck_flutter`](packages/streamdeck_flutter/LICENSE).
