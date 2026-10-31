# Stream Deck Flutter Monorepo

A Dart/Flutter monorepo for building Elgato Stream Deck plugins with Flutter. Renders Flutter UI headless (no on-screen window), captures each action's region as a key-sized tile or touchscreen strip, and pushes them as base64 PNG via the Stream Deck WebSocket protocol. Actions receive input (key/dial/touch) as typed events from the protocol stream (`client.eventsFor`), surfaced through `StreamDeckAction` callbacks.

Target device: **Stream Deck +** (4×2 keys at 120×120, 4 encoders sharing an 800×100 touchscreen strip, so 200×100 each). Other Stream Deck devices are described in `Layout.forDevice`.

## Architecture

```
Stream Deck App (WS Server)
    ↕ WebSocket JSON
Flutter macOS App (WS Client / Plugin)
    ├── streamdeck_client      → pure Dart: connects, registers, sends commands, events
    ├── streamdeck_flutter     → Flutter: headless render, tile slicing, PNG encode
    ├── streamdeck_flutter/example/  → demo plugin with 5 actions
    └── long1eu/               → personal plugin (taper, desk, air conditioner)

streamdeck_simulator           → stands in for the Stream Deck app and a Stream Deck +, launches a plugin to test it
```

## Monorepo Structure

```
packages/
  streamdeck_client/           # Pure Dart — SD WebSocket protocol client
    lib/src/
      client.dart              # Client (connection, plugin-wide commands), ActionClient (per-action commands)
      registration.dart        # RegistrationParameters, RegistrationInfo, DeviceInfo: the launch arguments (freezed)
      protocol.dart            # Sealed event models, ActionInfo, payloads (freezed)

  streamdeck_flutter/          # Flutter — headless rendering framework
    lib/src/                   # flat layout, exported via lib/streamdeck_flutter.dart
      action.dart              # StreamDeckAction — dispatches SD events to callbacks
      binding.dart             # HeadlessBinding for hidden macOS windows (not exported)
      boundary.dart            # RepaintBoundary widget wrapping each action
      context.dart             # StreamDeck InheritedWidget (context access)
      dial.dart                # Dial — positions encoder touchscreen strip
      fps.dart                 # FPS counter overlay (debug only)
      frame_sender.dart        # FrameSender — sends frames, holds them back while the app falls behind (not exported)
      grid.dart                # buildGrid — device grid with empty-slot placeholders
      headless.dart            # runHeadless — detached render tree, no on-screen window (not exported)
      keypad.dart              # Keypad — positions key in grid
      layout.dart              # Layout — per-device grid/key/encoder geometry
      logging.dart             # Plugin logging setup
      manifest.dart            # Manifest models for manifest.json generation (freezed); ManifestAction.builder renders the action
      png_worker.dart          # PngWorker — background isolate that PNG-encodes tiles
      raster.dart              # Raster — captures repainted tiles, FNV change detection, dispatch to PngWorker
      registration.dart        # Action registration (CaptureBoundary ↔ Raster); gesture injection (unused headless)
      streamdeck.dart          # runStreamDeckPlugin entry point, StreamDeckPlugin top-level widget
      tile.dart                # Tile model: one action's capture state and latest frame (freezed)
      timing.dart              # Frame timing / fps models (freezed)
    bin/
      streamdeck_flutter.dart  # CLI entrypoint: `build` and `run` subcommands
      src/
        build_command.dart     # Build, bundle, link, restart the plugin
        run_command.dart       # Build, link, restart, attach for hot reload
        helpers.dart           # Shared bundle/link helpers
    test/
      client_test.dart         # CLI arg parsing, JSON model tests
      plugin_test.dart         # StreamDeck, Keypad, Dial widget tests
      layout_test.dart         # Layout constant and device ID tests
      raster_test.dart         # FNV hash tests
      raster_dirty_test.dart   # Registration and dirty tracking tests
      raster_capture_test.dart # Real capture pipeline: one frame per visual change
      frame_sender_test.dart   # Ping only while frames move, holding frames under congestion
      plugin_lifecycle_test.dart # Exit when the connection is lost or never comes up
      gesture_injection_test.dart  # Tap and scroll injection from SD events
      helpers.dart             # Test harness utilities
    example/                   # Demo plugin (Flutter macOS app, workspace member)
      lib/
        main.dart              # Plugin entry (runStreamDeckPlugin): manifest + actions
        widgets/
          tapper.dart          # REST polling, dose logging (+ tapper_settings.dart)
          animation_key.dart   # animation styles, dial speed control
          animations/          # bounce, meteor, pendulum, pulse, ripple, spiral, wave
          dial_driven_animation.dart  # Dial-scrubbed animation
          hello_world.dart     # Minimal tap counter
      assets/
        imgs/                  # Plugin/action icons (SVG/PNG)
        layouts/canvas.json    # Encoder touchscreen layout
        ui/tapper.html         # Property inspector UI

  long1eu/                     # Personal plugin (UUID eu.long1.streamdeck.flutter)
    lib/
      main.dart                # Plugin entry (runStreamDeckPlugin): 3 actions
      src/                     # one folder per category, action file at the folder root
        air/                   # AirConditionerAction
        desk/                  # DeskHeightAction, widgets: display / editing / mode / saved
        ha/                    # HaosClient: Home Assistant WebSocket client (+ models)
        taper/                 # TaperAction, provider (shared state), data/ (api + models), widgets/
        animation/             # Size-aware painters
        widgets/               # Shared widgets
    res/{images,ui}/           # Icons + property inspector HTML

  streamdeck_simulator/        # macOS app: tests a plugin without hardware (see its README)
    lib/src/
      simulator.dart           # Simulator: launches the plugin, speaks the protocol, warns about suspect commands
      plugin_bundle.dart       # PluginBundle: reads a .sdPlugin's manifest
      slot.dart                # Slot: one key or dial, what's placed on it and what it shows
      control_server.dart      # ControlServer: HTTP API that does everything the window can
      deck_view.dart           # The window
```

## Package Dependency Graph

```
streamdeck_flutter → streamdeck_client          (workspace path dependency)
example/           → streamdeck_flutter          (workspace member)
long1eu/           → streamdeck_flutter + client (workspace member)
```

The root `pubspec.yaml` is a Dart workspace (`streamdeck_workspace`) managed with melos. All five packages — `streamdeck_client`, `streamdeck_flutter`, `streamdeck_flutter/example`, `long1eu`, and `streamdeck_simulator` — are members, sharing one lockfile and resolving each other locally (members depend on siblings with `any`, no path/overrides). `melos run analyze`/`test` cover them all.

## Stream Deck Protocol

The SD app launches the plugin with CLI args: `-port`, `-pluginUUID`, `-registerEvent`, `-info`.

- **Registration**: connect to `ws://localhost:{port}`, send `{"event": registerEvent, "uuid": pluginUUID}`
- **Inbound events**: `willAppear`, `willDisappear`, `keyDown`, `keyUp`, `touchTap`, `dialRotate`, `dialDown`, `dialUp`, `didReceiveSettings`
- **Outbound commands, per action** (`ActionClient`): `setImage` (base64 image for keys), `setFeedback` (base64 image for encoder touchscreen via `canvas` key) — both take a `mimeType` (default `image/png`, which the renderer sends) — `setSettings`, `getSettings`, `showAlert`, `showOk`, `setState`, `setResources`, `getResources`, `setTriggerDescription`, `sendToPropertyInspector`
- **Outbound commands, plugin-wide** (`Client`): `getGlobalSettings`, `setGlobalSettings`, `getSecrets`, `switchToProfile` (all sent with the plugin UUID as context), `openUrl`, `logMessage` (no context)
- **Not implemented**: `setTitle`, `setFeedbackLayout`

## Layout (`Layout` in `streamdeck_flutter`)

`Layout` is a per-device model, not a fixed constant set. Get one with `Layout.forDevice(DeviceType)` or `Layout.fromDevice(DeviceInfo)` (uses the connected device's reported grid size). Fields: `columns`, `rows`, `keyWidth`/`keyHeight`, `margin`, `touchWidth`/`touchHeight`, `encoders`. `width`/`height` are computed (keys laid out with margins; encoder strip added below when `encoders > 0`).

`Layout` lives in `streamdeck_flutter` (it's a rendering concern, not protocol). It's plain Dart numbers — `keyWidth`/`keyHeight`, `touchWidth`/`touchHeight`, `margin` — which the rendering layer maps onto `Size` and `EdgeInsets`. The device's grid size (columns/rows) comes from the protocol (`DeviceInfo.size` via registration/`willAppear`), so the client needs no geometry.

Stream Deck + (`Layout.sdPlus()`): 4×2 keys at 120×120, `margin` = 16, `touch` = 200×100, `encoders` = 4.

Other devices via `Layout.forDevice` include classic SD (5×3, 72px), Mini (3×2, 80px), XL (8×4, 96px), Neo (4×2, 72px), Studio (8×4, 96px, 2 encoders), and SD+ XL (9×4, 92px, 6 encoders). Unsupported devices return `null`.

## Commands

```bash
# Across the workspace (melos)
melos run analyze        # dart analyze --fatal-infos in every package with lib/
melos run test           # flutter test in every package with test/
melos run build_runner   # build_runner where it's a dependency
melos run format         # dart format .

# Per package
cd packages/streamdeck_client && dart test && dart analyze
cd packages/streamdeck_flutter && flutter test && flutter analyze

# Build + install a plugin (run from the plugin package dir, e.g. example/ or long1eu/)
#   -i / --uuid   plugin UUID (mandatory)
#   -m / --mode   debug | profile | release
flutter pub run streamdeck_flutter build -i eu.long1.streamdeck.flutter -m release
flutter pub run streamdeck_flutter build -i com.example.streamdesk-flutter --no-restart

# Assemble the bundle only, leaving the Stream Deck app alone (for the simulator)
flutter pub run streamdeck_flutter build -i com.example.flutter -m release --no-link

# Dev loop: build, link, restart, and attach for hot reload
flutter pub run streamdeck_flutter run -i eu.long1.streamdeck.flutter        # -m debug default
flutter pub run streamdeck_flutter run -i eu.long1.streamdeck.flutter -u     # --unlink first

# Code generation (freezed/json_serializable)
dart run build_runner build --delete-conflicting-outputs
```

Flutter 3.41.6 can't build a release app with Xcode 27.1, because `lipo -verify_arch` now rejects two architectures. Until the repo moves to Flutter 3.44.9 or later, force a single architecture for the build:

```bash
FLUTTER_XCODE_ARCHS=arm64 FLUTTER_XCODE_ONLY_ACTIVE_ARCH=YES flutter pub run streamdeck_flutter build -i eu.long1.streamdeck.flutter -m release
```

## Key Design Decisions

- **Entry point**: `runStreamDeckPlugin(args, manifest:, wrap:)` is the only call a plugin's `main` needs. It sets up `HeadlessBinding`, parses the launch arguments and mounts the plugin headless, so the order can't go wrong.
- **Client split**: `Client` holds the connection and the plugin-wide commands, `ActionClient` (`client.forAction(context)`, `StreamDeck.clientOf`, `StreamDeckMixin.client`) holds the per-action commands and reaches `Client` through `plugin`. A command can't be sent with the wrong kind of context. Names follow Elgato's SDK where one exists.
- **No reconnection**: the Stream Deck app gives a plugin its port at launch, and relaunches it within about 3 seconds after it stops (measured). `StreamDeckPlugin` exits when the connection is lost or the first connection fails, as Elgato's SDK has no reconnection either.
- **Congestion**: `FrameSender` measures latency with a `getGlobalSettings` round trip, since the reply queues behind any `setImage` backlog, and holds frames (newest per tile) while it is above 20 ms. Each round trip costs the Stream Deck app a keychain lookup and a log line, so it only runs while frames are moving and stops after about a second of quiet.
- **Two-package split**: `streamdeck_client` is strictly the Stream Deck protocol — connection, events, commands, and raw action/device state — pure Dart with no Flutter dependency (usable in CLI tools, servers, non-Flutter plugins). Everything derived or for rendering lives in `streamdeck_flutter`: the manifest models, `Layout` geometry, and `buildGrid` (the device grid with empty-slot placeholders, computed from the client's `actions` + `devices`).
- **Tile-based rendering**: Each action's `RepaintBoundary` is captured independently (`toImage` at the tile's exact size), located via `GlobalKey`. The capture boundary fills the tile, so a capture is exactly the device's size: anything drawn outside it never reaches the deck. A tile is captured only after it repaints (`CaptureBoundary` marks it dirty), so an idle deck does no GPU work; set `animating: true` on `StreamDeckAction` for pixels that change without a repaint (`FadeTransition`, `Opacity`, a nested `RepaintBoundary`). Only changed tiles are sent (FNV hash comparison) to minimize WebSocket traffic.
- **Pixel ratio**: Captures each action's boundary at the device's reported `devicePixelRatio` (`RegistrationInfo.devicePixelRatio`), not a fixed value. The Stream Deck + reports `1.0`, so capturing above that only inflates the payload with no visible gain (the panel can't display beyond native res). `Raster.pixelRatio` carries this.
- **Tile encoding**: The UI isolate captures (`toImage`), reads back RGBA (`toByteData`), and hashes for change detection (`Raster.hashBytes`, folds 4 bytes/step). Only *changed* tiles are sent to a long-lived background isolate (`PngWorker`, `lib/src/png_worker.dart`) that encodes them as lossless RGB PNG at zlib level 1 via `package:image`, off the render thread. RGBA crosses via `TransferableTypedData`; unchanged tiles never touch the isolate. The panel is opaque, so alpha is dropped. In `package:image`, PNG level 1 encodes ~9× faster than JPEG q85 (~0.6 ms vs ~5.5 ms per 144px tile) at ~5× the bytes (~24 KB base64), which only cross localhost. `Raster.mimeType` is passed to `setImage`/`setFeedback`.
- **Headless**: `runHeadless` (in `headless.dart`, called by `runStreamDeckPlugin`) mounts the plugin in a *detached* render tree — its own `RenderView`/`PipelineOwner` (sized to a fixed `canvas`, default 3200²) attached to the binding's `BuildOwner` so `GlobalKey` per-tile capture still resolves — flushed every frame. Tiles are captured from this detached tree, so the macOS window is never used: the Runner `orderOut`s it and nothing resizes/re-orders it. The only native channel left is `streamdeck.tick` (a GCD timer that pumps frames on the hidden window, where Dart timers are throttled); the `streamdeck.size` resize channel was removed with the window.
- **Action context tracking**: `willAppear`/`willDisappear` events maintain a map of active action contexts with their controller type and grid position. Tile regions are rebuilt when contexts change.
- **Input**: `StreamDeckAction` subscribes to the typed event stream (`client.eventsFor(context)`) and surfaces `onKeyDown`/`onKeyUp`/`onDialRotate`/`onDialDown`/`onDialUp`/`onTouchTap`/`onSettings` callbacks. (The older gesture-injection path in `registration.dart` — synthesizing pointer events into the widget tree — is bypassed under headless rendering, since the detached tree isn't in the binding's hit-test pipeline.)
- **Manifest from code**: `StreamDeckPlugin` takes a single `Manifest`. Each `ManifestAction.builder` is the `WidgetBuilder` that renders it (excluded from JSON), so `Manifest.actions` is the one source for both the serialized `manifest.json` and the event→widget dispatch. At startup the running plugin generates the full `manifest.json` from the `Manifest`; the `build` command only writes a minimal *bootstrap* manifest on first install so the SD app can launch the plugin, then the plugin overwrites it and the SD app restarts on the change. Action UUIDs use short IDs auto-prefixed with the plugin UUID; dispatch matches `ActionInfo.id` (the short id) against `ManifestAction.id`.

## Simulator

`streamdeck_simulator` launches a plugin the way the Stream Deck app does and plays a Stream Deck +, so a plugin can be tested with no hardware, by clicking in its window or over its HTTP API. It runs the plugin for real, so don't drive actions that control real devices (`long1eu`'s desk and AC) unless you mean to.

It builds events from the types in Elgato's `@elgato/streamdeck` SDK and doesn't use `streamdeck_client`, so its tests catch mismatches in the client. It warns about commands the real app might treat differently, such as a global command with an action's context. It can't show that the real app accepts a manifest, so test on a device before a release.

## SD Plugin Bundle

The `build` subcommand runs `flutter build macos`, assembles `build/streamdeck/<uuid>.sdPlugin`, symlinks the bundle into the Stream Deck plugins directory and the plugin's assets (icons, `canvas.json`) into the bundle root, writes a bootstrap `manifest.json` on first install, and restarts the Stream Deck app:

```bash
cd packages/long1eu   # or packages/streamdeck_flutter/example
flutter pub run streamdeck_flutter build -i eu.long1.streamdeck.flutter -m release
```

Pass `--no-restart` to skip the app restart. Use the `run` subcommand for an iterative debug loop with hot reload (attaches to the running plugin process).
