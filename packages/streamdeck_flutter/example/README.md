# streamdesk flutter

Flutter-powered Stream Deck plugin with live keys and encoder dials.

**Version:** 0.4.0.0
**Author:** streamdesk

## Actions

### Tapper

Tracks daily intake from a REST endpoint with remaining/used display and dose logging.

**Controllers:** Keypad, Encoder

| Input          | Action                        |
|----------------|-------------------------------|
| Key press      | Toggle remaining/used display |
| Key long press | Log default dose              |
| Rotate         | Adjust dose amount            |
| Push           | Log dose                      |
| Touch          | Toggle display mode           |

### Animation

Animated key/dial with 8 styles: pulse, wave, bounce, spiral, ripple, meteor, pendulum, orb.

**Controllers:** Keypad, Encoder

| Input     | Action         |
|-----------|----------------|
| Key press | Next animation |
| Rotate    | Adjust speed   |
| Push      | Next animation |
| Touch     | Next animation |

### Dial Driven

Animation driven by dial rotation instead of time.

**Controllers:** Keypad, Encoder

| Input  | Action                   |
|--------|--------------------------|
| Rotate | Scrub animation position |
| Push   | Play / Pause auto-play   |
| Touch  | Play / Pause auto-play   |

### Hello World

A minimal tap counter demonstrating basic key and dial interaction.

**Controllers:** Keypad, Encoder

| Input     | Action                  |
|-----------|-------------------------|
| Key press | Increment counter       |
| Rotate    | Adjust counter by ticks |
| Push      | Reset counter           |
| Touch     | Reset counter           |

## Build

```bash
# Build and install (debug)
flutter pub run streamdeck_flutter build -i com.example.flutter

# Build for release (smaller binary)
flutter pub run streamdeck_flutter build -i com.example.flutter -m release

# Build, link, restart, and attach for hot reload
flutter pub run streamdeck_flutter run -i com.example.flutter
```

## Project Structure

```
lib/
  main.dart                          # Plugin entry (runStreamDeckPlugin): manifest + per-action builders
  logger.dart                        # Logging setup
  widgets/
    tapper.dart                      # Tapper action (REST polling, dose logging)
    tapper_settings.dart             # Tapper settings (freezed)
    animation_key.dart               # 8-style animation action
    demo_animation_key.dart          # Orb animation (used by animation_key)
    dial_driven_animation.dart       # Dial-scrubbed animation
    hello_world.dart                 # Minimal counter action
    animations/                      # Individual animation widgets
assets/
  imgs/                              # Action icons (SVG)
  layouts/                           # Encoder touchscreen layouts
  ui/tapper.html                     # Tapper property inspector
```
