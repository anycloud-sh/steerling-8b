FROM ghcr.io/astral-sh/uv:python3.13-bookworm-slim@sha256:531f855bda2c73cd6ef67d56b733b357cea384185b3022bd09f05e002cd144ca

ARG IMAGE_REVISION=unknown

LABEL org.opencontainers.image.title="Steerling-8B portable inference job" \
      org.opencontainers.image.description="AnyCloud-maintained packaging of Guide Labs' Steerling-8B generation path" \
      org.opencontainers.image.source="https://github.com/anycloud-sh/steerling-8b" \
      org.opencontainers.image.url="https://github.com/anycloud-sh/steerling-8b" \
      org.opencontainers.image.licenses="Apache-2.0" \
      org.opencontainers.image.created="2026-08-18T00:00:00Z" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.version="0.2.0-f2e5952-r2" \
      sh.anycloud.upstream.source="https://github.com/guidelabs/steerling" \
      sh.anycloud.upstream.source-revision="f34ffa89e46969445f3cf6e7c885e9623a2047c1" \
      sh.anycloud.upstream.model="https://huggingface.co/guidelabs/steerling-8b" \
      sh.anycloud.upstream.model-revision="f2e59522c2f6d91c063770a4ce5514947a7b68bc"

RUN uv pip install --system --no-cache \
      --index https://download.pytorch.org/whl/cu128 \
      --index-strategy unsafe-best-match \
      "accelerate==1.14.0" \
      "steerling==0.2.0" \
      "torch==2.8.0" \
      "transformers==4.57.6" \
      "triton==3.4.0"

ENV HF_HOME=/root/.cache/huggingface \
    PYTHONUNBUFFERED=1

WORKDIR /opt/steerling
COPY generate.py /opt/steerling/generate.py

ENTRYPOINT ["python", "/opt/steerling/generate.py"]
