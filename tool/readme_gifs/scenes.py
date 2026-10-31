"""Drives the example plugin through the scenes that need input, and captures each one.

Everything goes through the control API: placing actions, key and dial presses to choose a style,
and dialRotate for the scrub. Colours come from the example's `_colorFor`, a hash of the random
context, so a slot is re-placed until it lands on the wanted colour. Writes <out_dir>/<scene>.
"""

import argparse
import colorsys
import io
import json
import pathlib
import threading
import time

from PIL import Image

from capture import ALL_SLOTS, DEFAULT_PORT, DIALS, Simulator, capture, print_report

ANIMATION = "com.example.flutter.animation"
DIAL_DRIVEN = "com.example.flutter.dial-driven"
PALETTE = {
    "red": 2,
    "orange": 33,
    "lime": 88,
    "green": 122,
    "cyan": 187,
    "blue": 208,
    "purple": 291,
    "pink": 338,
}
# Key or dial presses from the default style, orb, since each press moves to the next style.
STYLE_PRESSES = {
    "pulse": 1,
    "wave": 2,
    "bounce": 3,
    "spiral": 4,
    "ripple": 5,
    "meteor": 6,
    "pendulum": 7,
    "orb": 0,
}
SCRUB_STEP = 0.075
SCRUB_PAUSE = 0.15
SCRUB_START = 0.5
# One entry per step, for each dial. Every plan nets zero ticks, so the loop ends where it starts.
SCRUB_PLANS = {
    0: [+1] * 12 + [0] * 3 + [-1] * 12,
    1: [-1] * 12 + [0] * 3 + [+1] * 12,
    2: [+1] * 6 + [-1] * 3 + [+1] * 3 + [0] * 3 + [-1] * 6,
    3: [+1] * 4 + [-1] * 8 + [+1] * 4,
}


def wait_registered(sim: Simulator) -> None:
    for _ in range(100):
        if sim.state()["status"] == "registered":
            return
        time.sleep(0.2)
    raise SystemExit("The plugin never registered: " + json.dumps(sim.state()["log"][-5:]))


def dominant_colour(png: bytes) -> str:
    """Names the palette colour closest to the tile's most common saturated hue."""
    votes = dict.fromkeys(PALETTE, 0)
    pixels = Image.open(io.BytesIO(png)).convert("RGB").tobytes()
    for i in range(0, len(pixels), 3):
        hue, saturation, value = colorsys.rgb_to_hsv(*(c / 255 for c in pixels[i : i + 3]))
        if saturation < 0.5 or value < 0.2:
            continue
        degrees = hue * 360
        name = min(
            PALETTE,
            key=lambda n: min(abs(PALETTE[n] - degrees), 360 - abs(PALETTE[n] - degrees)),
        )
        votes[name] += 1
    return max(votes, key=lambda n: votes[n])


def place_in_colour(sim: Simulator, slot: str, action: str, colour: str) -> None:
    for _ in range(80):
        sim.post(slot, "place", {"action": action})
        png = None
        for _ in range(30):
            time.sleep(0.02)
            png = sim.image(slot)
            if png:
                break
        if png and dominant_colour(png) == colour:
            return
    raise SystemExit(f"{slot} never landed on {colour}")


def press(sim: Simulator, slot: str, times: int) -> None:
    down, up = ("keyDown", "keyUp") if slot.startswith("key") else ("dialDown", "dialUp")
    for _ in range(times):
        sim.post(slot, down)
        sim.post(slot, up)


def clear(sim: Simulator) -> None:
    for slot in ALL_SLOTS:
        sim.post(slot, "remove")


def styles(port: int, out_dir: pathlib.Path) -> None:
    """Four styles, each on a key above the same widget on a dial section."""
    sim = Simulator(port)
    clear(sim)
    columns = [("ripple", "blue"), ("pulse", "red"), ("pendulum", "lime"), ("meteor", "pink")]
    slots = []
    for col, (style, colour) in enumerate(columns):
        for slot in (f"key-{col}-0", f"encoder-{col}"):
            place_in_colour(sim, slot, ANIMATION, colour)
            press(sim, slot, STYLE_PRESSES[style])
            slots.append(slot)
    time.sleep(1.0)
    print_report(capture(sim, out_dir, 7.5, slots))


def scrub_schedule() -> tuple[list[dict], float]:
    """Returns the dialRotate events with their times, and the loop's length."""
    schedule = []
    t = SCRUB_START
    for dial, plan in SCRUB_PLANS.items():
        for ticks in plan:
            if ticks:
                schedule.append({"t": t, "dial": dial, "ticks": ticks})
            t += SCRUB_STEP
        t += SCRUB_PAUSE
    return schedule, t - SCRUB_START


def scrub(port: int, out_dir: pathlib.Path) -> None:
    """Four Dial Driven tiles, with one dial turned at a time."""
    sim = Simulator(port)
    clear(sim)
    for slot, colour in zip(DIALS, ["blue", "orange", "pink", "cyan"], strict=True):
        place_in_colour(sim, slot, DIAL_DRIVEN, colour)
    time.sleep(0.5)

    schedule, loop = scrub_schedule()
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "ticks.json").write_text(json.dumps(schedule))
    print(f"loop length {loop:.3f}s, {len(schedule)} dialRotate events")

    start = time.monotonic()
    driver = Simulator(port)

    def drive() -> None:
        for entry in schedule:
            delay = start + entry["t"] - time.monotonic()
            if delay > 0:
                time.sleep(delay)
            driver.post(f"encoder-{entry['dial']}", "dialRotate", {"ticks": entry["ticks"]})

    thread = threading.Thread(target=drive)
    thread.start()
    report = capture(sim, out_dir, loop + 1.5, DIALS, start=start)
    thread.join()
    print_report(report)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("out_dir", type=pathlib.Path)
    parser.add_argument("scenes", nargs="+", choices=["styles", "scrub"])
    parser.add_argument("--port", type=int, default=DEFAULT_PORT)
    args = parser.parse_args()
    wait_registered(Simulator(args.port))
    for scene in args.scenes:
        {"styles": styles, "scrub": scrub}[scene](args.port, args.out_dir / scene)


if __name__ == "__main__":
    main()
