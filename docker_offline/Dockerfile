FROM nvidia/cuda:12.8.0-cudnn-runtime-ubuntu22.04

ENV DEBIAN_FRONTEND=noninteractive

# System deps:
# - sox: used by qwen_tts tokenizer/VQ components for some audio transforms
# - ffmpeg/libsndfile: common audio tooling deps for soundfile/gradio/audio pipelines
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3.10 python3.10-dev python3-pip \
    sox ffmpeg libsndfile1 \
    ca-certificates git curl && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy only what's needed to build/install the python package
COPY pyproject.toml README.md LICENSE MANIFEST.in /app/
COPY qwen_tts /app/qwen_tts
COPY finetuning /app/finetuning

# Copy local model weights (offline)
COPY models /models

# Install torch (CUDA 12.8) + project deps.
# Note: we intentionally DO NOT install flash-attn here to keep the build reliable for offline deployment.
RUN python3.10 -m pip install --upgrade pip setuptools wheel && \
    python3.10 -m pip install --no-cache-dir \
      torch==2.10.0+cu128 torchvision==0.25.0+cu128 torchaudio==2.10.0+cu128 \
      --index-url https://download.pytorch.org/whl/cu128 && \
    python3.10 -m pip install --no-cache-dir . && \
    python3.10 -m pip cache purge

# Runtime offline guarantees for HuggingFace
ENV HF_HUB_OFFLINE=1 \
    TRANSFORMERS_OFFLINE=1 \
    HF_DATASETS_OFFLINE=1

EXPOSE 8000

COPY docker_offline/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

