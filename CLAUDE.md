# Flutter Stream Deck Plugin

A Flutter macOS app that acts as an Elgato Stream Deck plugin. Renders Flutter UI offscreen, slices frames into key-sized tiles and touchscreen strips, and pushes them as base64 PNG via the Stream Deck WebSocket protocol. Input events from the Stream Deck are injected back into Flutter's gesture system.

Target device: **Stream Deck +** (4x2 keys at 144x144px @2x, 4 encoder slots with 200x100px touchscreen strips at 400x200px @2x).

## Architecture

```
Stream Deck App (WS Server)
    ↕ WebSocket JSON
Flutter macOS App (WS Client / Plugin)
    ├── StreamDeckClient      → connects, registers, sends setImage/setFeedback
    ├── FrameCaptureService   → captures UI, slices into tiles, diff detection
    └── InputInjectionService → maps SD events to Flutter pointer/scroll events
```

## Project Structure

```
lib/
  streamdeck_flutter.dart              # Barrel file — public API exports
  src/
    stream_deck_client.dart            # WebSocket client, SD protocol, context tracking
    stream_deck_plugin.dart            # StreamDeckPlugin widget, StreamDeckScope, Key/Dial widgets
    stream_deck_event.dart             # Sealed event hierarchy (KeyDown, DialRotate, etc.)
    stream_deck_layout.dart            # Physical layout constants for SD+
    frame_capture_service.dart         # RepaintBoundary capture, tile slicing, change detection
    models.dart                        # ActionContext, ActionPayload (freezed)
    tool/
      manifest.dart                    # SD manifest JSON schema (build/tooling only, not runtime)
test/
  stream_deck_plugin_test.dart         # Widget tests for StreamDeckScope, StreamDeckKey, StreamDeckDial
  stream_deck_event_test.dart          # StreamDeckActionController tests
  stream_deck_client_test.dart         # CLI arg parsing, JSON model tests
  stream_deck_layout_test.dart         # Layout constant and device ID tests
  frame_capture_service_test.dart      # FNV hash tests
  frame_capture_dirty_test.dart        # Tile registration and dirty tracking tests
example/
  lib/
    main.dart                          # Entry point, CLI arg parsing, wiring
    actions.dart                       # Action UUID constants
    widgets/
      tapper.dart                      # Tapper action (key + dial)
      tapper_settings.dart             # TapperSettings (freezed)
      demo_animation_key.dart          # Demo animation key
  streamdeck/
    manifest.json                      # SD plugin manifest (Keypad + Encoder actions)
  assets/
    imgs/                              # Plugin/action icons
    layouts/canvas.json                # Full-canvas pixmap layout for encoder touchscreen
    ui/tapper.html                     # Property inspector UI
scripts/
  build_plugin.sh                      # Assembles .sdPlugin bundle in build/
  dev.sh                               # Hot-reload dev workflow with mock server
```

## Stream Deck Protocol

The app receives CLI args from the Stream Deck app: `-port`, `-pluginUUID`, `-registerEvent`, `-info`.

- **Registration**: connect to `ws://localhost:{port}`, send `{"event": registerEvent, "uuid": pluginUUID}`
- **Inbound events**: `willAppear`, `willDisappear`, `keyDown`, `keyUp`, `touchTap`, `dialRotate`, `dialDown`, `dialUp`
- **Outbound commands**: `setImage` (base64 PNG for keys), `setFeedback` (base64 PNG for encoder touchscreen via `canvas` key), `setTitle`, `setFeedbackLayout`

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
# Analyze
flutter analyze

# Build
flutter build macos

# Run tests
flutter test

# Run mock SD server for manual testing
dart run test_client.dart
# Then launch app with the CLI args printed by the mock server
```

## Key Design Decisions

- **Tile-based rendering**: Full frame is captured once, then sliced per action context. Only changed tiles are sent (hash comparison) to minimize WebSocket traffic.
- **Pixel ratio**: Always captures at 2.0x for Retina Stream Deck displays. Tile slicing multiplies logical rects by 2.0 for pixel-space cropping.
- **Headless**: macOS window is always hidden. The app exists only to render offscreen and push frames.
- **Action context tracking**: `willAppear`/`willDisappear` events maintain a map of active action contexts with their controller type and grid position. Tile regions are rebuilt when contexts change.
- **Input mapping**: Key press coordinates map to the center of the corresponding key tile. Touch taps use `tapPos` relative to the encoder strip. Dial rotation maps to `PointerScrollEvent`.

## SD Plugin Bundle

```bash
# Build and assemble the .sdPlugin bundle
bash scripts/build_plugin.sh

# Install (symlink into SD plugins dir)
ln -sf "$(pwd)/build/eu.long1.flutter.sdPlugin" \
  ~/Library/Application\ Support/com.elgato.StreamDeck/Plugins/eu.long1.flutter.sdPlugin
```

Then restart the Stream Deck app.
