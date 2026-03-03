#!/usr/bin/env bash
set -euo pipefail

PLUGIN_ID="com.long1eu.flutter-display"
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUTPUT_DIR="${PROJECT_DIR}/build/${PLUGIN_ID}.sdPlugin"

echo "Building Flutter macOS app..."
cd "$PROJECT_DIR"
flutter build macos

echo "Assembling sdPlugin bundle..."
rm -rf "$OUTPUT_DIR"
mkdir -p "$OUTPUT_DIR"

cp "${PROJECT_DIR}/streamdeck/manifest.json" "$OUTPUT_DIR/"
cp -R "${PROJECT_DIR}/assets" "$OUTPUT_DIR/"
cp -R "${PROJECT_DIR}/build/macos/Build/Products/Release/flutter_remote_display.app" "$OUTPUT_DIR/"

# Link and restart
streamdeck link "$OUTPUT_DIR"
streamdeck restart "$PLUGIN_ID"

echo "Done: ${OUTPUT_DIR}"
