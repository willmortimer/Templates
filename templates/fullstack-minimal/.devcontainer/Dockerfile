FROM mcr.microsoft.com/devcontainers/javascript-node:1-22-bookworm

USER root
RUN corepack enable \
  && apt-get update \
  && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
  && rm -rf /var/lib/apt/lists/*

USER node
RUN mkdir -p /home/node/.local/share/pnpm
