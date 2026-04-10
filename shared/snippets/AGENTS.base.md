# Agent notes (template)

This file is a **public, generic** hint file for automated assistants working in repositories scaffolded from devcontainer templates.

## Layout

- `.devcontainer/` — Docker Compose, Dockerfile, lifecycle scripts
- `bin/dc` — Compose wrapper for local commands

## Rules

- Prefer running build/test commands **inside** the dev container when the project documents that workflow.
- Do **not** commit secrets, `.env` files with real values, or auth snippets in `.npmrc`.
- Treat `*.example` files as templates; real project manifests may replace them.

## Safety

If you add dependencies or services, update `.devcontainer/` and `README.local-dev.md` in the same change when behavior changes.
