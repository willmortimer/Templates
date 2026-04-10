# Agent notes (pnpm + Next.js + Postgres)

## Layout

- `workspace` — Node 22 + pnpm (Corepack)
- `postgres` — Postgres 16 (`postgres` hostname on the Compose network)

## Environment

- `DATABASE_URL` matches the default Compose credentials; change both Compose and `.env` together if you customize.

## Commands

- Scaffold or develop with `pnpm` (`pnpm dev` for Next.js once the app exists).

## Safety

Do not commit production secrets or auth provider keys; use `.env` locally only.
