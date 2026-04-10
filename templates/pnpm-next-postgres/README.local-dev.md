# Local development (pnpm + Next.js + Postgres)

Use this when building a **Next.js App Router** style app with a local Postgres instance.

## Prerequisites

- Docker with Compose v2

## Start

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
```

Scaffold the app (example):

```bash
pnpm create next-app@latest .
```

Postgres is available at hostname `postgres` inside Compose and on host port **5432** by default.

## Environment

Copy `.env.example` to `.env`. Point your ORM or server code at `DATABASE_URL`.

## Ports

Add `workspace.ports` entries in `.devcontainer/compose.yaml` (for example `3000:3000`) when you need the Next dev server on the host.
