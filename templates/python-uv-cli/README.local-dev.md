# Local development (Python uv CLI)

Template for **command-line tools** using **uv** and (by default) **Typer**.

## Prerequisites

- Docker with Compose v2

## Start

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
```

Copy `pyproject.toml.example` to `pyproject.toml`, then:

```bash
uv sync --all-groups
uv run example-cli hello
```

## Layout

- `cli.py` is a minimal Typer app; grow into `src/` packages when the tool matures.

## uv version

Pinned via `UV_VERSION` in `.devcontainer/Dockerfile`; bump deliberately when upgrading.
