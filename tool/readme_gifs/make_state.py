"""Writes the simulator's saved-layout file for a scene, replacing the one next to the bundle.

The simulator reads `<bundle>.simulator.json` once at launch and sends each slot's settings in
`willAppear`, the way the Stream Deck app restores a saved profile. This is the only way to give a
slot chosen settings, because the control API has no settings route.
"""

import argparse
import json
import pathlib
import secrets

REPO = pathlib.Path(__file__).resolve().parents[2]
DEFAULT_STATE = (
    REPO
    / "packages/streamdeck_flutter/example/build/streamdeck"
    / "com.example.flutter.sdPlugin.simulator.json"
)
ANIMATION = "com.example.flutter.animation"
PANORAMA = "com.example.flutter.panorama"

# Speeds are chosen so every controller period divides the 12 s loop:
# bounce 2500 ms / 0.8333 = 3 s, spiral 5000 ms / 1.25 = 4 s. The rest keep their default period.
DECK = {
    "key-0-0": ("pulse", "#e53935", 1.0),
    "key-1-0": ("wave", "#00acc1", 1.0),
    "key-2-0": ("bounce", "#fb8c00", 0.8333),
    "key-3-0": ("spiral", "#8e24aa", 1.25),
    "key-0-1": ("ripple", "#1e88e5", 1.0),
    "key-1-1": ("meteor", "#d81b60", 1.0),
    "key-2-1": ("pendulum", "#7cb342", 1.0),
    "key-3-1": ("orb", "#43a047", 1.0),
    "encoder-0": ("wave", "#1e88e5", 1.0),
    "encoder-1": ("ripple", "#fb8c00", 1.0),
    "encoder-2": ("bounce", "#d81b60", 0.8333),
    "encoder-3": ("meteor", "#00acc1", 1.0),
}


def slot(action: str, settings: dict) -> dict:
    return {"action": action, "context": secrets.token_hex(16), "settings": settings, "state": 0}


def deck() -> dict:
    return {
        slot_id: slot(ANIMATION, {"animation": name, "color": color, "speed": speed})
        for slot_id, (name, color, speed) in DECK.items()
    }


def panorama() -> dict:
    return {slot_id: slot(PANORAMA, {"style": "calibration"}) for slot_id in DECK}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("scene", choices=["deck", "panorama"])
    parser.add_argument("state_file", type=pathlib.Path, nargs="?", default=DEFAULT_STATE)
    args = parser.parse_args()
    slots = deck() if args.scene == "deck" else panorama()
    args.state_file.write_text(json.dumps({"globalSettings": {}, "slots": slots}, indent=2))
    print(f"wrote {args.scene} with {len(slots)} slots to {args.state_file}")


if __name__ == "__main__":
    main()
