# Local development (Rust web service)

Rust HTTP service template with **Postgres** and **Redis** sidecars for local development.

## Prerequisites

- Docker with Compose v2

## Start

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
```

Initialize your crate when ready:

```bash
cargo init --name your_service
```

## Services

| Service    | Hostname  | Default host port |
|-----------|-----------|-------------------|
| Postgres  | `postgres`| 5432              |
| Redis     | `redis`   | 6379              |

Environment variables `DATABASE_URL` and `REDIS_URL` are set on the workspace container to match `.env.example`.

## Ports

Expose your HTTP port in `.devcontainer/compose.yaml` under `workspace.ports` when you need it on the host.
