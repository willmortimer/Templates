# Agent notes (pnpm + FastAPI + Postgres)

## Layout

- `workspace` — Node (pnpm) + Python (`uv` CLI) for backend
- `postgres` — Postgres 16 (compose service hostname `postgres`)

## Environment

- `DATABASE_URL` is preset in Compose for the workspace service; override via `.env` if you change credentials.

## Commands

- Frontend (when present): `pnpm install`, `pnpm dev`, etc.
- Backend (when `pyproject.toml` exists): `uv sync`, `uv run uvicorn ...`

## Safety

Never commit real database passwords or production URLs. Use `.env.example` as documentation only.
