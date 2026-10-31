# streamdeck_simulator

A desktop stand-in for the Stream Deck app and a Stream Deck +, for testing plugins without hardware. It launches your plugin with the same arguments as the real app, speaks the WebSocket protocol, draws the tiles it receives, and turns clicks and scrolling into events.

**Platform:** macOS. **Device:** Stream Deck + only.

## Run it

Build a plugin bundle without installing it into the real Stream Deck app, then open it in the simulator:

```bash
cd packages/streamdeck_flutter/example
flutter pub run streamdeck_flutter build -i com.example.flutter -m release --no-link

cd ../../streamdeck_simulator
flutter build macos --release
build/macos/Build/Products/Release/streamdeck_simulator.app/Contents/MacOS/streamdeck_simulator \
  --plugin ../streamdeck_flutter/example/build/streamdeck/com.example.flutter.sdPlugin
```

On Flutter 3.41.6 with Xcode 27.1, prefix each build with `FLUTTER_XCODE_ARCHS=arm64 FLUTTER_XCODE_ONLY_ACTIVE_ARCH=YES`.

Placed actions, their settings and the global settings are saved next to the bundle in `<name>.sdPlugin.simulator.json`.

The simulator runs your plugin for real, so its actions do what they normally do. A plugin that controls real devices or logs real data will still do that here.

## Use it

- **Place an action:** click an empty key or touch strip. Right-click a placed one to replace or remove it.
- **Key:** click it.
- **Dial:** scroll over it or use the arrows to rotate, and click the middle to press.
- **Touch strip:** click to tap, and hold for a long touch.

The side panel shows the plugin's status and log. Warnings appear in amber and reset when the plugin restarts.

It warns about what the real app might treat differently: a global command with an action's context, a command for an action that isn't visible, an unknown command, a bad image, or a PNG that isn't the display's size (120×120 for a key, 200×100 for a touch strip).

## Drive it from a script

The window's controls are also available over HTTP on port 47800, which `--control-port` changes:

```bash
curl -s localhost:47800/state
curl -s -X POST localhost:47800/slots/key-0-0/place -d '{"action": "com.example.flutter.hello-world"}'
curl -s -X POST localhost:47800/slots/key-0-0/keyDown
curl -s -X POST localhost:47800/slots/key-0-0/keyUp
curl -s localhost:47800/slots/key-0-0/image -o tile.png
curl -s -X POST localhost:47800/slots/encoder-0/dialRotate -d '{"ticks": 1}'
curl -s -X POST localhost:47800/slots/encoder-0/touchTap -d '{"x": 100, "y": 50, "hold": false}'
curl -s -X POST localhost:47800/plugin/restart
```

Slots are named `key-<column>-<row>` and `encoder-<column>`. `lib/src/control_server.dart` lists every route.

## What it can't tell you

Event shapes come from the types in Elgato's `@elgato/streamdeck` SDK, so a passing run shows your plugin works against that reading of the protocol. It doesn't show the real app accepts your manifest, or how real hardware looks. Test on a real device before a release.

Not simulated: property inspectors, multi-actions, profiles and any device other than the Stream Deck +. `openUrl` and `switchToProfile` are only logged. `getSecrets` returns no secrets.
