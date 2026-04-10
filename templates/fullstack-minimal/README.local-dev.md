# Local development (fullstack minimal)

Generic **app + Postgres + Redis** shape with **Node/pnpm** in the workspace. Use when you want databases and cache early without committing to a specific web framework.

## Prerequisites

- Docker with Compose v2

## Start

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
```

Add a `package.json` when you choose tooling, then `pnpm install`.

## Services

| Service   | Hostname  | Default host port |
|-----------|-----------|-------------------|
| Postgres  | `postgres`| 5432              |
| Redis     | `redis`   | 6379              |

Environment variables match `.env.example`.

## Layout

- `apps/README.md` and `services/README.md` describe intended use; replace with real code.
