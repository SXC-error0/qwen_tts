#!/usr/bin/env bash
set -euo pipefail

TAR_PATH="${1:-qwen3-tts-offline_0.6b_cu128.tar}"
IMAGE_NAME="${2:-qwen3-tts-offline:0.6b-cu128}"
CONTAINER_NAME="${3:-qwen3-tts-offline}"
PORT="${PORT:-8000}"

docker load -i "$TAR_PATH"

docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true

# Requires: NVIDIA Container Toolkit on the target server
docker run -d \
  --gpus all \
  --name "$CONTAINER_NAME" \
  -p "${PORT}:8000" \
  -e PORT="${PORT}" \
  --restart unless-stopped \
  "$IMAGE_NAME"

echo "Container: $CONTAINER_NAME"
echo "WebUI: http://localhost:${PORT}"

