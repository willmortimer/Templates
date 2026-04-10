# Agent notes

Public hints for assistants working in repos scaffolded from the **base** devcontainer template.

## Layout

- `.devcontainer/` — Compose, Dockerfile, `post-create.sh`, `post-start.sh`
- `bin/dc` — `docker compose` wrapper (default file: `.devcontainer/compose.yaml`)

## Commands

Prefer running project tooling **inside** the `workspace` container after `docker compose up`:

```bash
./bin/dc up -d
./bin/dc exec workspace bash
```

## Safety

- Do not commit `.env` with real secrets or auth-bearing `.npmrc` snippets.
- Keep personal machine paths and private registry URLs out of committed files.
