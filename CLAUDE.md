# Stream Deck Flutter Monorepo

A Dart/Flutter monorepo for building Elgato Stream Deck plugins with Flutter. Renders Flutter UI offscreen, slices frames into key-sized tiles and touchscreen strips, and pushes them as base64 PNG via the Stream Deck WebSocket protocol. Input events from the Stream Deck are injected back into Flutter's gesture system.

Target device: **Stream Deck +** (4x2 keys at 144x144px @2x, 4 encoder slots with 200x100px touchscreen strips at 400x200px @2x).

## Architecture

```
Stream Deck App (WS Server)
    ↕ WebSocket JSON
Flutter macOS App (WS Client / Plugin)
    ├── streamdeck_client      → pure Dart: connects, registers, sends commands
    ├── streamdeck_flutter     → Flutter: offscreen render, tile slicing, gesture injection
    └── example/               → demo plugin with 4 actions
```

## Monorepo Structure

```
packages/
  streamdeck_client/           # Pure Dart — SD WebSocket protocol client
    lib/src/
      client.dart              # WebSocket client, reconnection, scoped API
      connection.dart          # ConnectionInfo, Connection state (freezed)
      protocol.dart            # Typed event/command models (freezed)
      manifest.dart            # Manifest models for manifest.json generation
      layout.dart              # Device layout constants (key sizes, gaps, margins)

  streamdeck_flutter/          # Flutter — offscreen rendering framework
    lib/src/
      actions/
        action.dart            # StreamDeckAction — dispatches SD events to callbacks
        dial.dart              # Dial — positions encoder touchscreen strip
        keypad.dart            # Keypad — positions key in grid
      binding.dart             # HeadlessFlutterBinding for hidden macOS windows
      context.dart             # StreamDeck InheritedWidget (context access)
      fps.dart                 # FPS counter overlay (debug only)
      models.dart              # ActionInfo frame/timing models (freezed)
      plugin.dart              # StreamDeckPlugin — top-level app widget
      raster.dart              # Raster — RepaintBoundary capture, change detection
      registration.dart        # Action registration mixin + gesture injection
    bin/
      build.dart               # Build, bundle, and install SD plugin
      create.dart              # Scaffold new action (widget + settings + manifest)
      docs.dart                # Generate README from manifest
      scaffolder.dart          # Template generation helpers
    test/
      client_test.dart         # CLI arg parsing, JSON model tests
      plugin_test.dart         # StreamDeck, Keypad, Dial widget tests
      layout_test.dart         # Layout constant and device ID tests
      raster_test.dart         # FNV hash tests
      raster_dirty_test.dart   # Registration and dirty tracking tests
      gesture_injection_test.dart  # Tap and scroll injection from SD events
      scaffolder_test.dart     # Scaffolder template tests
      helpers.dart             # Test harness utilities
    example/                   # Demo plugin (Flutter macOS app)
      lib/
        main.dart              # Plugin entry point with manifest + action builders
        widgets/
          tapper.dart          # REST polling, dose logging
          animation_key.dart   # 8 animation styles, dial speed control
          dial_driven_animation.dart  # Dial-scrubbed animation
          hello_world.dart     # Minimal tap counter
      assets/
        imgs/                  # Plugin/action icons (SVG)
        layouts/               # Encoder touchscreen layouts
        ui/tapper.html         # Property inspector UI
```

## Package Dependency Graph

```
streamdeck_flutter → streamdeck_client (path dependency)
example/           → streamdeck_flutter (parent package)
```

## Stream Deck Protocol

The SD app launches the plugin with CLI args: `-port`, `-pluginUUID`, `-registerEvent`, `-info`.

- **Registration**: connect to `ws://localhost:{port}`, send `{"event": registerEvent, "uuid": pluginUUID}`
- **Inbound events**: `willAppear`, `willDisappear`, `keyDown`, `keyUp`, `touchTap`, `dialRotate`, `dialDown`, `dialUp`, `didReceiveSettings`
- **Outbound commands**: `setImage` (base64 PNG for keys), `setFeedback` (base64 PNG for encoder touchscreen via `canvas` key), `setTitle`, `setFeedbackLayout`, `setSettings`, `showAlert`, `showOk`, `setState`

## Layout Constants (StreamDeckLayout)

| Property | Value | Description |
|---|---|---|
| keyCols | 4 | Key columns |
| keyRows | 2 | Key rows |
| keySize | 122 | Key side (px) |
| keyMarginLeft | 12 | Left margin to first key |
| keyMarginTop | 11 | Top margin to first key |
| keyGapH | 97 | Horizontal gap between keys |
| keyGapV | 38 | Vertical gap between key rows |
| touchSlotWidth | 200 | Touchscreen slot width (800 / 4) |
| touchHeight | 100 | Touchscreen strip height |
| touchTop | 380 | Y offset where touchscreen starts |

Total canvas: **800 x 480** logical pixels (1600 x 960 @2x).

## Commands

```bash
# Run tests (from each package)
cd packages/streamdeck_client && dart test
cd packages/streamdeck_flutter && flutter test

# Analyze
cd packages/streamdeck_client && dart analyze
cd packages/streamdeck_flutter && flutter analyze

# Build the example plugin
cd packages/streamdeck_flutter && flutter pub run streamdeck_flutter:build

# Scaffold a new action
cd packages/streamdeck_flutter && flutter pub run streamdeck_flutter:create my_action

# Generate README from manifest
cd packages/streamdeck_flutter && flutter pub run streamdeck_flutter:docs

# Code generation (freezed/json_serializable)
cd packages/streamdeck_client && dart run build_runner build --delete-conflicting-outputs
cd packages/streamdeck_flutter && dart run build_runner build --delete-conflicting-outputs
```

## Key Design Decisions

- **Two-package split**: `streamdeck_client` is pure Dart (no Flutter dependency) so it can be used in CLI tools, servers, or non-Flutter plugins. `streamdeck_flutter` adds the rendering layer.
- **Tile-based rendering**: Full frame captured once, sliced per action context. Only changed tiles sent (FNV hash comparison) to minimize WebSocket traffic.
- **Pixel ratio**: Always captures at 2.0x for Retina Stream Deck displays. Tile slicing multiplies logical rects by 2.0 for pixel-space cropping.
- **Headless**: macOS window is always hidden. The app exists only to render offscreen and push frames.
- **Action context tracking**: `willAppear`/`willDisappear` events maintain a map of active action contexts with their controller type and grid position. Tile regions are rebuilt when contexts change.
- **Input mapping**: Key press coordinates map to the center of the corresponding key tile. Touch taps use `tapPos` relative to the encoder strip. Dial rotation maps to `PointerScrollEvent`.
- **Manifest from code**: `manifest.json` is generated at build time from the `PluginManifest` Dart object. Action UUIDs use short IDs that are auto-prefixed with the plugin UUID.

## SD Plugin Bundle

```bash
# Build and install
cd packages/streamdeck_flutter
flutter pub run streamdeck_flutter:build

# Or manually: build, assemble, symlink
flutter build macos
ln -sf "$(pwd)/build/com.example.flutter.sdPlugin" \
  ~/Library/Application\ Support/com.elgato.StreamDeck/Plugins/com.example.flutter.sdPlugin
```

Then restart the Stream Deck app.
