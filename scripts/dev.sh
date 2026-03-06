#!/usr/bin/env bash
set -euo pipefail

# Hot-reload development against the mock Stream Deck server.
#
# Usage:
#   bash scripts/dev.sh
#
# This starts test_client.dart (mock SD WebSocket server), then
# launches `flutter run -d macos` in debug mode with the correct
# CLI args. Press 'r' in the terminal to hot reload.

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
EXAMPLE_DIR="${PROJECT_DIR}/example"
cd "$EXAMPLE_DIR"

cleanup() {
  if [[ -n "${SERVER_PID:-}" ]]; then
    kill "$SERVER_PID" 2>/dev/null || true
    wait "$SERVER_PID" 2>/dev/null || true
  fi
}
trap cleanup EXIT

echo "Starting mock Stream Deck server..."
# Start test_client and capture output to extract args.
ARGS_FILE=$(mktemp)
dart run test_client.dart > "$ARGS_FILE" 2>&1 &
SERVER_PID=$!

# Wait for the DEV_ARGS line.
for _ in $(seq 1 30); do
  if grep -q '^DEV_ARGS:' "$ARGS_FILE" 2>/dev/null; then
    break
  fi
  sleep 0.2
done

if ! grep -q '^DEV_ARGS:' "$ARGS_FILE"; then
  echo "ERROR: Mock server failed to start."
  cat "$ARGS_FILE"
  exit 1
fi

# Parse the args line: DEV_ARGS:-port 12345 -pluginUUID ... -info {...}
RAW_ARGS=$(grep '^DEV_ARGS:' "$ARGS_FILE" | sed 's/^DEV_ARGS://')
cat "$ARGS_FILE"
rm -f "$ARGS_FILE"

# Extract individual args.
PORT=$(echo "$RAW_ARGS" | sed -n 's/.*-port \([0-9]*\).*/\1/p')
UUID=$(echo "$RAW_ARGS" | sed -n 's/.*-pluginUUID \([^ ]*\).*/\1/p')
REG_EVENT=$(echo "$RAW_ARGS" | sed -n 's/.*-registerEvent \([^ ]*\).*/\1/p')
INFO=$(echo "$RAW_ARGS" | sed -n 's/.*-info //p')

echo ""
echo "Launching flutter run with hot reload..."
echo "Press 'r' to hot reload, 'R' to hot restart, 'q' to quit."
echo ""

# Pass args via environment to avoid flutter's comma-splitting
# in --dart-entrypoint-args. The dev entrypoint reads these.
export SD_PORT="$PORT"
export SD_UUID="$UUID"
export SD_REGISTER="$REG_EVENT"
export SD_INFO="$INFO"

flutter run -d macos -t lib/main_dev.dart
