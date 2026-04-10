# Local development (Python uv + FastAPI)

Backend-only template: **uv** for dependencies, **FastAPI** as the suggested stack, **Postgres** in Compose.

## Prerequisites

- Docker with Compose v2

## uv version

The Dockerfile installs a fixed **uv** release (`UV_VERSION` build-arg). Update the Dockerfile when you want to bump tooling.

## Start

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
```

Copy `pyproject.toml.example` to `pyproject.toml`, then run `uv sync --all-groups`.

## Database

Inside Compose, use `DATABASE_URL` from `.env.example` / `.env`. Postgres is published on host port **5432** by default.

## Run API (example)

After you add an `app` module:

```bash
uv run uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

Expose port **8000** in `.devcontainer/compose.yaml` when you need it on the host.
