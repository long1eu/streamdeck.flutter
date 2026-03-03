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
  main.dart                          # Entry point, CLI arg parsing, wiring
  services/
    stream_deck_client.dart          # WebSocket client, SD protocol, context tracking
    frame_capture_service.dart       # RepaintBoundary capture, tile slicing, change detection
    input_injection_service.dart     # SD event → Flutter gesture mapping, layout constants
streamdeck-plugin/
  com.long1eu.flutter-display.sdPlugin/
    manifest.json                    # SD plugin manifest (Keypad + Encoder actions)
    layouts/canvas.json              # Full-canvas pixmap layout for encoder touchscreen
    imgs/                            # Placeholder plugin/action icons
macos/Runner/
  MainFlutterWindow.swift            # Always-hidden window (headless plugin)
test_client.dart                     # Mock SD WebSocket server for testing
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
| keySize | 144 | Logical px per key side |
| encoderWidth | 200 | Logical px per encoder touch strip width |
| encoderHeight | 100 | Logical px per encoder touch strip height |
| encoderTop | 288 | Y offset where encoder strip starts (keyRows * keySize) |

Total canvas: **576 x 388** logical pixels (1152 x 776 @2x).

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

To install, copy the built `.app` into the `.sdPlugin` folder and install:

```bash
# Build the app
flutter build macos

# Copy into plugin bundle
cp -R build/macos/Build/Products/Release/flutter_remote_display.app \
  streamdeck-plugin/com.long1eu.flutter-display.sdPlugin/

# Install (symlink into SD plugins dir)
ln -sf "$(pwd)/streamdeck-plugin/com.long1eu.flutter-display.sdPlugin" \
  ~/Library/Application\ Support/com.elgato.StreamDeck/Plugins/com.long1eu.flutter-display.sdPlugin
```

Then restart the Stream Deck app.
