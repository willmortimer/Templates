# Agent notes (Python uv + FastAPI)

## Layout

- Python 3.12 with **uv** installed system-wide in the container
- Postgres service hostname: `postgres`
- uv cache persisted in a named volume under `/home/vscode/.cache/uv`

## Commands

- `uv sync --all-groups` after `pyproject.toml` exists
- `uv run uvicorn module:app --reload` (adjust module path once you add code)

## Safety

Use `.env` locally; never commit secrets. `UV_VERSION` is pinned in the Dockerfile—bump intentionally when upgrading.
