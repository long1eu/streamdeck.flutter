# Flutter Stream Deck Plugin

A Flutter macOS app that acts as an Elgato Stream Deck plugin. Renders Flutter UI offscreen, slices frames into key-sized tiles and touchscreen strips, and pushes them as base64 PNG via the Stream Deck WebSocket protocol. Input events from the Stream Deck are injected back into Flutter's gesture system.

Target device: **Stream Deck +** (4x2 keys at 144x144px @2x, 4 encoder slots with 200x100px touchscreen strips at 400x200px @2x).

## Architecture

```
Stream Deck App (WS Server)
    ↕ WebSocket JSON
Flutter macOS App (WS Client / Plugin)
    ├── StreamDeckClient      → connects, registers, sends setImage/setFeedback
    ├── RasterService         → captures UI, slices into tiles, change detection
    └── ActionRegistration    → maps SD events to Flutter pointer/scroll events
```

## Project Structure

```
lib/
  streamdeck_flutter.dart              # Library file — all src files are parts
  src/
    stream_deck_client.dart            # WebSocket client, SD protocol, context tracking
    stream_deck_plugin.dart            # StreamDeckPlugin widget — top-level app widget
    stream_deck_scope.dart             # StreamDeckScope, StreamDesk inherited widgets
    stream_deck_action.dart            # StreamDeckAction — dispatches SD events to callbacks
    stream_deck_action_registration_mixin.dart  # Action lifecycle + gesture injection
    stream_deck_keypad.dart            # StreamDeckKeypad — positions key in grid
    stream_deck_encoder.dart           # StreamDeckEncoder — positions encoder touchscreen strip
    stream_deck_layout.dart            # Physical layout constants for SD+
    raster_service.dart                # RepaintBoundary capture, change detection, frame emission
    fps_overlay.dart                   # FPS counter overlay widget
    headless_flutter_binding.dart      # Custom binding for hidden macOS windows
    models.dart                        # ActionInfo, PluginSetup, ActionFrame (freezed)
test/
  stream_deck_plugin_test.dart         # Widget tests for StreamDeckScope, StreamDeckKeypad, StreamDeckEncoder
  stream_deck_action_controller_test.dart  # StreamDeckActionController unit tests
  stream_deck_client_test.dart         # CLI arg parsing, JSON model tests
  stream_deck_layout_test.dart         # Layout constant and device ID tests
  raster_service_test.dart             # FNV hash tests
  raster_service_dirty_test.dart       # Registration and dirty tracking tests
  gesture_injection_test.dart          # Tap and scroll injection from SD events
example/
  lib/
    main.dart                          # Entry point, CLI arg parsing, wiring
    actions.dart                       # Action UUID constants
    widgets/
      tapper.dart                      # Tapper action (key + dial)
      tapper_settings.dart             # TapperSettings (freezed)
      demo_animation_key.dart          # Demo animation key
      animation_key.dart               # Animation key with 8 styles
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
