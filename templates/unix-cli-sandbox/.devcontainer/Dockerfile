FROM mcr.microsoft.com/devcontainers/base:1-bookworm

USER root
RUN apt-get update \
  && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    bats \
    ca-certificates \
    curl \
    gawk \
    git \
    jq \
    make \
    shellcheck \
  && rm -rf /var/lib/apt/lists/*

USER vscode
