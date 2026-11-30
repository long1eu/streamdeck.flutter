#!/usr/bin/env bash
# Fails if the streamdeck_flutter package pub.dev would receive leaves out its macOS plugin code.
set -euo pipefail

cd "${0%/*}/../packages/streamdeck_flutter"

listing=$(flutter pub publish --dry-run 2>&1 || true)
for file in Package.swift StreamdeckFlutterPlugin.swift; do
  if ! grep -q "$file" <<<"$listing"; then
    echo "streamdeck_flutter's package is missing $file. Check .pubignore." >&2
    exit 1
  fi
done
echo "streamdeck_flutter's package includes its macOS plugin."
