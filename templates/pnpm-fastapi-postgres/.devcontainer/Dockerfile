FROM mcr.microsoft.com/devcontainers/javascript-node:1-22-bookworm

USER root
RUN corepack enable \
  && apt-get update \
  && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    git \
    python3 \
    python3-pip \
    python3-venv \
  && rm -rf /var/lib/apt/lists/*

ARG UV_VERSION=0.5.11
RUN curl -LsSf "https://astral.sh/uv/${UV_VERSION}/install.sh" | UV_INSTALL_DIR=/usr/local sh

USER node
RUN mkdir -p /home/node/.local/share/pnpm
