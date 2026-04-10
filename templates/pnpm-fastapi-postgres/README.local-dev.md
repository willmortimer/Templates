# Local development (pnpm + FastAPI + Postgres)

Full-stack local setup: pnpm for the frontend conventions, Python with **uv** for the API, Postgres in Compose.

## Prerequisites

- Docker with Compose v2

## Start

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
```

Postgres listens on host port **5432** by default. Change the published port in `.devcontainer/compose.yaml` if it conflicts.

## Environment

1. Copy `.env.example` to `.env` and adjust if you change database credentials in Compose.
2. Use `pyproject.toml.example` as a starting point; rename to `pyproject.toml` when you create the API package.

## Typical workflow

1. Add or generate your frontend (`pnpm` + your bundler).
2. Add `pyproject.toml` and application code; run `uv sync` inside the container.
3. Point the API at `DATABASE_URL` (already wired for the default `postgres` service).
