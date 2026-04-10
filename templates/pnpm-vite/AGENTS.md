# Agent notes (pnpm + Vite)

## Layout

- `.devcontainer/` — Node 22, pnpm via Corepack, named volume for pnpm store
- `bin/dc` — Compose helper

## Commands

Inside the `workspace` container (from repo root on host: `./bin/dc exec workspace bash`):

- `pnpm install` — install dependencies when `package.json` exists
- `pnpm dev` — typical Vite dev server (once you scaffold the app)

## Safety

- Do not commit `.env` with secrets.
- Keep `.npmrc` free of auth tokens and private registry URLs.
