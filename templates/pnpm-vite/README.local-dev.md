# Local development (pnpm + Vite)

Node and pnpm run inside the `workspace` container; the pnpm store is persisted in a Docker volume.

## Prerequisites

- Docker with Compose v2

## Start

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
```

Scaffold or copy a Vite app (`pnpm create vite@latest`), then `pnpm install` and `pnpm dev` as usual.

## Environment

See `.env.example` for optional variables consumed by Vite (`VITE_*`). Copy to `.env` locally if needed.

## Ports

Publish dev server ports in `.devcontainer/compose.yaml` under `workspace.ports` when you need host access (for example `5173:5173`).
