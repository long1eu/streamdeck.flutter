# long1eu

A personal Elgato Stream Deck + plugin built with [Flutter](https://flutter.dev),
on top of the [`streamdeck_flutter`](../streamdeck_flutter) framework.

Plugin UUID: `eu.long1.streamdeck.flutter`.

## Actions

- **Counter** — a simple tap counter.
- **Taper – Info** — shows details about a tracked container (REST-backed).
- **Taper – Dose** — daily usage on the encoder touchscreen; rotate to set a dose, press to log it.
- **Taper – History** — recent dose history; rotate to scroll, tap to refresh.
- **Desk – Height** — current standing-desk height via Home Assistant; rotate to set, press to move, tap to toggle sit/stand.

## Build & install

From this directory:

```bash
flutter pub run streamdeck_flutter build -i eu.long1.streamdeck.flutter -m release
```

This builds the macOS app, assembles the `.sdPlugin` bundle, links it into the
Stream Deck plugins directory, and restarts the Stream Deck app. Use the `run`
subcommand for a hot-reload development loop.
