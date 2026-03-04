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

cp "${EXAMPLE_DIR}/streamdeck/manifest.json" "$OUTPUT_DIR/"
cp -R "${EXAMPLE_DIR}/assets" "$OUTPUT_DIR/"
cp -R "${EXAMPLE_DIR}/build/macos/Build/Products/Release/streamdeck_flutter_example.app" \
  "$OUTPUT_DIR/streamdeck_flutter_example.app"

# Link and restart
streamdeck link "$OUTPUT_DIR"
streamdeck restart "$PLUGIN_ID"

echo "Done: ${OUTPUT_DIR}"
