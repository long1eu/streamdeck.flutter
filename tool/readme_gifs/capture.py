"""Polls the simulator's slot images and stores every distinct frame with its arrival time.

Writes <out_dir>/<slot>/<index>.png for each new frame and <out_dir>/index.json with the arrival
times, so compose.py can resample all slots onto one uniform timeline. The frames are the exact
bytes the plugin sent, through the simulator. Nothing is re-encoded here.
"""

import argparse
import hashlib
import http.client
import json
import pathlib
import time

HOST = "127.0.0.1"
DEFAULT_PORT = 47800
KEYS = [f"key-{col}-{row}" for row in range(2) for col in range(4)]
DIALS = [f"encoder-{col}" for col in range(4)]
ALL_SLOTS = KEYS + DIALS


class Simulator:
    """A keep-alive client for the simulator's control API. Use one per thread."""

    def __init__(self, port: int) -> None:
        self._conn = http.client.HTTPConnection(HOST, port, timeout=10)

    def _request(self, method: str, path: str, body: dict | None = None) -> tuple[int, bytes]:
        self._conn.request(method, path, json.dumps(body) if body is not None else None)
        response = self._conn.getresponse()
        return response.status, response.read()

    def state(self) -> dict:
        return json.loads(self._request("GET", "/state")[1])

    def slot(self, slot_id: str) -> dict:
        return next(slot for slot in self.state()["slots"] if slot["id"] == slot_id)

    def image(self, slot_id: str) -> bytes | None:
        status, data = self._request("GET", f"/slots/{slot_id}/image")
        return data if status == 200 else None

    def post(self, slot_id: str, command: str, body: dict | None = None) -> None:
        status, data = self._request("POST", f"/slots/{slot_id}/{command}", body or {})
        if status != 200:
            raise RuntimeError(f"{slot_id}/{command} answered {status}: {data[:200]!r}")


def capture(
    sim: Simulator,
    out_dir: pathlib.Path,
    seconds: float,
    slots: list[str],
    start: float | None = None,
) -> dict:
    """Stores the frames of [slots] for [seconds], and returns the report written to index.json.

    Args:
        sim: The simulator to poll.
        out_dir: Where the frames and index.json go.
        seconds: How long to poll.
        slots: The slot ids to poll.
        start: The monotonic time that frame times count from, when a caller shares its clock.

    Returns:
        The frame times per slot, plus what the plugin sent and any warnings.
    """
    state_before = sim.state()
    frames: dict[str, list[dict]] = {slot: [] for slot in slots}
    last_hash: dict[str, str] = {}
    for slot in slots:
        (out_dir / slot).mkdir(parents=True, exist_ok=True)

    start = start if start is not None else time.monotonic()
    polls = 0
    while time.monotonic() - start < seconds:
        polls += 1
        for slot in slots:
            image = sim.image(slot)
            if image is None:
                continue
            digest = hashlib.blake2b(image, digest_size=8).hexdigest()
            if digest == last_hash.get(slot):
                continue
            last_hash[slot] = digest
            index = len(frames[slot])
            (out_dir / slot / f"{index:05d}.png").write_bytes(image)
            frames[slot].append({"t": time.monotonic() - start, "file": f"{slot}/{index:05d}.png"})

    elapsed = time.monotonic() - start
    state_after = sim.state()
    report = {
        "seconds": elapsed,
        "poll_hz": polls / elapsed,
        "frames": frames,
        "sent_by_plugin": _frames_sent(state_before, state_after, slots),
        "changed_settings": _changed_settings(state_before, state_after, slots),
        "warnings": state_after["warnings"],
    }
    (out_dir / "index.json").write_text(json.dumps(report))
    return report


def _frames_sent(before: dict, after: dict, slots: list[str]) -> dict[str, int]:
    counts_before = {slot["id"]: slot["frames"] for slot in before["slots"]}
    counts_after = {slot["id"]: slot["frames"] for slot in after["slots"]}
    return {slot: counts_after[slot] - counts_before[slot] for slot in slots}


def _changed_settings(before: dict, after: dict, slots: list[str]) -> list[str]:
    settings_before = {slot["id"]: slot["settings"] for slot in before["slots"]}
    settings_after = {slot["id"]: slot["settings"] for slot in after["slots"]}
    return [slot for slot in slots if settings_before[slot] != settings_after[slot]]


def print_report(report: dict) -> None:
    """Prints the frame rates, and anything that makes the capture unusable."""
    print(f"polled at {report['poll_hz']:.1f} Hz over {report['seconds']:.2f}s")
    for slot, frames in report["frames"].items():
        sent = report["sent_by_plugin"][slot]
        rate = sent / report["seconds"]
        print(f"  {slot}: {len(frames)} distinct frames, {sent} sent ({rate:.1f} fps)")
    print(f"warnings: {report['warnings']}")
    if report["changed_settings"]:
        print(f"DISCARD THIS CAPTURE: {report['changed_settings']} changed settings during it")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("out_dir", type=pathlib.Path)
    parser.add_argument("seconds", type=float)
    parser.add_argument("slots", nargs="*", default=ALL_SLOTS)
    parser.add_argument("--port", type=int, default=DEFAULT_PORT)
    args = parser.parse_args()
    print_report(capture(Simulator(args.port), args.out_dir, args.seconds, args.slots))


if __name__ == "__main__":
    main()
