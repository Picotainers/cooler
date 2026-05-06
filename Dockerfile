FROM debian:bookworm-slim AS builder

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    git \
    python3 \
    python3-pip \
    python3-venv \
    && rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"
ENV PIP_NO_CACHE_DIR=1

WORKDIR /tmp
RUN git clone --depth 1 https://github.com/open2c/cooler.git /tmp/cooler-src
RUN pip install --upgrade pip setuptools wheel
RUN pip install /tmp/cooler-src

FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    python3 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"

RUN printf '%s\n' \
    '#!/usr/bin/env bash' \
    'set -e' \
    'if [ "${1:-}" = "cooler" ]; then shift; fi' \
    'exec /opt/venv/bin/cooler "$@"' \
    > /usr/local/bin/entrypoint.sh \
    && chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /data
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["--help"]
