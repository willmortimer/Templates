# Template matrix

Use this table to choose what to copy and what each template includes.

| Template | Use when | Runtime / stack | Compose services | Notable extra files |
|----------|----------|-------------------|------------------|---------------------|
| `base` | Minimal baseline; any language you add yourself | Ubuntu + common CLI | `workspace` only | — |
| `pnpm-vite` | SPA / Vite frontend with pnpm | Node (pnpm) | `workspace` | `.npmrc`, `.env.example` |
| `pnpm-next-postgres` | Next.js App Router + database | Node (pnpm) + Postgres | `workspace`, `postgres` | `.npmrc`, `.env.example` |
| `pnpm-fastapi-postgres` | pnpm frontend + FastAPI + Postgres | Node + Python + Postgres | `workspace`, `postgres` | `.npmrc`, `.env.example`, `pyproject.toml.example` |
| `pnpm-monorepo` | Turborepo / pnpm workspace layout | Node (pnpm) | `workspace` (pnpm + Turbo cache volumes) | `.npmrc`, `package.json`, `pnpm-workspace.yaml`, `turbo.json` |
| `python-uv-fastapi` | Backend-only HTTP API | Python (uv) + Postgres | `workspace`, `postgres` | `.env.example`, `pyproject.toml.example` |
| `python-uv-cli` | CLI tools and automation | Python (uv) | `workspace` (uv cache volume) | `cli.py`, `pyproject.toml.example` (setuptools + Typer) |
| `rust-cli` | Rust command-line tools | Rust (stable) | `workspace` (`target` volume) | `rustfmt.toml`, `clippy.toml` |
| `rust-web-service` | Rust HTTP service + data layer | Rust + Postgres + Redis | `workspace`, `postgres`, `redis` | `.env.example` |
| `unix-cli-sandbox` | Shell scripts, portable CLI, bats | Debian + shell tooling | `workspace` | `.shellcheckrc`, `Makefile.example`, `bats/example.bats` |
| `fullstack-minimal` | App + DB + cache without framework lock-in | Node + Postgres + Redis | `workspace`, `postgres`, `redis` | `.env.example`, placeholder `apps/README.md`, `services/README.md` |

## Required files in every template

Each folder under `templates/` is self-contained and includes:

- `.devcontainer/devcontainer.json`
- `.devcontainer/Dockerfile`
- `.devcontainer/compose.yaml`
- `.devcontainer/scripts/post-create.sh`
- `.devcontainer/scripts/post-start.sh`
- `.tooling/devcontainer-launcher/Dockerfile`
- `bin/dc`
- `AGENTS.md`
- `README.local-dev.md`
- `.editorconfig`
- `.gitignore`

Validate with:

```bash
./shared/scripts/check-template.sh
```
