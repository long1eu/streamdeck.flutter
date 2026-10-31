"""Lays captured tiles out like a Stream Deck + and encodes a looping GIF with ffmpeg.

The geometry matches the example's panorama world (`tileWorldRect` in panorama.dart), so a
device-wide image lines up across the gaps. Only the tile pixels come from the plugin. The dark
body, rounded corners and dial knobs are drawn here.
"""

import argparse
import bisect
import json
import math
import pathlib
import subprocess
import tempfile

from PIL import Image, ImageChops, ImageDraw, ImageStat

KEY = 120
DIAL_W, DIAL_H = 200, 100
STRIP_W = 800
KEY_RADIUS = 14
STRIP_RADIUS = 12
PAD_X = 20
TOP = 36
ROW_PITCH = 156
KEY_INSET = 40
KEY_PITCH = 200
KEYS_TO_STRIP = 42
KNOB_GAP = 14
KNOB_D = 60
BOTTOM = 18
BODY = (22, 23, 26)
KNOB_FILL = (52, 54, 60)
KNOB_RIM = (78, 81, 88)
KNOB_MARK = (232, 234, 238)
DEGREES_PER_TICK = 18.0  # A tick moves the Dial Driven animation 5% of its loop.
SUPERSAMPLE = 4


class Timeline:
    """Finds the latest frame of a slot that had arrived by a given time."""

    def __init__(self, capture_dir: pathlib.Path, entries: list[dict]) -> None:
        self._dir = capture_dir
        self._times = [entry["t"] for entry in entries]
        self._files = [entry["file"] for entry in entries]
        self._cache: dict[int, Image.Image] = {}

    def at(self, t: float) -> Image.Image:
        index = max(bisect.bisect_right(self._times, t) - 1, 0)
        if index not in self._cache:
            image = Image.open(self._dir / self._files[index]).convert("RGB")
            self._cache[index] = image
        return self._cache[index]


def rounded_mask(width: int, height: int, radius: int) -> Image.Image:
    big = Image.new("L", (width * SUPERSAMPLE, height * SUPERSAMPLE), 0)
    ImageDraw.Draw(big).rounded_rectangle(
        (0, 0, width * SUPERSAMPLE - 1, height * SUPERSAMPLE - 1),
        radius=radius * SUPERSAMPLE,
        fill=255,
    )
    return big.resize((width, height), Image.Resampling.LANCZOS)


def knob(angle_deg: float) -> Image.Image:
    size = KNOB_D * SUPERSAMPLE
    big = Image.new("RGB", (size, size), BODY)
    draw = ImageDraw.Draw(big)
    draw.ellipse((0, 0, size - 1, size - 1), fill=KNOB_RIM)
    inset = 2 * SUPERSAMPLE
    draw.ellipse((inset, inset, size - 1 - inset, size - 1 - inset), fill=KNOB_FILL)
    centre = size / 2
    angle = math.radians(angle_deg - 90)
    inner, outer = centre * 0.55, centre * 0.85
    draw.line(
        (
            centre + math.cos(angle) * inner,
            centre + math.sin(angle) * inner,
            centre + math.cos(angle) * outer,
            centre + math.sin(angle) * outer,
        ),
        fill=KNOB_MARK,
        width=3 * SUPERSAMPLE,
    )
    return big.resize((KNOB_D, KNOB_D), Image.Resampling.LANCZOS)


def layout(keys: str, strip: bool, knobs: bool) -> tuple[int, int, dict[str, tuple[int, int]], int]:
    """Returns the image's size, each slot's position, and the y of the knob row."""
    rows = {"both": 2, "top": 1, "none": 0}[keys]
    y = TOP if rows else 18
    positions: dict[str, tuple[int, int]] = {}
    for row in range(rows):
        for col in range(4):
            x = PAD_X + KEY_INSET + col * KEY_PITCH
            positions[f"key-{col}-{row}"] = (x, y + row * ROW_PITCH)
    if rows:
        y += (rows - 1) * ROW_PITCH + KEY + KEYS_TO_STRIP
    if strip:
        for col in range(4):
            positions[f"encoder-{col}"] = (PAD_X + col * DIAL_W, y)
        y += DIAL_H
    knob_y = y + KNOB_GAP
    height = knob_y + KNOB_D + BOTTOM if knobs else y + BOTTOM
    return STRIP_W + PAD_X * 2, height, positions, knob_y


def find_start(capture_dir: pathlib.Path, index: dict, seconds: float, dt: float) -> float:
    """Returns the start time with the smallest difference between the loop's last and first."""

    timelines = {slot: Timeline(capture_dir, entries) for slot, entries in index["frames"].items()}

    def seam(start: float) -> float:
        total = 0.0
        for timeline in timelines.values():
            last = timeline.at(start + seconds - dt).convert("L")
            first = timeline.at(start).convert("L")
            total += ImageStat.Stat(ImageChops.difference(last, first)).mean[0]
        return total / len(timelines)

    count = int((index["seconds"] - seconds - 0.4) / 0.01)
    if count < 1:
        raise SystemExit(f"The capture is too short for a {seconds} s loop. Capture longer.")
    return min((seam(0.3 + i * 0.01), 0.3 + i * 0.01) for i in range(count))[1]


def render_frames(args: argparse.Namespace, index: dict, start: float, out: pathlib.Path) -> int:
    width, height, positions, knob_y = layout(args.keys, args.strip, args.knobs)
    timelines = {slot: Timeline(args.capture_dir, index["frames"][slot]) for slot in positions}
    ticks = json.loads(args.ticks.read_text()) if args.ticks else []
    background = Image.new("RGB", (width, height), BODY)
    key_mask = rounded_mask(KEY, KEY, KEY_RADIUS)
    strip_mask = rounded_mask(STRIP_W, DIAL_H, STRIP_RADIUS)

    frame_count = round(args.seconds * 100 / args.delay_cs)
    for i in range(frame_count):
        t = start + i * args.delay_cs / 100
        frame = background.copy()
        strip = Image.new("RGB", (STRIP_W, DIAL_H), BODY) if args.strip else None
        for slot, (x, y) in positions.items():
            tile = timelines[slot].at(t)
            if strip is not None and slot.startswith("encoder"):
                strip.paste(tile, (x - PAD_X, 0))
            else:
                frame.paste(tile, (x, y), key_mask)
        if strip is not None:
            frame.paste(strip, (PAD_X, positions["encoder-0"][1]), strip_mask)
        if args.knobs:
            paste_knobs(frame, ticks, t, knob_y)
        frame.save(out / f"{i:05d}.png")
    return frame_count


def paste_knobs(frame: Image.Image, ticks: list[dict], t: float, knob_y: int) -> None:
    angles = dict.fromkeys(range(4), 0.0)
    for tick in ticks:
        if tick["t"] <= t:
            angles[tick["dial"]] += tick["ticks"] * DEGREES_PER_TICK
    for col in range(4):
        x = PAD_X + col * DIAL_W + (DIAL_W - KNOB_D) // 2
        frame.paste(knob(angles[col]), (x, knob_y))


def encode(frames_dir: pathlib.Path, out: pathlib.Path, delay_cs: int) -> None:
    palette_filter = (
        "split[a][b];[a]palettegen=max_colors=256:stats_mode=full[p];"
        "[b][p]paletteuse=dither=none:diff_mode=rectangle"
    )
    command = ["ffmpeg", "-y", "-loglevel", "error", "-framerate", str(100 / delay_cs)]
    command += ["-i", str(frames_dir / "%05d.png"), "-filter_complex", palette_filter]
    command += ["-loop", "0", str(out)]
    subprocess.run(command, check=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("capture_dir", type=pathlib.Path)
    parser.add_argument("out", type=pathlib.Path)
    parser.add_argument("--seconds", type=float, required=True, help="the loop's length")
    parser.add_argument("--delay-cs", type=int, required=True, help="frame delay, in 1/100 s")
    parser.add_argument("--start", default="auto", help="seconds into the capture, or auto")
    parser.add_argument("--keys", choices=["both", "top", "none"], default="none")
    parser.add_argument("--strip", action="store_true")
    parser.add_argument("--knobs", action="store_true")
    parser.add_argument("--ticks", type=pathlib.Path, help="ticks.json, to turn the knobs")
    args = parser.parse_args()

    index = json.loads((args.capture_dir / "index.json").read_text())
    dt = args.delay_cs / 100
    if args.start == "auto":
        start = find_start(args.capture_dir, index, args.seconds, dt)
    else:
        start = float(args.start)
    with tempfile.TemporaryDirectory() as frames_dir:
        frame_count = render_frames(args, index, start, pathlib.Path(frames_dir))
        encode(pathlib.Path(frames_dir), args.out, args.delay_cs)
    size = args.out.stat().st_size / 1024 / 1024
    print(f"{args.out.name}: {frame_count} frames from {start:.2f}s, {size:.2f} MB")


if __name__ == "__main__":
    main()
