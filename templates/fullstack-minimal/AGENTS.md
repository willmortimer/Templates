# Agent notes (fullstack minimal)

## Layout

- **Node** + **pnpm** in the workspace container (add frameworks via `package.json` when ready).
- **Postgres** (`postgres`) and **Redis** (`redis`) with URLs in `DATABASE_URL` and `REDIS_URL`.
- Placeholder directories: `apps/`, `services/`.

## Intent

Low framework bias: wire your own stack while reusing the devcontainer and Compose pattern.

## Safety

Treat `.env.example` as documentation; use `.env` locally for any real values.
