# Agent notes (Python uv CLI)

## Layout

- **uv** for dependencies; cache under `/home/vscode/.cache/uv` (named volume)
- Example entrypoint: `cli.py` with Typer; copy `pyproject.toml.example` to `pyproject.toml` then `uv sync --all-groups`

## Commands

- `uv run example-cli hello`
- `uv run pytest` once you add tests

## Safety

Do not embed API keys in CLI defaults or committed config files.
