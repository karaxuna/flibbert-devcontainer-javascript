#!/usr/bin/env bash
set -e

# Load environment variables from .env
env_file=".env"
if [ -f "$env_file" ]; then
  source "$env_file"
else
  echo "🚨  .env file not found."
  exit 1
fi

# Ensure required variables are set
if [ -z "$FLIBBERT_DEVICE_ID" ] || [ -z "$FLIBBERT_TOKEN" ]; then
  echo "🚨  FLIBBERT_DEVICE_ID and FLIBBERT_TOKEN must be set in the .env file."
  exit 1
fi

# Directory to watch for changes
WATCH_DIR="$PWD/src"

echo "🔍  Watching $WATCH_DIR …"
while inotifywait -q -r -e modify,create,delete "$WATCH_DIR"; do
  if porf wasm --module src/main.js output.wasm --no-wasm-exceptions --valtype=i32; then
    echo "✅  Compilation successful."
  else
    echo "❌  Compilation failed, skipping upload."
    continue
  fi

  if curl --fail-with-body -X POST -H "Authorization: Bearer $FLIBBERT_TOKEN" \
    -F "file=@output.wasm" \
    "https://api.flibbert.com/devices/$FLIBBERT_DEVICE_ID/localpush"; then
    echo "✅  Wasm file pushed to the device successfully."
  else
    echo "\n"
    echo "❌  Failed to push Wasm file to the device."
    continue
  fi
done