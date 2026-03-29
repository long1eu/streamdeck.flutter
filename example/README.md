# long1eu flutter

Flutter-powered Stream Deck plugin with live keys and encoder dials

**Version:** 0.4.0.0  
**Author:** long1eu

## Actions

### Tapper

Tracks daily intake from a REST endpoint with remaining/used display and dose logging.

**Controllers:** Keypad, Encoder

| Input  | Action         |
|--------|----------------|
| Rotate | Adjust dose    |
| Push   | Log dose       |
| Touch  | Toggle display |

### Demo Animation

A continuously animated orbiting dot demo.

**Controllers:** Keypad

### Animation

Animated key/dial with 8 styles. Press or tap to cycle. Dial rotate adjusts speed.

**Controllers:** Keypad, Encoder

| Input  | Action         |
|--------|----------------|
| Rotate | Adjust speed   |
| Push   | Next animation |
| Touch  | Next animation |

### Dial Driven

Animation driven by dial rotation. Rotate to scrub, press to toggle auto-play.

**Controllers:** Keypad, Encoder

| Input  | Action          |
|--------|-----------------|
| Rotate | Scrub animation |
| Push   | Play / Pause    |
| Touch  | Play / Pause    |

## Setup

```bash
# Build and install
flutter pub run streamdeck_flutter:build

# Build for release (no DevTools)
flutter pub run streamdeck_flutter:build -m release
```

