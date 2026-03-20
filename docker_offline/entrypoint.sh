#!/usr/bin/env bash
set -euo pipefail

MODEL_PATH="${MODEL_PATH:-/models/Qwen3-TTS-12Hz-0.6B-CustomVoice}"
DEVICE="${DEVICE:-cuda:0}"
DTYPE="${DTYPE:-bfloat16}"
PORT="${PORT:-8000}"

# For offline environments:
# - model path is local (no HF downloads)
# - TRANSFORMERS_OFFLINE/HF_HUB_OFFLINE are set in Dockerfile

exec qwen-tts-demo "$MODEL_PATH" \
  --device "$DEVICE" \
  --dtype "$DTYPE" \
  --no-flash-attn \
  --ip "0.0.0.0" \
  --port "$PORT"

