#!/usr/bin/env bash
set -euo pipefail

PLUGIN_ID="eu.long1.flutter"
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
EXAMPLE_DIR="${PROJECT_DIR}/example"
OUTPUT_DIR="${EXAMPLE_DIR}/build/${PLUGIN_ID}.sdPlugin"

echo "Building Flutter macOS app from example/..."
cd "$EXAMPLE_DIR"
flutter build macos

echo "Assembling sdPlugin bundle..."
rm -rf "$OUTPUT_DIR"
mkdir -p "$OUTPUT_DIR"

cp -R "${EXAMPLE_DIR}/assets" "$OUTPUT_DIR/"
# Copy library layouts (canvas.json for encoder pixmap rendering).
# Use cp -n to avoid overwriting consumer's custom layouts.
cp -n "${PROJECT_DIR}/assets/layouts/"* "$OUTPUT_DIR/assets/layouts/" 2>/dev/null || true
cp -R "${EXAMPLE_DIR}/build/macos/Build/Products/Release/streamdeck_flutter_example.app" \
  "$OUTPUT_DIR/streamdeck_flutter_example.app"

# Seed manifest.json by starting the app briefly with dummy args.
# The app writes manifest.json in initState then fails to connect
# (expected — no real SD server). Suppress output.
echo "Generating manifest.json..."
BINARY="$OUTPUT_DIR/streamdeck_flutter_example.app/Contents/MacOS/streamdeck_flutter_example"
"$BINARY" -port 0 -pluginUUID seed -registerEvent register \
  -info '{"application":{"language":"en"},"devices":[]}' \
  >/dev/null 2>&1 &
SEED_PID=$!
# Wait for manifest to appear (up to 5s).
for _ in $(seq 1 50); do
  [ -f "$OUTPUT_DIR/manifest.json" ] && break
  sleep 0.1
done
kill "$SEED_PID" 2>/dev/null || true
wait "$SEED_PID" 2>/dev/null || true

if [ ! -f "$OUTPUT_DIR/manifest.json" ]; then
  echo "ERROR: manifest.json was not generated."
  exit 1
fi

# Link and restart
streamdeck link "$OUTPUT_DIR"
streamdeck restart "$PLUGIN_ID"

echo "Done: ${OUTPUT_DIR}"
