# README GIFs

Scripts that rebuild `docs/images/*.gif` from frames the example plugin really sends, running in `streamdeck_simulator`. They need `ffmpeg` on the path, and Pillow through `uv run --with pillow`. Run these commands from the repository root.

The tiles are the plugin's real output. `compose.py` only draws the dark body, the rounded corners and the dial knobs around them, and turns the knobs from the ticks that were sent.

## Build

```bash
cd packages/streamdeck_simulator && flutter build macos --release && cd -
cd packages/streamdeck_flutter/example
flutter pub run streamdeck_flutter build -i com.example.flutter -m release --no-link
cd -
```

On Flutter 3.41.6 with Xcode 27.1, prefix each build with `FLUTTER_XCODE_ARCHS=arm64 FLUTTER_XCODE_ONLY_ACTIVE_ARCH=YES`. `--no-link` leaves the Stream Deck app alone.

## Capture

`make_state.py` replaces the simulator's saved layout next to the bundle, so copy `<bundle>.simulator.json` first if you want to keep yours. The simulator reads that file once at launch, so each `make_state.py` scene needs its own launch. Quit the simulator between scenes.

To start the simulator without it taking focus:

```bash
open -g -n packages/streamdeck_simulator/build/macos/Build/Products/Release/streamdeck_simulator.app \
  --args --plugin "$PWD/packages/streamdeck_flutter/example/build/streamdeck/com.example.flutter.sdPlugin"
```

Run each block with that command in place of the comment. Captures go in `build/`, which git ignores. The scripts use port 47800, the simulator's default. If you started it with `--control-port`, pass the same number as `--port`.

```bash
# deck.gif
uv run --with pillow python tool/readme_gifs/make_state.py deck
# start the simulator
uv run --with pillow python tool/readme_gifs/capture.py build/readme_gifs/deck 13.5

# panorama.gif
uv run --with pillow python tool/readme_gifs/make_state.py panorama
# start the simulator
uv run --with pillow python tool/readme_gifs/capture.py build/readme_gifs/panorama 5.5

# styles.gif and dial-scrub.gif, in one launch
# start the simulator
uv run --with pillow python tool/readme_gifs/scenes.py build/readme_gifs styles scrub
```

Check that each capture printed no warnings and no `DISCARD THIS CAPTURE`. That line means a slot's settings changed during the capture, such as from a click in the simulator's window.

## Encode

```bash
uv run --with pillow python tool/readme_gifs/compose.py build/readme_gifs/deck docs/images/deck.gif \
  --seconds 12 --delay-cs 6 --keys both --strip --knobs
uv run --with pillow python tool/readme_gifs/compose.py build/readme_gifs/panorama docs/images/panorama.gif \
  --seconds 4 --delay-cs 5 --keys both --strip --knobs
uv run --with pillow python tool/readme_gifs/compose.py build/readme_gifs/styles docs/images/styles.gif \
  --seconds 6 --delay-cs 6 --keys top --strip
uv run --with pillow python tool/readme_gifs/compose.py build/readme_gifs/scrub docs/images/dial-scrub.gif \
  --seconds 7.44 --delay-cs 6 --start 0.5 --strip --knobs --ticks build/readme_gifs/scrub/ticks.json
```

Without `--start`, `compose.py` picks the start time with the smallest jump at the loop's seam. The scrub starts at 0.5 s because that is when its dials begin to turn.

Each loop length is a multiple of every animation period in it. If you change a speed or a style, check that this still holds, or the loop will jump. Keep each GIF under about 3 MB: dark tiles compress well, but a gradient across the whole deck, such as the Panorama action's Aurora style, doesn't fit.
